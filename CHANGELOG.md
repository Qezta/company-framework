# Changelog

All notable changes to this project are documented here. The format is based
on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project
adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.5.0](https://github.com/Qezta/company-framework/compare/v0.4.1...v0.5.0) (2027-01-01)


### Features

* **brand:** export brand as design tokens, CSS and Tailwind theme ([#21](https://github.com/Qezta/company-framework/issues/21)) ([5ed4bb1](https://github.com/Qezta/company-framework/commit/5ed4bb1450558e405f8223fd814ac8b10178b6e0))
* **brand:** export light and dark colour schemes ([#24](https://github.com/Qezta/company-framework/issues/24)) ([66e5d95](https://github.com/Qezta/company-framework/commit/66e5d95c178ace4e39a3fc205d20c5175883669b))

## [0.4.1](https://github.com/Qezta/company-framework/compare/v0.4.0...v0.4.1) (2026-12-14)


### Bug Fixes

* **template:** make bare nix fmt format the new company ([d10f570](https://github.com/Qezta/company-framework/commit/d10f570edbe6ef0887e326f9f45ed30608f9d597))
* **template:** make bare nix fmt format the new company ([59707f7](https://github.com/Qezta/company-framework/commit/59707f784ce0248fa929c804d7084f7095d41da9))

## [0.4.0](https://github.com/Qezta/company-framework/compare/v0.3.0...v0.4.0) (2026-11-17)


### Features

* **mcp:** add a read-only MCP server over the company spec ([d9f60a9](https://github.com/Qezta/company-framework/commit/d9f60a9e9aac79e89677f3fd8a7601799c6a131d))
* **mcp:** add a read-only MCP server over the company spec ([ff40691](https://github.com/Qezta/company-framework/commit/ff4069118bfae0b0d9911584fb3b10a760205253))


### Bug Fixes

* **mcp:** support both mcp 1.x and 2.x ([c793510](https://github.com/Qezta/company-framework/commit/c7935108aec45893358683bc2876d5c37a150fff))

## [0.3.0](https://github.com/Qezta/company-framework/compare/v0.2.0...v0.3.0) (2026-11-17)


### Features

* **exports:** add a public projection with no personal data ([eeb3ccb](https://github.com/Qezta/company-framework/commit/eeb3ccb613ecb8feba506b6b0dde51279de1e50a))
* **exports:** add a public projection with no personal data ([2060b7e](https://github.com/Qezta/company-framework/commit/2060b7e9576877d142e4cedbed1df09529114b5f))

## [0.2.0](https://github.com/Qezta/company-framework/compare/v0.1.0...v0.2.0) (2026-11-16)

### Features

- **documents:** render Markdown documents with entity placeholders ([9907de7](https://github.com/Qezta/company-framework/commit/9907de7d85a4184626e9b597d590367005d40085))
- **documents:** render Markdown documents with entity placeholders ([be845bc](https://github.com/Qezta/company-framework/commit/be845bc96d42751197d738c56240922a06ed1054))

### Bug Fixes

- **documents:** use a placeholder regex Linux Nix accepts ([7453b09](https://github.com/Qezta/company-framework/commit/7453b094006652a33dc1e724734c13ac478deb81))

## 0.1.0 (2026-11-16)

### Features

- **examples:** add fictional acme company with committed exports ([de1e7c9](https://github.com/Qezta/company-framework/commit/de1e7c971794dacba5eed2ced0fb472a0187afa9))
- **examples:** exercise every exporter in the acme example ([6a471c1](https://github.com/Qezta/company-framework/commit/6a471c1014c384d052def3c31c6624822d42286d))
- **exports:** add Backstage, SCIM, CODEOWNERS, OPA, Serverless Workflow, Mermaid, OpenSLO, AGENTS.md and pricing exporters ([c560f07](https://github.com/Qezta/company-framework/commit/c560f0771f88cf2bccf1c825bb4147a8381bb568))
- **exports:** add spec.json exporter and its JSON Schema ([8f321a0](https://github.com/Qezta/company-framework/commit/8f321a017403186fbf12cbe38e9aca2e4521f2c9))
- **flake:** add flake-parts module with exports, update app and drift check ([8f8688a](https://github.com/Qezta/company-framework/commit/8f8688a37716c525e593fffe4c5c91696be08360))
- framework core (phase 1) ([441802a](https://github.com/Qezta/company-framework/commit/441802a95e5b6a42636bf1fc21f1be66bc938740))
- **lib:** add derived facts, shared reference checks and date arithmetic ([b4edc69](https://github.com/Qezta/company-framework/commit/b4edc690343f054722e382d0607a05449ff83681))
- **lib:** add evalCompany core with date and graph helpers ([3f01b81](https://github.com/Qezta/company-framework/commit/3f01b81083a0ac73592c7e55e7f416196182d595))
- **modules:** add entity, people, roles, domains and systems options ([7737818](https://github.com/Qezta/company-framework/commit/77378186537bdeb8b5b21fc0af2b84b77a43d9a5))
- **modules:** add policies, processes, reliability, pricing and decisions ([00d13c8](https://github.com/Qezta/company-framework/commit/00d13c824baab3179449e83e170080aa6b96563e))
- standard exporters, validation and template (phase 2) ([ebd9112](https://github.com/Qezta/company-framework/commit/ebd91127f2b4b9f4122b3b7e92e0678abe6dc3a0))
- **template:** add a nix flake init template that passes its checks ([975ec8e](https://github.com/Qezta/company-framework/commit/975ec8e6ab9a045bd17137ff22074f36917acd1b))
- **validate:** validate every export against its standard ([8fbf283](https://github.com/Qezta/company-framework/commit/8fbf28362ec02615a2b08679772e5ea153c30171))

### Bug Fixes

- **ci:** keep Rego lint portable across Regal versions ([14ce037](https://github.com/Qezta/company-framework/commit/14ce037a76f314f0aa2785f0e2b8e2ce39d6167b))
- **exports:** serialize JSON and YAML in pure Nix for cross-platform stability ([fbab5ec](https://github.com/Qezta/company-framework/commit/fbab5ecb0fc6855caf842339027dbd8aa589f18e))
- **release:** start versioning at 0.1.0 ([4cef530](https://github.com/Qezta/company-framework/commit/4cef5304c1f6df80d87f803dee3e55a645bffccb))
- **release:** start versioning at 0.1.0 ([9c1fdd8](https://github.com/Qezta/company-framework/commit/9c1fdd83f8560d1af3f1e983b42c12da85dfc2f6))

## [Unreleased]

### Added

- `lib.evalCompany`, `lib.checkedFiles`, `lib.failedAssertions` and `lib.materialize`.
- Options for `company.entity`, `people`, `roles`, `domains`, `systems` and `asOf`, with cross-reference, cycle, date, email, colour and GitHub checks.
- `spec.json` exporter and its JSON Schema (`schemas/company.schema.json`).
- `flakeModules.company` with `exports`/`spec` packages, `update-exports` app and drift check.
- Fictional example company in `examples/acme`.
- Options for `policies`, `processes`, `reliability.slos`, `pricing`, `decisions`, `root`.
- Exporters: Backstage catalog, SCIM 2.0, CODEOWNERS, OPA data + Rego policies, Serverless Workflow 1.0.3, Mermaid, OpenSLO v1, AGENTS.md, llms.txt, pricing.json; disabled Pirol stub.
- `company-exports-valid` check validating every export against its standard.
- Generated `docs/options.md`, `docs/standards.md`, `nix flake init` template.
