{
  private,
  user,
  ...
}: {
  home = {
    username = user;
    homeDirectory = "/home/" + user;
  };
  programs.home-manager.enable = true;
  home.stateVersion = "23.05";

  userConf = {
    stylix.enable = true;
    emacs.enable = true;
    neovim.enable = true;
    foot.enable = true;
    fuzzel.enable = true;
    git.enable = true;
    mail.enable = true;
    mpd.enable = true;
    bash.enable = true;
    sops.enable = true;
    sway.enable = true;
    art.enable = true;
    audio.enable = true;
    firefox.enable = true;
    games.enable = true;
    misc.enable = true;
    util.enable = true;
    virtualisation.enable = true;
    direnv.enable = true;
  };

  home.sessionVariables = {
    MANPAGER = "nvim +Man!";
    USER_FULL_NAME = private.realName;
    PRIVATE_EMAIL_ADDRESS = private.emailAddress;
    ISERV_EMAIL_ADDRESS = private.iservEmail;
  };
}
