{lib, ...}: let
  inherit (lib) mkOption types;
  nullableEmail = description:
    mkOption {
      type = types.nullOr types.str;
      default = null;
      example = "hello@example.com";
      inherit description;
    };
in {
  options.company.entity = {
    name = mkOption {
      type = types.str;
      example = "Acme";
      description = "Everyday name of the company.";
    };
    legalName = mkOption {
      type = types.str;
      example = "Acme Widgets Private Limited";
      description = "Registered legal name.";
    };
    shortName = mkOption {
      type = types.nullOr types.str;
      default = null;
      example = "acme";
      description = "Short identifier, e.g. for prefixes and slugs.";
    };
    description = mkOption {
      type = types.str;
      example = "Makes widgets.";
      description = "One-sentence description of what the company does.";
    };
    jurisdiction = mkOption {
      type = types.str;
      example = "IN";
      description = "Country of incorporation (ISO 3166-1 alpha-2), optionally followed by a region, e.g. `IN-KA`.";
    };
    registration = mkOption {
      type = types.attrsOf types.str;
      default = {};
      example = {cin = "U00000KA2026PTC000000";};
      description = "Public registration identifiers only (never tax secrets or bank details).";
    };
    domains = mkOption {
      type = types.listOf types.str;
      default = [];
      example = ["example.com"];
      description = "Internet domains the company owns, primary first.";
    };
    contacts = {
      general = nullableEmail "General contact address.";
      security = nullableEmail "Address for security reports.";
      legal = nullableEmail "Address for legal notices.";
      privacy = nullableEmail "Address for privacy and data-protection requests.";
    };
    links = mkOption {
      type = types.attrsOf types.str;
      default = {};
      example = {
        website = "https://example.com";
        github = "https://github.com/example";
      };
      description = "Public links keyed by name.";
    };
    ## Brand identity. Names become design-token and CSS variable names, so
    ## they are limited to letters, digits, `-` and `_` (DTCG forbids `.`,
    ## `{`, `}` and a leading `$`; CSS custom properties need plain idents).
    brand = {
      colors = mkOption {
        type = types.attrsOf types.str;
        default = {};
        example = {
          primary = "#ff0052";
          background = "#060606";
        };
        description = "Brand colours as hex (`#rgb` or `#rrggbb`), keyed by name. Exported as design tokens and CSS variables.";
      };
      ## Only the two values of the CSS `prefers-color-scheme` media query, so
      ## the export needs no selector or script convention.
      colorSchemes = lib.genAttrs ["light" "dark"] (scheme:
        mkOption {
          type = types.attrsOf types.str;
          default = {};
          example =
            if scheme == "light"
            then {
              background = "#ffffff";
              text = "#111827";
            }
            else {
              background = "#111827";
              text = "#f9fafb";
            };
          description = ''
            Colours that replace the ones in `brand.colors` for people whose
            system asks for a ${scheme} colour scheme. Name only the colours
            that change; each must exist in `brand.colors`. Exported as a
            `prefers-color-scheme: ${scheme}` block in the CSS files and as
            `brand/brand.${scheme}.tokens.json`.
          '';
        });
      fonts = mkOption {
        type = types.attrsOf (types.either types.str (types.nonEmptyListOf types.str));
        default = {};
        example = {
          heading = "Roboto Flex";
          body = ["Inter" "sans-serif"];
        };
        description = ''
          Font families keyed by role. A list gives fallbacks, most preferred
          first; CSS generic families (`sans-serif`, `monospace`...) are
          written unquoted in the CSS export.
        '';
      };
      logo = mkOption {
        type = types.nullOr types.str;
        default = null;
        example = "assets/logo.svg";
        description = "Primary logo path relative to the company repository root.";
      };
      logos = mkOption {
        default = {};
        description = ''
          Every mark the company uses, keyed by name. Each lists its files by
          variant, so tools and agents pick the right one (dark or light
          background, vector or raster, 3D) without guessing.
        '';
        example = lib.literalExpression ''
          {
            mark = {
              description = "Primary mark.";
              files = {
                svg-dark = "assets/logos/mark-dark.svg";
                svg-light = "assets/logos/mark-light.svg";
                png = "https://example.com/mark.png";
              };
            };
          }
        '';
        type = types.attrsOf (types.submodule {
          options = {
            description = mkOption {
              type = types.str;
              default = "";
              example = "Primary mark, for dark backgrounds.";
              description = "What the mark is and when to use it.";
            };
            files = mkOption {
              type = types.attrsOf types.str;
              example = {svg-dark = "assets/logos/mark-dark.svg";};
              description = ''
                Files keyed by variant: a path relative to the company
                repository root (checked to exist when `company.root` is set)
                or an `https://` URL.
              '';
            };
          };
        });
      };
      guidelines = mkOption {
        type = types.listOf types.str;
        default = [];
        example = ["Use the primary colour for links and highlights only."];
        description = "Usage rules for people and AI agents, one per entry. Exported in the agent context.";
      };
    };
  };
}
