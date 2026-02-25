{ pkgs, config, ... }:

{
	programs.niri.settings = {
		prefer-no-csd = true;
		spawn-at-startup = [];
		screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";

		input = {
			focus-follows-mouse.enable = true;

			tablet.enable = false;
			trackball.enable = false;
			touch.enable = false;
			warp-mouse-to-focus.enable = true;
	
	
			touchpad = {
				enable = true;
				accel-profile = "flat";
				dwt = true;
				dwtp = true;
				natural-scroll = true;
				tap = true;
			};
	
			trackpoint = {
				enable = true;
			#	accel-profile = "flat";
				natural-scroll = false;
	
			};
			
			keyboard = {
				numlock = false;
				repeat-delay = 500;
				repeat-rate = 10;
				track-layout = "global";
			};
	
			mouse = {
				enable = true;
				accel-profile = "flat";
				natural-scroll = false;
			};
		};

		gestures = {
			dnd-edge-view-scroll = {	
				delay-ms = 100;
				trigger-width = 30;
				max-speed = 1500;
			};
			dnd-edge-workspace-switch = {
				trigger-height = 50;
				delay-ms = 100;
				max-speed = 1500;
			};
			hot-corners.enable = true;
		};

		binds = with config.lib.niri.actions; {
			
			# Show bindings cheatsheet
			"Mod+Shift+Slash".action = show-hotkey-overlay;

			
			# General Bindings
			"Print".action = spawn-sh "niri msg action screenshot";
			"Mod+W".action = close-window;
			"Alt+Tab".action = toggle-overview;
			"Mod+Shift+M".action = quit;

			"Mod+Comma".action = consume-or-expel-window-left;
			"Mod+Period".action = consume-or-expel-window-right;

			# Program Bindings
			"Mod+T".action = spawn "foot";


			# Focus workspace
			"Mod+1".action = focus-workspace 1;
			"Mod+2".action = focus-workspace 2;
			"Mod+3".action = focus-workspace 3;
			"Mod+4".action = focus-workspace 4;
			"Mod+5".action = focus-workspace 5;
			"Mod+6".action = focus-workspace 6;
			"Mod+7".action = focus-workspace 7;
			"Mod+8".action = focus-workspace 8;
			"Mod+9".action = focus-workspace 9;
			# Focus workspace directional
			"Mod+Page_Up".action = move-workspace-up;
			"Mod+Page_Down".action = move-workspace-down;
			"Mod+Up".action = focus-window-up;
			"Mod+Down".action = focus-window-down;
			"Mod+Left".action = focus-column-left;
			"Mod+Right".action = focus-column-right;

			# Move window to workspace
			"Mod+Shift+1".action = move-column-to-index 1;
			"Mod+Shift+2".action = move-column-to-index 2;
			"Mod+Shift+3".action = move-column-to-index 3;
			"Mod+Shift+4".action = move-column-to-index 4;
			"Mod+Shift+5".action = move-column-to-index 5;
			"Mod+Shift+6".action = move-column-to-index 6;
			"Mod+Shift+7".action = move-column-to-index 7;
			"Mod+Shift+8".action = move-column-to-index 8;
			"Mod+Shift+9".action = move-column-to-index 9;
			# Move window to workspace directional
			"Mod+Shift+Page_Up".action = move-column-to-workspace-up;
			"Mod+Shift+Page_Down".action = move-column-to-workspace-down;
			"Mod+Shift+Up".action = move-window-up-or-to-workspace-up;
			"Mod+Shift+Down".action = move-window-down-or-to-workspace-down;
			"Mod+Shift+Right".action = move-column-right;
			"Mod+Shift+Left".action = move-column-left;

			"Mod+Alt+Right".action = move-column-to-monitor-right;
			"Mod+Alt+Left".action = move-column-to-monitor-left;

			# Control window width/height
			"Mod+R".action = switch-preset-column-width;
			"Mod+C".action = center-column;
			"Mod+F".action = maximize-column;
			"Mod+Shift+F".action = fullscreen-window;

			"Mod+Minus".action = set-column-width "-10%";
			"Mod+Equal".action = set-column-width "+10%";
			"Mod+Shift+Minus".action = set-window-height "-10%";
			"Mod+Shift+Equal".action = set-window-height "+10%";
			# Other window controls
			"Mod+Space".action = toggle-window-floating;
			"Mod+Shift+Space".action = switch-focus-between-floating-and-tiling;


			# FN Keys
			"XF86MonBrightnessUp".action = spawn-sh "brightnessctl set +5%";
			"XF86MonBrightnessDown".action = spawn-sh "brightnessctl set 5%-";
                        
                        "XF86AudioMute".action = spawn-sh "wpctl set-mute @DEFAULT_SINK@ toggle";
                        "XF86AudioLowerVolume".action = spawn-sh "wpctl set-volume @DEFAULT_SINK@ 2%-";
                        "XF86AudioRaiseVolume".action = spawn-sh "wpctl set-volume @DEFAULT_SINK@ 2%+";
                        "XF86AudioMicMute".action = spawn-sh "wpctl set-mute @DEFAULT_SOURCE@ toggle";

                        "XF86Bluetooth".action = spawn "~/.local/bin/bluetooth-toggle";
		};
	};
}
