let
  stableSrc = fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-26.05.tar.gz";
  unstableSrc = fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";

  pkgs = import stableSrc { system = "x86_64-linux"; };
  unstablePkgs = import unstableSrc { system = "x86_64-linux"; };

  runtimeLibs = with pkgs; [
    wayland
    libxkbcommon
    vulkan-loader
    fontconfig
    libxcb
    libglvnd
    mesa
    libXcursor
    libXi
    libXrandr
    alsa-lib
  ];
in
pkgs.mkShell {
  nativeBuildInputs = [
    unstablePkgs.rustc
    unstablePkgs.cargo
    pkgs.pkg-config
  ];
  buildInputs = runtimeLibs;

  shellHook = ''
    export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath runtimeLibs}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  '';
}
