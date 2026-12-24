{
  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  homebrew = {
    casks = [
      "languagetool"
      "ghostty"
      "docker"
      "nightshade"
    ];

    brews = [
      "colima"
      "proctools"
      "qemu"
      "aspect"
      "bazel"
      "mkvtoolnix"
      "fx-upscale"
    ];
  };
}
