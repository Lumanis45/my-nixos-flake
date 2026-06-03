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
		vscodium

		fastfetch
		ffmpeg-full
		flatpak
		usbutils
		lan-mouse
		lm_sensors
		easyeffects
		tmux
		yazi
		tree
		curl
		cava
		btop
		yt-dlp
		yazi
		zathura
		android-tools		

		wl-clipboard
		easyeffects
	]) ++ [
		inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
	];

	programs.mpv = {
		enable = true;
		scripts = [ pkgs.mpvScripts.mpv-playlistmanager ];
		config = {
			ytdl-format  = "bestaudio/best";
			force-window = "immediate";
			keep-open    = "yes"; 
		};
		bindings = {
			"P" 	 = "script-binding playlistmanager/showplaylist";
			"Ctrl+j" = "script-binding playlistmanager/moveurlup";
			"Ctrl+k" = "script-binding playlistmanager/moveurldown";
		};
	};

	fonts.fontconfig.enable = true;

	programs.home-manager.enable = true;
}
