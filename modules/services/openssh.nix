{ config, lib, ... }:
{
  options.svc.openssh.enable = lib.mkEnableOption "SSH logins, with keys only";

  config = lib.mkIf config.svc.openssh.enable {
    services.openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "prohibit-password";
      };
    };
  };
}
