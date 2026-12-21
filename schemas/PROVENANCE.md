# Schemas written for this project

These are authored here (MIT), because no official JSON Schema exists.

| Schema | Based on |
| --- | --- |
| `company.schema.json` | The framework's own `spec.json` format. |
| `projection.schema.json` | The framework's own `public/projection.json` format. Closed objects so no personal field can be added unnoticed. |
| `pricing.schema.json` | The framework's own `pricing.json` format (the `pricing` definition of `company.schema.json`). |
| `design-tokens.schema.json` | [Design Tokens Format Module 2025.10](https://www.w3.org/community/reports/design-tokens/CG-FINAL-format-20251028/) and [Color Module 2025.10](https://www.w3.org/community/reports/design-tokens/CG-FINAL-color-20251028/) (W3C Design Tokens Community Group final reports, 2025-10-28), restricted to the `color` (sRGB) and `fontFamily` tokens the brand exporter emits. Retrieved 2026-12-21. |
| `scim.schema.json` | [RFC 7643](https://www.rfc-editor.org/rfc/rfc7643) §4.1 (User), §4.2 (Group), §8.7.1 (schema URNs) and [RFC 7644](https://www.rfc-editor.org/rfc/rfc7644) §3.4.2 (ListResponse), restricted to the attributes the SCIM exporter emits. Retrieved 2026-11-16. |

OpenSLO also publishes no JSON Schema; OpenSLO exports are validated with the
reference CLI instead (`pkgs/oslo.nix`, OpenSLO/oslo `v0.13.0`, Apache-2.0).
