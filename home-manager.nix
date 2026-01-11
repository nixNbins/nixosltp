{ config, pkgs, lib, ... }:
#---------------------------------------------------------------------------------#
let
  dotfiles = "/nixos/configs";
in
{
#---------------------------------------------------------------------------------#
            home.username = "tron";
            home.homeDirectory = "/home/tron";
            home.stateVersion = "25.11";
#FISH-------------------------------------------------------------------------------#
            programs.fish.enable = true;
            users.users.tron.shell = pkgs.fish;
#I3-------------------------------------------------------------------------------#
            programs.i3.enable = true;
            programs.i3lock.enable = true;
            programs.i3status.enable = false;
#APPS---------------------------------------------------------------------------------#
            programs.thunar.enable = true;
            programs.librewolf.enable = true;
            programs.vscodium.enable = true;
#GAMING------------------------------------------------------------------------------#
            services.xserver.videoDrivers = [ "intel" ];

            hardware = {
                    graphics = {
                    enable = true;
                    enable32Bit = true;  # Necessary for Steam, Wine, and DXVK to work properly
                    };
            };

            programs.protonup-qt.enable = true;

            programs = {
                steam = {
                enable = true;
                gamescopeSession.enable = true;  #
            };
                gamemode.enable = true;
               #Adjusts the process priority for better performance
                gamescope = {
                enable = true;
                capSysNice = true;
                };
            };

            # Add gaming-related environment variables
            environment.sessionVariables = {
                STEAM_EXTRA_COMPAT_TOOLS_PATHS = "/home/tron/.steam/root/compatibilitytools.d";  #
            };
#---------------------------------------------------------------------------------#

            home.packages = with pkgs; [
            #I3------------------------------#
                i3
                polybar
                rofi
                picom
            #TERMINAL------------------------#
                alacritty
                fish
            #APPS----------------------------#
                thunar
                librewolf
                vscodium
            #GAMING--------------------------#
                steam
                protonup-qt
                vulkan-tools
                vulkan-loader
            #FONTS---------------------------#
                fira
            ];





   # Create symlinks to system configs, but in nixConfigs folder
  home.file = {
  # Ensure directories exist before symlinks are created
  "${config.home.homeDirectory}/nixConfigs/i3".source = "/dev/null";
  "${config.home.homeDirectory}/nixConfigs/polybar".source = "/dev/null";
  "${config.home.homeDirectory}/nixConfigs/rofi".source = "/dev/null";
  "${config.home.homeDirectory}/nixConfigs/picom".source = "/dev/null";
  "${config.home.homeDirectory}/nixConfigs/alacritty".source = "/dev/null";
  "${config.home.homeDirectory}/nixConfigs/fish".source = "/dev/null";

  # Create symlinks from nixConfigs
  "${config.home.homeDirectory}/nixConfigs/i3/config".source = "${dotfiles}/i3/config";
  "${config.home.homeDirectory}/nixConfigs/polybar/config".source = "${dotfiles}/polybar/config";
  "${config.home.homeDirectory}/nixConfigs/rofi/config.rasi".source = "${dotfiles}/rofi/config.rasi";
  "${config.home.homeDirectory}/nixConfigs/picom/picom.conf".source = "${dotfiles}/picom/picom.conf";
  "${config.home.homeDirectory}/nixConfigs/alacritty/alacritty.yml".source = "${dotfiles}/alacritty/alacritty.yml";
  "${config.home.homeDirectory}/nixConfigs/fish/config.fish".source = "${dotfiles}/fish/config.fish";
};

}
