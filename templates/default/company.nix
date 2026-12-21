## Your company. Replace every "TODO" and run:
##   nix run .#update-exports && git add exports && nix flake check
## Option reference: https://github.com/Qezta/company-framework/blob/main/docs/options.md
{
  company = {
    root = ./.;
    decisionsDir = "decisions";

    entity = {
      name = "TODO: Company";
      legalName = "TODO: Company Private Limited";
      description = "TODO: one sentence about what the company does.";
      jurisdiction = "TODO";

      ## Placeholder brand: neutral values that show the shape and generate
      ## brand/ exports (design tokens, CSS, Tailwind theme). Replace them.
      brand = {
        colors = {
          primary = "#6b7280"; # TODO: your main brand colour
          background = "#ffffff"; # TODO
          text = "#111827"; # TODO
          muted = "#9ca3af"; # TODO
        };
        fonts = {
          heading = ["system-ui" "sans-serif"]; # TODO: your heading family first
          body = ["system-ui" "sans-serif"]; # TODO: your body family first
        };
        logo = "assets/logo.svg"; # TODO: replace the placeholder file
        logos.mark = {
          description = "TODO: describe your primary mark and when to use it.";
          files.svg = "assets/logo.svg";
        };
        guidelines = ["TODO: one usage rule per entry, e.g. which colour is for links only."];
      };
    };

    roles.founder = {
      description = "Sets direction and is accountable for everything.";
      responsibilities = ["TODO: list responsibilities"];
    };

    people.founder = {
      displayName = "TODO: Your Name";
      email = "you@example.com";
      roles = ["founder"];
    };

    policies.security = {
      title = "Security";
      owner = "founder";
      doc = "policies/security.md";
    };

    processes.onboarding = {
      title = "Onboarding";
      owner = "founder";
      doc = "processes/docs/onboarding.md";
      steps = [
        {
          id = "prepare";
          title = "Prepare accounts";
          role = "founder";
          next = ["welcome"];
        }
        {
          id = "welcome";
          title = "Welcome call";
          role = "founder";
        }
      ];
    };
  };
}
