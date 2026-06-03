{ config, pkgs, ... }:

{
	wayland.windowManager.hyprland = {
		enable = true;
		
		extraConfig = ''
			monitor=HDMI-A-1,1920x1080@100.00,0x0,1
			
			exec-once = hyprpaper
			exec = pkill waybar;waybar
			exec-once = hyprctl setcursor everforest-cursors 24
			
			$mainMod=SUPER

			$terminal=alacritty
			$browser=zen
			$launcher=wofi --show drun
			$telegram=Telegram
			$screenLock=hyprlock
			$screenShot=hyprshot -m region

			bind=$mainMod, A, exec, $terminal
			bind=$mainMod, B, exec, $browser
			bind=$mainMod, D, exec, $launcher
			bind=$mainMod, T, exec, $telegram
			bind=$mainMod, L, exec, $screenLock 
			bind=$mainMod SHIFT, S, exec, $screenShot
			
			bind=$mainMod, X, killactive,
			bind=$mainMod, M, exit,

			bind=$mainMod, left, movefocus, l
			bind=$mainMod, right, movefocus, r
			bind=$mainMod, up, movefocus, u
			bind=$mainMod, down, movefocus, d

			bind=$mainMod SHIFT, left, movewindow, l
			bind=$mainMod SHIFT, right, movewindow, r
			bind=$mainMod SHIFT, up, movewindow, u	
			bind=$mainMod SHIFT, down, movewindow, d		

			bind=$mainMod, 1, workspace, 1
			bind=$mainMod, 2, workspace, 2
			bind=$mainMod, 3, workspace, 3
			bind=$mainMod, 4, workspace, 4
			bind=$mainMod, 5, workspace, 5
			bind=$mainMod, 6, workspace, 6
			bind=$mainMod, 7, workspace, 7
			bind=$mainMod, 8, workspace, 8
		
			bind=$mainMod SHIFT, 1, movetoworkspace, 1
			bind=$mainMod SHIFT, 2, movetoworkspace, 2
			bind=$mainMod SHIFT, 3, movetoworkspace, 3
			bind=$mainMod SHIFT, 4, movetoworkspace, 4
			bind=$mainMod SHIFT, 5, movetoworkspace, 5
			bind=$mainMod SHIFT, 6, movetoworkspace, 6
			bind=$mainMod SHIFT, 7, movetoworkspace, 7
			bind=$mainMod SHIFT, 8, movetoworkspace, 8
		
			bindm=$mainMod, mouse:272, movewindow
			bindm=$mainMod, mouse:273, resizewindow

			input {
    				kb_layout=us,ru,ua
    				kb_variant=
    				kb_model=
    				kb_options=grp:win_space_toggle
    				kb_rules=

    				follow_mouse=1
    				sensitivity=0
			}
			cursor {
				no_hardware_cursors=false
			}
			general {
				gaps_in=5
				gaps_out=15
				border_size=0
			}
			
		'';
	};

}
