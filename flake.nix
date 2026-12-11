{
  description = "JMusic development environment for Android and Compose Desktop";

  inputs.nixpkgs.url = "git+https://github.com/NixOS/nixpkgs.git?ref=nixos-unstable&shallow=1";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      jdk = pkgs.jdk25;

      # Use the same Kotlin Toolchain release as the project, not the standalone kotlinc.
      kotlinToolchain = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
        pname = "kotlin-toolchain";
        version = "0.15.0";
        src = pkgs.fetchurl {
          url = "https://packages.jetbrains.team/maven/p/amper/amper/org/jetbrains/kotlin/kotlin-cli/${finalAttrs.version}/kotlin-cli-${finalAttrs.version}-dist.tgz";
          hash = "sha256-sbvT+klXcdTA8fNa1F0kV++95osLTa2qmM+HkNtF4/A=";
        };
        sourceRoot = ".";
        nativeBuildInputs = [ pkgs.makeWrapper ];
        dontBuild = true;
        installPhase = ''
          runHook preInstall
          dist="$out/libexec/kotlin-toolchain"
          mkdir -p "$dist" "$out/bin"
          cp -r bin extra lib licenses third-party-sources NOTICE.txt kotlin-cli.args "$dist/"
          makeWrapper ${pkgs.runtimeShell} "$out/bin/kotlin" \
            --add-flags "$dist/bin/launcher.sh" \
            --set KOTLIN_CLI_JAVA_HOME ${jdk.home}
          runHook postInstall
        '';
      });

      desktopLibraries = pkgs.lib.makeLibraryPath [
        pkgs.fontconfig
        pkgs.freetype
        pkgs.libGL
        pkgs.libx11
        pkgs.libxcursor
        pkgs.libxext
        pkgs.libxi
        pkgs.libxrandr
        pkgs.libxrender
        pkgs.libxxf86vm
      ];
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [ jdk kotlinToolchain pkgs.android-tools ];
        JAVA_HOME = jdk.home;

        shellHook = ''
          # Android components are provisioned by the Kotlin Toolchain. Never
          # direct it to an SDK in the read-only Nix store.
          sdk="''${ANDROID_HOME:-''${ANDROID_SDK_ROOT:-}}"
          if [ ! -w "$sdk" ]; then
            sdk="$HOME/Android/Sdk-kotlin-toolchain"
          fi
          export ANDROID_HOME="$sdk" ANDROID_SDK_ROOT="$sdk"
          unset sdk

          export LD_LIBRARY_PATH="${desktopLibraries}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
          if [ -d /run/opengl-driver/lib ]; then
            export LD_LIBRARY_PATH="/run/opengl-driver/lib:$LD_LIBRARY_PATH"
          fi
        '';
      };
    };
}
