_: {
  services.flatpak.enable = true;

  # flatpak enables fonts.fontDir, which gives xwayland a custom font path causing rebuilds
  programs.xwayland.defaultFontPath = "";
}
