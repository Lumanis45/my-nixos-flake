{ config, pkgs, lib, ... }:
{
	imports = [./hardware-configuration.nix];

	boot.loader.systemd-boot.enable = true;
	boot.loader.efi.canTouchEfiVariables = true;

	boot.kernelPackages = pkgs.linuxPackages_latest;

	networking.hostName = "asus_nixos";
	networking.networkmanager.enable = true;

	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	time.timeZone = "Europe/Kyiv";
	i18n.defaultLocale = "ru_UA.UTF-8";

	i18n.extraLocaleSettings = {
		LC_ADDRESS = "uk_UA.UTF-8";
		LC_IDENTIFICATION = "uk_UA.UTF-8";
		LC_MEASUREMENT = "uk_UA.UTF-8";
		LC_MONETARY = "uk_UA.UTF-8";
		LC_NAME = "uk_UA.UTF-8";
    		LC_NUMERIC = "uk_UA.UTF-8";
    		LC_PAPER = "uk_UA.UTF-8";
    		LC_TELEPHONE = "uk_UA.UTF-8";
    		LC_TIME = "uk_UA.UTF-8";
  	};

  	services.xserver.xkb = {
    		layout = "us";
    		variant = "";
  	};

	programs.hyprland = {
		enable = true;
		xwayland.enable = true;
	};

	services.displayManager.ly = {
  		enable = true;
  		settings = {
    			animation = 2; 
    			bg = 0;          
    			fg = 7;         
    			main_box_bg = 8; 
    			box_border = 2; 
  		};
	};
	security.polkit.enable = true;

  	users.users.danil = {
		isNormalUser = true;
		description = "Danil Lumanis";
		extraGroups = [ "networkmanager" "wheel" "video" "render" "audio" "input" "dialout" "adbusers"];
		packages = with pkgs; [];
	};

	nixpkgs.config.allowUnfree = true;

	environment.systemPackages = with pkgs; [
		git
		zsh-powerlevel10k
	];

	programs.vim = {
		enable 		= true;
		defaultEditor 	= true;
	};

	fonts.packages = with pkgs; [
		nerd-fonts.jetbrains-mono
		noto-fonts
		noto-fonts-cjk-sans
		noto-fonts-cjk-serif
		noto-fonts-color-emoji
		ipafont
		kochi-substitute
	];
	fonts.fontconfig.enable = true;

	security.rtkit.enable = true;

	services.pipewire = {
		enable = true;
		alsa.enable = true;
		alsa.support32Bit = true;
		pulse.enable = true;
		wireplumber.enable = true;
	};

	hardware.bluetooth = {
		enable = true;
		powerOnBoot = true;
	};
	services.blueman.enable = true;
	
	environment.sessionVariables = {
		OLLAMA_HOST = "http://127.0.0.1:11434";
		OLLAMA_API_BASE = "http://127.0.0.1:11434";
	};
	programs.zsh = {
		enable = true;
		enableCompletion = true;
		autosuggestions.enable = true;
		syntaxHighlighting.enable = true;
		ohMyZsh.enable = true;
		shellAliases = {
			ll  = "ls -l";
			ff  = "fastfetch";
			vs  = "sudo vim";
		};
		promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
	};

	system.stateVersion = "25.11";

}
