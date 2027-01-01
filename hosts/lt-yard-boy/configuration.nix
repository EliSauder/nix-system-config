{
  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  homebrew = {
    casks = [
      "languagetool-desktop"
      "ghostty"
      "docker-desktop"
      "nightshade"
    ];

    brews = [
      "colima"
      "proctools"
      "qemu"
      "aspect-build/aspect/aspect"
      "bazel"
      "mkvtoolnix"
      "fx-upscale"
    ];
  };
}
