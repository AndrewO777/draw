{
  description = "A simple fast drawing program using SDL3";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f system);
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          draw = pkgs.stdenv.mkDerivation {
            pname = "draw";
            version = "0.1.0";

            src = ./.;

            nativeBuildInputs = [ pkgs.pkg-config ];
            buildInputs = [ pkgs.sdl3 ];

            buildPhase = ''
              runHook preBuild
              make COMPILER_FLAGS="-Wall -Wextra" LINKER_FLAGS="-lSDL3" -j$NIX_BUILD_CORES
              runHook postBuild
            '';

            installPhase = ''
              runHook preInstall
              install -Dm755 draw $out/bin/draw
              runHook postInstall
            '';

            meta = with nixpkgs.lib; {
              description = "A simple fast drawing program using SDL3";
              license = licenses.gpl3Plus;
              platforms = platforms.unix;
              mainProgram = "draw";
            };
          };

          default = self.packages.${system}.draw;
        });

      devShells = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              gcc
              gnumake
              pkg-config
              sdl3
            ];
          };
        });
    };
}
