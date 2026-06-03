{ config, pkgs, ... }:

{
	home.packages = with pkgs; [
		hyprpwcenter
		hyprcursor
		hyprpaper
                hyprshot
		everforest-cursors
	];

	services.hyprpaper = {
		enable = true;
		settings = {
			ipc 	  = "on";
			splash    = false;
			preload   = [ "/home/danil/nixos/modules/wallpapers/jp_street.png" ];
			wallpaper = [ ",/home/danil/nixos/modules/wallpapers/jp_street.png"];
		};
	};

	programs.wofi = {
		enable = true;
		style  = ''
			* {
				font-family: monospace;
				border-radius: 0px;
			}
			#window {
				background: #1E2326;
				color: #D3C6AA;
			}
			#input {
				background: #D3C6AA;
				color: #1E2326;
			}
			#entry:selected {
				background: #E69875;
				color: #D3C6AA;
			}
		'';		
	};

	programs.waybar = {
		enable = true;
		settings = {
			mainBar = {
				layer = "top";
				position = "top";
				height = 34;
				spacing = 4;
				output = [ "HDMI-A-1" ];
				modules-left = [ "hyprland/workspaces" ];
				modules-center = [ "clock" ];
				modules-right = [ "cpu" "memory" "bluetooth" "pulseaudio" "hyprland/language" "network" "tray" ];

				"hyprland/workspaces" = {
					format = "{name}";
					on-click = "activate";
					disable-scroll = false;
				};
				"tray" = {
					icon-size = 15;
					spacing = 10;
				};
				"clock" = {
					tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
					format = "{:%H:%M:%S}";
					format-alt = "{:%A, %B %d, %Y (%R)}";
					interval = 1;
				};
				"cpu" = {
					format = "  {usage}%";
					interval = 5;
				};
				"memory" = {
					format = "  {percentage}%";
					interval = 5;
				};
				"bluetooth" = {
					format = " {status}";
					format-connected = " {device_alias}";
					tooltip-format = "{controller_alias}\t{controller_address}\n\n{num_connections} connected";
					tooltip-format-connected = "{controller_alias}\t{controller_address}\n\n{num_connections} connected\n\n{device_enumerate}";
					tooltip-format-enumerate-connected =  "{device_alias}\t{device_address}";
					tooltip-format-enumerate-connected-battery =  "{device_alias}\t{device_address}\t{device_battery_percentage}%";
				};
				"network" = {
					interface = "enp8s0";
					format = "󰈀  {ipaddr}";
				};
				"pulseaudio" = {
					format = "{icon}  {volume}%";
					format-muted = " ";
					format-icons = {
						default = [" " " " " "];
					};
					on-click = "hyprpwcenter";
				};
			};
		};
		style = ''
			* {
				font-family: JetBrainsMono Nerd; 
    				border: none;
    				border-radius: 0px;
    				font-size: 14px;
    				min-height: 0;
				margin: 0;
				padding: 0;
			}
			
			@define-color bg #272E33;
			@define-color fg #D3C6AA;
			@define-color hover_bg #2E383C ;

			@define-color green #A7C080;
			@define-color red #E67E80;
			@define-color blue #7FBBB3;
			@define-color purple #D699B6;
			@define-color orange #E69875;
			@define-color yellow #DBBC7F;
			@define-color aqua #83C092;


			window#waybar {
  				background: @bg;
			}

			#workspaces button label{
  				padding: 0 20px;
				color: @orange
			}

			#workspaces button.active label {
  				color: @bg;
			}

			#workspaces button:hover {
  				background: @fg;
			}

			#workspaces button.active {
  				background: @orange;
			}

			#clock, #pulseaudio, #tray, #language, #network, #cpu, #memory, bluetooth {
  				padding: 0 10px;
			}	

			#cpu {
				color: @red;
				border-bottom: 4px solid @red;
			}

			#memory {
				color: @yellow;
				border-bottom: 4px solid @yellow;
			}

			#bluetooth {
				color: @aqua;
				border-bottom: 4px solid @aqua;
			}

			#language {
  				color: @yellow;
  				border-bottom: 4px solid @yellow;
			}

			#pulseaudio {
  				color: @aqua;
  				border-bottom: 4px solid @aqua;
			}

			#pulseaudio.muted {
  				padding: 0 20px;
  				color: @red;
  				border-bottom: 4px solid @red;
			}

			#clock {
  				color: @purple;
  				border-bottom: 4px solid @purple;
			}
			
			#network {
				color: @red;
				border-bottom: 4px solid @red;
			}

			#tray {
  				color: @orange;
  				border-bottom: 4px solid @orange;
			}
		'';
	};
	
	home.sessionVariables = {
    		HYPRCURSOR_THEME = "everforest-cursors";
    		HYPRCURSOR_SIZE = "24";
  	};
	programs.hyprlock.enable  = true;
}
