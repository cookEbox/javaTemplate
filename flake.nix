{
  description = "Java dev shell flake template (JDK 17 + JDTLS + Docker)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    let
      systems = flake-utils.lib.defaultSystems;
    in
    flake-utils.lib.eachSystem systems (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };

        jdk = pkgs.jdk17;
      in {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            jdk
            maven
            gradle
            jdt-language-server
            git
            curl
            jq
            docker
            docker-compose
          ];

          shellHook = ''
            export JAVA_HOME=${jdk}
            echo "[java-dev] JAVA_HOME set to $JAVA_HOME"
            echo "[java-dev] jdtls available on PATH (for Neovim LSP)."
            echo "[java-dev] docker & docker-compose available for service containers."
          '';
        };
      }
    )
    //
    {
      templates.default = {
        description = "Java dev flake template (JDK 17, JDTLS, Docker).";
        path = ./.;
      };
    };
}

