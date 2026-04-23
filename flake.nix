{
  description = "grafana-cli — a command-line tool for interacting with Grafana and Grafana Cloud";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages.default = pkgs.buildGoModule {
          pname = "grafana-cli";
          version = "0.13.0";

          src = ./.;

          subPackages = [ "cmd/grafana" ];

          # Run `nix build` with this set to `pkgs.lib.fakeHash` to get the
          # correct hash, then replace it here.
          vendorHash = "sha256-2tOLpD86san6YKPm/4uu8dioBvA7rhrR7ZmSgn3QmEc=";
        };

        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            go
            golangci-lint
          ];
        };

        apps.default = {
          type = "app";
          program = "${self.packages.${system}.default}/bin/grafana";
        };
      }
    );
}
