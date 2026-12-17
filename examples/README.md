![IAB Tech Lab](https://drive.google.com/uc?id=1MStOYYaZDqrvuOwlmecX0iayL0Jt_eAN)

# CTV Ad Portfolio examples

The [Signaling Implementation Guidelines](../VAFG_CTV_Ad_Portfolio_Signaling_Implement_Guide.md#examples) link to complete OpenRTB exchanges. Each directory contains a request, a response, and a readable `vast.xml` file where the response carries VAST. These fixtures use illustrative URLs. Use your own creative and tracking endpoints for playback testing.

## Decode the Menu request and response

From the repository root, use PowerShell 7 to read the encoded Native 1.2 objects. This example uses the mixed Menu request, which requires an image and allows video as an optional asset.

```powershell
$path = './examples/menu-image-with-optional-video'
$request = Get-Content -Raw "$path/request.json" | ConvertFrom-Json
$response = Get-Content -Raw "$path/response.json" | ConvertFrom-Json
$nativeRequest = $request.imp[0].native.request | ConvertFrom-Json
$nativeResponse = $response.seatbid[0].bid[0].adm | ConvertFrom-Json

$nativeRequest | ConvertTo-Json -Depth 20
$nativeResponse | ConvertTo-Json -Depth 20
$nativeResponse.assets | Where-Object { $_.video } | ForEach-Object { $_.video.vasttag }
```

## Validate the examples

Use PowerShell 7 and the `VAST_4.4.1_schema.xsd` from the [IAB VAST v4.4.1 tag](https://github.com/InteractiveAdvertisingBureau/VAST/tree/v4.4.1). All VAST documents declare `version="4.4"`, as specified in the [VAST 4.4 specification](https://github.com/InteractiveAdvertisingBureau/VAST/blob/v4.4.1/VAST_4.4_spec.md).

```powershell
./examples/Validate-Examples.ps1 -VastSchemaDirectory PATH_TO_VAST_CHECKOUT
```

The script checks JSON syntax, request and bid IDs, Native asset correspondence, and the VAST carried by each response. It compares embedded VAST with its readable file, validates the XML against the XSD, and checks required InLine child counts separately. See the [VAST 4.4.1 release notes](https://github.com/InteractiveAdvertisingBureau/VAST/blob/v4.4.1/VAST_4.x_release_notes.md#known-limitations).
