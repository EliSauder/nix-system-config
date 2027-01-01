# Fonts by what they are for, so that a machine doesn't list them one by one:
# `categories` are kinds of text, `scripts` are writing systems.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.sys.fonts;

  categories = with pkgs; {
    nerdfont = [ nerd-fonts.fira-code ];
    programming = [
      fira-code
      fira-code-symbols
      iosevka
    ];
    # documents and interfaces; includes free stand-ins for Arial, Times, Courier
    text = [
      fira
      fira-sans
      fira-go
      freefont_ttf
      gyre-fonts
      liberation_ttf
    ];
    math = [ fira-math ];
    emoji = [ noto-fonts-color-emoji ];
    # a plain glyph for nearly every character, where no other font has one
    fallback = [
      unifont
      unifont_upper
    ];
  };

  european = [ pkgs.noto-fonts-lgc-plus ];
  # one package for Chinese, Japanese and Korean
  cjk = [
    pkgs.noto-fonts-cjk-sans
    pkgs.noto-fonts-cjk-serif
  ];

  scripts = with pkgs; {
    latin = european;
    greek = european;
    cyrillic = european;
    chinese = cjk;
    japanese = cjk ++ [
      ipafont
      kochi-substitute
    ];
    korean = cjk;
    arabic = [
      amiri
      scheherazade-new
      vazir-fonts
    ];
    hebrew = [ culmus ];
    devanagari = [ lohit-fonts.devanagari ];
    thai = [ tlwg ];
  };

  choice =
    set: description:
    lib.mkOption {
      type = lib.types.listOf (lib.types.enum (builtins.attrNames set));
      default = [ ];
      inherit description;
    };
in
{
  options.sys.fonts = {
    enable = lib.mkEnableOption "fonts, by category and script";
    categories = choice categories "Kinds of fonts to install.";
    scripts = choice scripts "Writing systems to install fonts for.";
  };

  config = lib.mkIf cfg.enable {
    fonts.packages = lib.unique (
      lib.concatMap (name: categories.${name}) cfg.categories
      ++ lib.concatMap (name: scripts.${name}) cfg.scripts
    );
  };
}
