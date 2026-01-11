{ config, pkgs, lib, ... }:

{
  imports = [ ./hardware-configuration.nix ];

#COMMON----------------------------------------------------------------------#
            system.stateVersion = "25.11";
            nix.settings.experimental-features = [ "nix-command" "flakes" ];

            boot.kernelPackages = pkgs.linuxPackages_latest;
            boot.loader.systemd-boot.enable = true;
            boot.loader.efi.canTouchEfiVariables = true;

            nixpkgs.config.allowUnfree = true;

            time.timeZone = "America/Los_Angeles";

            i18n.defaultLocale = "en_US.UTF-8";
            i18n.extraLocaleSettings = {
                LC_ADDRESS = "en_US.UTF-8";
                LC_IDENTIFICATION = "en_US.UTF-8";
                LC_MEASUREMENT = "en_US.UTF-8";
                LC_MONETARY = "en_US.UTF-8";
                LC_NAME = "en_US.UTF-8";
                LC_NUMERIC = "en_US.UTF-8";
                LC_PAPER = "en_US.UTF-8";
                LC_TELEPHONE = "en_US.UTF-8";
                LC_TIME = "en_US.UTF-8";
            };
            #FILESYSTEM
            services.udisks2.enable = true;
            services.gvfs.enable = true;
#NETWORKING-----------------------------------------------------------------#
            networking.hostName = "grid2";
            networking.wireless.enable = true;
            networking.networkmanager.enable = true;
#USER-----------------------------------------------------------------------#
            users.users.tron = {
                isNormalUser = true;
                shell = pkgs.fish;
                extraGroups = [ "wheel" "networkmanager" "audio" "video" "input" "lp" "storage" "gamemode"];
            };

#SOUND----------------------------------------------------------------------#
            security.rtkit.enable = true;

            services.pipewire = {
                enable = true;

                audio.enable = true;
                pulse.enable = true;
                wireplumber.enable = true;

                alsa = {
                    enable = true;
                    support32Bit = true;
                };
            };
#POWER+INTEL----------------------------------------------------------------------#

            services.tlp.enable = true;
            services.thermald.enable = true;

            hardware.cpu.intel.updateMicrocode = true;

#X11----------------------------------------------------------------------#
            services.xserver = {
                enable = true;
                layout = "us";
                displayManager.startx.enable = false;

                displayManager.sddm.enable = true;

                displayManager.sddm.autoLogin = {
                enable = true;
                user = "tron";
                };

            };




            environment.systemPackages = with pkgs; [
                #X11
                xorg.xrandr
                xorg.xinit
                thermald
                tlp
                tlp-rdw

	];







}

