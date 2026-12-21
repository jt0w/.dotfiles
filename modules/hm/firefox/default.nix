{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.firefox;
in {
  options = {
    userConf.firefox = {
      enable = lib.mkEnableOption "Whether to enable firefox";
    };
  };

  config = lib.mkIf cfg.enable {
    stylix.targets.firefox.profileNames = ["default"];
    programs.firefox = {
      enable = true;
      profiles.default = {
        settings = {
          "general.autoScroll" = true;
          "browser.download.panel.shown" = true;
          "browser.toolbars.bookmarks.visibility" = "newtab";
          "browser.compactmode.show" = true;
          "widget.non-native-theme.scrollbar.style" = 3;
          "browser.tabs.closeWindowWithLastTab" = false;
          "mousewheel.default.delta_multiplier_y" = 300;

          "browser.vpn_promo.enabled" = false;
          "extensions.pocket.enabled" = false;

          "toolkit.telemetry.*" = false;
          "datareporting.usage.uploadEnabled" = false;
          "browser.dataFeatureRecommendations.enabled" = false;
          "browser.newtabpage.activity-stream.feeds.recommendationprovider" = false;
          "browser.newtabpage.activity-stream.feeds.recommendationproviderswitcher" = false;
          "extensions.htmlaboutaddons.recommendations.enabled" = false;

          "network.http.rcwn.enabled" = false;
          "general.smoothScroll.msdPhysics.enabled" = true;

          "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          "sidebar.revamp" = false;
        };
        userChrome = ''
            #TabsToolbar			{ display: none				!important;	}
          #sidebar-header      	{ display: none				!important;	}
          #sidebar-box			{ padding-inline-start: 0px !important;	}

                * {
            border-radius: 0px !important;
          }
        '';

        search = {
          default = "duckduckgo";
          engines = {
            "unduck" = {
              urls = [
                {
                  template = "https://unduck.link";
                  params = [
                    {
                      name = "q";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];
            };

            "Nix" = {
              urls = [
                {
                  template = "https://mynixos.com/search";
                  params = [
                    {
                      name = "q";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];
              icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
              definedAliases = ["@nix"];
            };
            "Github" = {
              urls = [
                {
                  template = "https://github.com/search";
                  params = [
                    {
                      name = "type";
                      value = "repositories";
                    }
                    {
                      name = "q";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];

              definedAliases = ["@gh"];
            };
            "Github User" = {
              urls = [
                {
                  template = "https://github.com/search";
                  params = [
                    {
                      name = "type";
                      value = "users";
                    }
                    {
                      name = "q";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];

              definedAliases = ["@ghu"];
            };
          };
          force = true;
        };
        extensions = {
          force = true;
          packages = with pkgs.nur.repos.rycee.firefox-addons; [
            stylus
            bitwarden
            sponsorblock
            darkreader
            vimium
            ublock-origin
            unpaywall
            return-youtube-dislikes
            sidebery
            zotero-connector
          ];
        };
        arkenfox = {
          enable = true;
          "0000".enable = true;
          "0100".enable = true;
          "0200".enable = true;
          "0300".enable = true;
          "0400".enable = false;
          "0600".enable = false;
          "0700".enable = true;
          "0800".enable = true;
          "0900".enable = true;
          "1000".enable = true;
          "1200".enable = true;
          "1700".enable = true;
          "2600".enable = true;
          "2700".enable = true;
        };
      };
    };
  };
}
