{
  description = "Multithreaded TIDAL Media Downloader Next Generation! Up to HiRes Lossless / TIDAL MAX 24-bit, 192 kHz and Dolby Atmos.";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = inputs@{
    self,
    nixpkgs,
    flake-utils,
    ...
  }: flake-utils.lib.eachDefaultSystem (system: let
      pkgs = nixpkgs.legacyPackages.${system};
      lib = pkgs.lib;
      python3Packages = pkgs.python312Packages;
      fetchPypi = pkgs.fetchPypi;
    in rec {
      defaultPackage = python3Packages.buildPythonApplication rec {
        pname = "tidal-dl-ng";
        version = "0.33.1";
        format = "pyproject";
        doCheck = false;

        src = ./.;

        nativeCheckInputs = [
          python3Packages.pytestCheckHook
          python3Packages.pytest-xdist
        ];

        nativeBuildInputs = [python3Packages.setuptools-scm];

        propagatedBuildInputs = [
          python3Packages.poetry-core
          python3Packages.ansi2html
          python3Packages.coloredlogs
          python3Packages.dataclasses-json
          python3Packages.m3u8
          python3Packages.mutagen
          python3Packages.pathvalidate
          python3Packages.pycryptodome
          python3Packages.python-ffmpeg
          python3Packages.requests
          python3Packages.rich
          python3Packages.tidalapi
          python3Packages.toml
          python3Packages.typer
          python3Packages.pyside6
          pkgs.ffmpeg
        ];

        meta = {
          description = "Multithreaded TIDAL Media Downloader Next Generation! Up to HiRes Lossless / TIDAL MAX 24-bit, 192 kHz and Dolby Atmos.";
          homepage = "https://github.com/FunWarry/tidal-dl-ng-For-DJ";
          license = lib.licenses.agpl3Only;
          maintainers = with lib.maintainers; [dmoonfire];
        };
      };
    });
}
