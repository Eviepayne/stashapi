{
  description = "python3 with stashapi";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
    p = pkgs.python3Packages;

    # Pick ONE source. PyPI (simple) or GitHub (pin a commit).
    stashapi = p.buildPythonPackage rec {
      pname = "stashapi";
      version = "0.1.1";  # set real version if using PyPI

      src = pkgs.fetchFromGitHub {
        owner = "stg-annon"; repo = "stashapi"; rev = "d00188be09423f000fa484b89719d98518a008ce";
        sha256 = "sha256-pjLKUTbd7VB0S7iFLOGrx/Vp8dGNqqLOFLHEpu4Cwks=";
      };
      format = "pyproject";
      nativeBuildInputs = [ p.hatchling p.hatch-vcs ];

      propagatedBuildInputs = with p; [
        requests
        websocket-client
        pydantic
      ];

      doCheck = false;
      pythonImportsCheck = [ "stashapi" ];
    };

    stashpy = pkgs.python3.withPackages (_: [ stashapi ]);
  in {
    packages.${system}.default = stashpy;
  };
}

