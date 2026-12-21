{
  config,
  flake-dir,
  private,
  lib,
  ...
}: let
  cfg = config.userConf.mail;
in {
  options = {
    userConf.mail = {
      enable = lib.mkEnableOption "Enable mail Config";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.mbsync.enable = true;
    services.mbsync.enable = true;
    programs.msmtp.enable = true;

    accounts.email = {
      maildirBasePath = "Mail";
      accounts = {
        private = {
          primary = true;
          address = private.emailAddress;
          userName = private.emailUser;
          realName = private.realName;
          imap = {
            host = "imap.mail.me.com";
            port = 993;
          };
          smtp = {
            host = "smtp.mail.me.com";
            port = 587;
            tls.useStartTls = true;
          };
          gpg = {
            key = private.gpgKey;
            signByDefault = true;
          };
          passwordCommand = "cat ${config.sops.secrets.email_password.path}";
          mbsync = {
            enable = true;
            create = "maildir";
          };
          msmtp.enable = true;
        };
        iserv = {
          address = private.iservEmail;
          userName = private.iservUser;
          realName = private.realName;
          imap = {
            host = "gymnasium-greven.de";
            port = 993;
          };
          smtp = {
            host = "smtp.mail.me.com";
            port = 587;
          };
          passwordCommand = "cat ${config.sops.secrets.iserv_password.path}";
          mbsync = {
            enable = true;
            create = "maildir";
          };
          msmtp.enable = true;
        };
      };
    };
  };
}
