{ inputs, ... }:

{
  flake.nixosModules.umbriel =
    {
      config,
      ...
    }:
    {
      imports = [ inputs.umbriel.nixosModules.default ];

      nix.settings = {
        # Noctalia and Umbriel
        ## See: https://docs.noctalia.dev/umbriel/installation/?section=binary-cache#binary-cache
        extra-substituters = [ "https://noctalia.cachix.org" ];
        extra-trusted-public-keys = [
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        ];
      };

      programs.umbriel.enable = true;

      services.gnome.gnome-keyring.enable = true;

      xdg.portal = {
        config.umbriel = {
          "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
        };
      };

      home-manager.sharedModules = [
        {
          xdg = {
            enable = true;

            configFile = {
              "xdg-desktop-portal/umbriel-portals.conf".text = ''
                [preferred]
                org.freedesktop.impl.portal.Secret=${
                  config.xdg.portal.config.umbriel."org.freedesktop.impl.portal.Secret"
                };
                org.freedesktop.impl.portal.FileChooser=${
                  config.xdg.portal.config.common."org.freedesktop.impl.portal.FileChooser"
                };
              '';
            };
          };
        }
      ];
    };
}
