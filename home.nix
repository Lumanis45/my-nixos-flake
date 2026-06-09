{ config, pkgs, inputs, ...}:

{
	imports = [
		./modules/desktop/apps/alacritty/alacritty.nix
		./modules/desktop/hyprland/hyprland.nix
		./modules/desktop/hyprland/hypreco.nix
	];

	home.username 		= "danil";
	home.homeDirectory 	= "/home/danil";
	home.stateVersion	= "25.11";

	home.packages = ( with pkgs; [
		telegram-desktop
		discord
		qbittorrent
		steam
		steam-run
		steamcmd
		audacity
		haruna

		fastfetch
		ffmpeg-full
		flatpak
		usbutils
		lan-mouse
		lm_sensors
		easyeffects
		tmux
		tree
		curl
		cava
		mpv
		yt-dlp
		zathura
		android-tools
		opencode
		aider-chat
		zed-editor

		python312
		python312Packages.pip

		wl-clipboard
		easyeffects
	]) ++ [
		(pkgs.btop.override { rocmSupport = true; })
		inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
	];

	home.sessionVariables = {
		HSA_OVERRIDE_GFX_VERSION = "10.3.0";
    		HIP_VISIBLE_DEVICES = "0";
    		CUDA_VISIBLE_DEVICES = "";
    		OLLAMA_LLM_LIBRARY = "rocm";
	};

	services.ollama = {
  		enable = true;
  		package = pkgs.ollama-rocm;
  		acceleration = "rocm";

  		environmentVariables = {
			HSA_OVERRIDE_GFX_VERSION = "10.3.0";
			OLLAMA_MODELS = "/home/danil/.ollama/models";
		};
  	};	

	programs.yazi = {
		enable = true;
		enableZshIntegration = true;
		settings.opener.edit = [
			{
          			run = "vim \"$@\"";
          			block = true;
        		}
		];
	};

	programs.git = {
		settings.user = { 
			name = "Lumanis45";
                	email = "zabiakadanilo45@gmail.com";
		};
	};

	fonts.fontconfig.enable = true;

	programs.home-manager.enable = true;
}
