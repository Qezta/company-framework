{
  inputs,
  lib,
  ...
}: {
  imports = [inputs.devshell.flakeModule];

  perSystem = {pkgs, ...}: let
    customLib = import (inputs.infra-nixCfg + "/lib/custom.nix") {inherit (pkgs) lib;};
    apm = customLib.mkApmBin pkgs;
    ## nixpkgs OPA runs its test suite, which does not compile on
    ## x86_64-darwin. The local package skips those checks there.
    open-policy-agent = pkgs.callPackage ../pkgs/opa.nix {};
  in {
    devshells.default = {
      devshell = rec {
        name = "company-framework";
        motd = "{202}Welcome to {91}${name} {202}devshell!{reset} \n $(menu)";
        startup.apm-init.text = customLib.mkApmInit pkgs apm;
        packages = lib.attrsets.attrValues {
          inherit apm open-policy-agent;
          inherit
            (pkgs)
            alejandra
            deadnix
            statix
            nixd
            jq
            yq-go
            check-jsonschema
            regal
            hledger
            gitleaks
            reuse
            actionlint
            typos
            lychee
            ;
        };
      };
      commands = [
        {
          name = "update-exports";
          help = "Regenerate examples/acme/exports";
          command = "nix run .#update-exports";
        }
        {
          name = "update-all";
          help = "Regenerate acme and template exports and docs/options.md";
          command = "nix run .#update-exports && nix run .#update-template-exports && nix run .#update-docs";
        }
        {
          name = "check";
          help = "Run every flake check";
          command = "nix flake check -L";
        }
      ];
    };
  };
}
