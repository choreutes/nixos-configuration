{
  nixpkgs-unstable,
  firefox-addons
}:

{
  lib,
  pkgs,
  ...
}:

let
  unfree-predicate = pkg: builtins.elem (lib.getName pkg) [ "claude-code" "steam-unwrapped" ];

  pkgs-unstable = import nixpkgs-unstable {
    config.allowUnfreePredicate = (unfree-predicate);

    system = pkgs.stdenv.hostPlatform.system;
  };

  unstable-previews-overlay = final: prev: {
    claude-code = pkgs-unstable.claude-code;
    papis = pkgs-unstable.papis.override { withOptDeps = true; };
  };

  firefox-addons-overlay = final: prev: {
    firefox-addons = firefox-addons.packages.${prev.stdenv.hostPlatform.system};
  };
in
  {
    config = {
      nixpkgs = {
        config.allowUnfreePredicate = (unfree-predicate);

        overlays = [
          (firefox-addons-overlay)
          (unstable-previews-overlay)
        ];
      };
    };
  }
