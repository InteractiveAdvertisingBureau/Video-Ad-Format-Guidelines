[CmdletBinding()]
param([Parameter(Mandatory)][string]$VastSchemaDirectory)

$ErrorActionPreference = 'Stop'
$namespace = 'http://www.iab.com/VAST'
$schemaFile = Join-Path $VastSchemaDirectory 'VAST_4.4.1_schema.xsd'
$schemas = [System.Xml.Schema.XmlSchemaSet]::new()
$null = $schemas.Add($namespace, (Resolve-Path -LiteralPath $schemaFile).Path)

function Assert-Example($Condition, [string]$Message) {
    if (-not $Condition) { throw "$($example.Name): $Message" }
}

function Read-ExampleJson([string]$Text) {
    # System.Text.Json rejects comments and trailing commas.
    $parsed = [System.Text.Json.JsonDocument]::Parse($Text)
    $parsed.Dispose()
    ConvertFrom-Json -InputObject $Text -AsHashtable -NoEnumerate
}

foreach ($example in Get-ChildItem -LiteralPath $PSScriptRoot -Directory) {
    $request = Read-ExampleJson (Get-Content -Raw -LiteralPath (Join-Path $example.FullName 'request.json'))
    $response = Read-ExampleJson (Get-Content -Raw -LiteralPath (Join-Path $example.FullName 'response.json'))
    $imp = $request.imp[0]
    $bid = $response.seatbid[0].bid[0]
    Assert-Example ($request.id -and $response.id -ceq $request.id) 'Bid response ID must match the request.'
    Assert-Example ($imp.id -and $bid.impid -ceq $imp.id -and $bid.id -and $bid.price -gt 0) 'Bid must match its impression and include an ID and price.'
    Assert-Example ($bid.adm -is [string]) 'Bid markup must be a string.'

    $video = $imp.video
    $markup = $bid.adm
    $version = '4.4'
    $creativeType = 'NonLinearAds'
    if ($imp.native) {
        Assert-Example ($bid.mtype -eq 4 -and $imp.native.request -is [string]) 'Menu transaction must use encoded Native objects.'
        $nativeRequest = Read-ExampleJson $imp.native.request
        $nativeResponse = Read-ExampleJson $bid.adm
        Assert-Example ($nativeRequest.ver -eq '1.2' -and $nativeResponse.ver -eq '1.2') 'Native 1.2 objects must be the decoded roots.'
        Assert-Example ($nativeResponse.assets.Count -gt 0 -and $nativeResponse.link.url) 'Native response must include assets and a destination link.'
        foreach ($asset in $nativeRequest.assets | Where-Object { $_.required -eq 1 }) {
            Assert-Example ($asset.id -in $nativeResponse.assets.id) "Missing required Native asset $($asset.id)."
        }

        $markup = $null
        foreach ($asset in $nativeResponse.assets) {
            $requested = @($nativeRequest.assets | Where-Object { $_.id -eq $asset.id })
            Assert-Example ($requested.Count -eq 1) "Unknown or ambiguous Native asset ID $($asset.id)."
            if ($requested[0].video) {
                Assert-Example ($asset.video.vasttag -is [string] -and -not $asset.img) "Native asset $($asset.id) must contain VAST."
                $video = $requested[0].video
                $markup = $asset.video.vasttag
            } else {
                Assert-Example ($requested[0].img -and $asset.img.url -and -not $asset.video) "Native asset $($asset.id) must contain an image URL."
                Assert-Example ($asset.img.w -eq $requested[0].img.w -and $asset.img.h -eq $requested[0].img.h) "Image dimensions differ for Native asset $($asset.id)."
            }
        }
        $creativeType = 'Linear'
    }

    $xmlFile = Join-Path $example.FullName 'vast.xml'
    if (-not $markup) {
        Assert-Example (-not (Test-Path -LiteralPath $xmlFile)) 'Image-only Native examples have no VAST payload.'
        Write-Output "PASS $($example.Name)"
        continue
    }

    $standalone = (Get-Content -Raw -LiteralPath $xmlFile).Replace(([string][char]13), '').TrimEnd()
    Assert-Example ($standalone -ceq $markup) 'The standalone VAST must match the embedded payload.'
    $xml = [System.Xml.XmlDocument]::new()
    $xml.LoadXml($markup)
    Assert-Example ($xml.DocumentElement.NamespaceURI -ceq $namespace -and $xml.DocumentElement.GetAttribute('version') -ceq $version) 'VAST namespace or version mismatch.'
    $xml.Schemas = $schemas
    $xml.Validate($null)

    # VAST 4.4.1 does not enforce the required InLine child counts.
    $ns = [System.Xml.XmlNamespaceManager]::new($xml.NameTable)
    $ns.AddNamespace('v', $namespace)
    $inLine = $xml.SelectSingleNode('/v:VAST/v:Ad/v:InLine', $ns)
    Assert-Example ($inLine -and $xml.SelectNodes('/v:VAST/v:Ad', $ns).Count -eq 1) 'Expected one InLine ad.'
    foreach ($child in 'AdSystem', 'AdTitle', 'AdServingId', 'Creatives') {
        Assert-Example ($inLine.SelectNodes("v:$child", $ns).Count -eq 1) "Expected one InLine $child."
    }
    Assert-Example ($inLine.SelectNodes('v:Impression', $ns).Count -ge 1) 'Expected an InLine Impression.'
    $creative = $inLine.SelectSingleNode("v:Creatives/v:Creative/v:$creativeType", $ns)
    Assert-Example $creative "Expected a $creativeType creative."
    foreach ($asset in $creative.SelectNodes('.//v:MediaFile | .//v:StaticResource', $ns)) {
        $mime = if ($asset.LocalName -eq 'MediaFile') { $asset.GetAttribute('type') } else { $asset.GetAttribute('creativeType') }
        Assert-Example ($mime -in $video.mimes) "Unexpected MIME type $mime."
    }
    $duration = $creative.SelectSingleNode('.//v:Duration', $ns)
    if ($duration) {
        $seconds = [TimeSpan]::Parse($duration.InnerText).TotalSeconds
        Assert-Example ($seconds -ge $video.minduration -and $seconds -le $video.maxduration) 'VAST duration is outside the requested range.'
        if ($bid.Contains('dur')) {
            Assert-Example ($bid.dur -eq $seconds) 'Bid duration differs from the VAST duration.'
        }
    }
    Write-Output "PASS $($example.Name)"
}
