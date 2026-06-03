{ config, pkgs, ...}:

{
	programs.alacritty = {
		enable = true;
		
		settings = {
			window = {
				padding = { x = 10; y = 10; };
				opacity = 0.9;
			};
			font = {
				normal 	= { family = "JetBrainsMono Nerd Font"; style = "Regular"; };
				bold 	= { family = "JetBrainsMono Nerd Font"; style = "Bold";	};
				italic	= { family = "JetBrainsMono Nerd Font"; style = "Italic"; };
				size	= 10.0;
			};
			general.import = [
				"./everforest_dark_hard.toml"			
			];
			terminal.shell = {
				program = "${pkgs.zsh}/bin/zsh";
				args = [ "--login" ];
			};
		};
	};

}
