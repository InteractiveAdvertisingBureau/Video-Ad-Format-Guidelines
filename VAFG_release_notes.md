![IAB Tech Lab](https://drive.google.com/uc?id=1MStOYYaZDqrvuOwlmecX0iayL0Jt_eAN)

# Video Ad Format Guidelines release notes

## Unreleased · GitHub Cleanup draft

- Added the IAB Tech Lab header image used in the VAST specifications to every Markdown file.
- **2026-12-17** — Renamed the repository from `Ad-Format-Guidelines-for-Digital-Video-CTV` to `Video-Ad-Format-Guidelines` to align the repository name with the guidelines. Updated the local checkout name, Git remote, and documentation links. [Renamed GitHub repository](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines)
- Renamed the guidelines, signaling implementation guide, and release notes to use the VAFG filename prefix. Updated links to the renamed files.
- Replaced the inline bid and markup samples with eleven complete [OpenRTB exchanges](VAFG_CTV_Ad_Portfolio_Signaling_Implement_Guide.md#examples) and nine matching VAST documents. Fixed JSON and XML syntax, completed missing bid and VAST fields, and aligned example IDs, media types, dimensions, durations, and the applicable signaling values.
- Combined the example corrections from [PR #5](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/pull/5) and [PR #7](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/pull/7). All example VAST payloads declare `4.4` and validate against the published [4.4.1 XSD](https://github.com/InteractiveAdvertisingBureau/VAST/blob/v4.4.1/VAST_4.4.1_schema.xsd). The completed examples use a consistent InLine order. The order required of implementations remains a Working Group decision.
- Corrected Menu request and response serialization for Native 1.2. Examples cover video only, image only, and a required image with the optional video both present and omitted. Video assets carry Linear VAST 4.4 in `video.vasttag`. The guide documents the bilateral VAST 4.4 support assumption because the published AdCOM protocol list ends at 4.3.
- Added [offline example validation](examples/README.md#validate-the-examples) for JSON, Native assets, and the actual embedded VAST, including separate checks for required InLine children. Added decoding instructions and links from the guidelines and repository README.

### Open Working Group decisions

- Required signaling and fallback when transaction and downstream VAST values are missing or disagree.
- Tracking triggers and ownership for pauses, loops, early exits, and Menu video.
- SIMID capability and fallback scenarios for implementer guidance.
- Squeezeback Double Box and Overlay layout guidance, including [PR #8](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/pull/8).
- VAST child ordering and conformance rules, tracked in [VAST issue #58](https://github.com/InteractiveAdvertisingBureau/VAST/issues/58) and [VAST PR #59](https://github.com/InteractiveAdvertisingBureau/VAST/pull/59).

## Historical main branch changes

This record covers all 24 commits reachable from `main` at [`4aace08`](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/4aace086bfad35e89d23668bcd2a33b54311c386). Dates are Git author dates. The descriptions summarize each commit's diff. See the [GitHub commit history](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commits/main/).

| Date | Commit | Change |
| --- | --- | --- |
| 2026-07-20 | [4aace08](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/4aace08) | Merged PR #3 with the SIMID implementation guidance. |
| 2026-07-20 | [99f045b](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/99f045b) | Added SIMID signaling, NonLinear VAST declaration, and fallback guidance. |
| 2026-07-17 | [c7a6586](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/c7a6586) | Simplified the Menu reference table and removed its separate exchange-specific row. |
| 2026-07-17 | [a30c0c0](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/a30c0c0) | Corrected a contributor name in the README. |
| 2026-07-17 | [ee3a4b7](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/ee3a4b7) | Updated the contributor list. |
| 2026-07-16 | [a70e831](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/a70e831) | Corrected the Squeezeback PNG MIME type, dimensions, and VAST closing tag, and updated the Overlay sample position. |
| 2026-07-16 | [4e0c924](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/4e0c924) | Corrected the In-Scene example to use placement 9 and removed its position value. |
| 2026-06-24 | [472b55c](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/472b55c) | Added format-by-format signaling, the reference tables, and request, response, and VAST examples. |
| 2026-06-24 | [9ccd21d](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/9ccd21d) | Created the signaling implementation guide. |
| 2026-06-22 | [1c3cfa6](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/1c3cfa6) | Renamed the Linear Ad File Format Recommendations section and its table-of-contents entry. |
| 2026-06-22 | [087e314](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/087e314) | Added anchors to the v2.0 format and interactivity sections. |
| 2026-06-16 | [ebcdc1f](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/ebcdc1f) | Added the v2.0 table of contents and revised the document structure. |
| 2026-06-16 | [dc6b44b](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/dc6b44b) | Revised placement references, format guidance, interactivity references, and rendition guidance. |
| 2026-06-16 | [c01b893](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/c01b893) | Linked the streaming timeline illustration from v2.0. |
| 2026-06-16 | [a74114d](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/a74114d) | Added the streaming timeline image. |
| 2026-06-16 | [7ff9d72](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/7ff9d72) | Added the placeholder image. |
| 2026-06-16 | [ae6da6d](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/ae6da6d) | Revised the descriptions of linear, nonlinear, and companion ads. |
| 2026-06-16 | [a320b8f](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/a320b8f) | Clarified the README license statement. |
| 2026-06-16 | [0dbffe5](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/0dbffe5) | Linked Ad Format Hero and the contributing IAB Tech Lab groups from the README. |
| 2026-06-16 | [8b4cec7](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/8b4cec7) | Added ready-to-serve video and related file format recommendations. |
| 2026-06-16 | [3818856](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/3818856) | Expanded v2.0 with secure interactivity and related CTV guidance. |
| 2026-06-16 | [d8e4c59](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/d8e4c59) | Created the v2.0 guidelines and CTV format descriptions. |
| 2026-06-16 | [4a75af6](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/4a75af6) | Expanded the README with the initiative, contributors, disclaimer, and license. |
| 2026-06-16 | [a198855](https://github.com/InteractiveAdvertisingBureau/Video-Ad-Format-Guidelines/commit/a198855) | Initialized the repository with its README title. |
