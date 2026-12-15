{ pkgs, ... }:
{
  home.packages = [
    pkgs.hyprpicker
    pkgs.waypaper
    pkgs.hyprpaper
  ];
  services.hyprpaper.enable = true;
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    package = null;
    portalPackage = null;
    systemd.variables = [ "--all" ];

    settings = {
      mod = {
        _var = "SUPER";
      };
      #env = [
      #  "GDK_BACKEND,wayland,x11,*"
      #  "QT_STYLE_OVERRIDE,kvantum"
      #  "SDL_VIDEODRIVER,wayland"
      #  "MOZ_ENABLE_WAYLAND,1"
      #  "ELECTRON_OZONE_PLATFORM_HINT,wayland"
      #  "OZONE_PLATFORM,wayland"
      #  "GSK_RENDERER,vulkan"
      #  "XDG_SESSION_TYPE,wayland"

      #  "XDG_CURRENT_DESKTOP,Hyprland"
      #  "XDG_SESSION_DESKTOP,Hyprland"
      #];

      config = {
        general = {
          border_size = 2;
          float_gaps = 4;
          gaps_in = 1;
          gaps_out = 4;
        };

        decoration = {
          dim_inactive = true;
          dim_special = 0.3;
          dim_strength = 0.2;

          rounding = 7;

          blur = {
            enabled = false;
          };

          shadow = {
            enabled = true;
          };
        };

        input = {
          follow_mouse = 2;
          kb_layout = "br";
          repeat_delay = 450;
          repeat_rate = 30;
          sensitivity = 0;
          touchpad = {
            disable_while_typing = false;
            natural_scroll = true;
          };
        };

        cursor = {
          enable_hyprcursor = false;
          inactive_timeout = 10;
          no_warps = true;
        };

        misc = {
          disable_hyprland_logo = true;
          disable_splash_rendering = true;
          focus_on_activate = true;
        };

        dwindle = {
          preserve_split = true;
          force_split = 2;
        };

        xwayland.force_zero_scaling = true;
      };
    };

    extraLuaFiles = {
      animations = {
        autoLoad = true;
        content = builtins.readFile ./hypr/animations.lua;
      };
      keybinds = {
        autoLoad = true;
        content = builtins.readFile ./hypr/keybinds.lua;
      };
      startup = {
        autoLoad = true;
        content = builtins.readFile ./hypr/startup.lua;
      };
      rules = {
        autoLoad = true;
        content = builtins.readFile ./hypr/rules.lua;
      };
    };
  };

  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
      };

      animations = {
        enabled = true;
        fade_in = {
          duration = 300;
          bezier = "easeOutQuint";
        };
        fade_out = {
          duration = 150;
          bezier = "easeOutQuint";
        };
      };

      background = [
        {
          path = "screenshot";
          blur_passes = 3;
          blur_size = 8;
        }
      ];

      image = [
        {
          path = "~/Pictures/icons/kneesocks.png";
          size = "200";
          rounding = -1;
          border_size = 2;
          border_color = "rgb(5,255,161)";
          halign = "right";
          valign = "top";
          position = "-40,-40";
        }
      ];

      label = [
        {
          text = "cmd[update:1000] echo \"<span>$(date +\"%I:%M\")</span>\"";
          color = "rgba(216, 222, 233, 0.9)";
          font_size = 120;
          position = "0, 230";
          halign = "center";
          valign = "center";
        }
      ];

      input-field = [
        {
          size = "200, 50";
          position = "0, -80";
          monitor = "";
          dots_center = true;
          fade_on_empty = false;
          font_color = "rgb(202, 211, 245)";
          inner_color = "rgb(91, 96, 120)";
          outer_color = "rgb(24, 25, 38)";
          outline_thickness = 5;
          #shadow_passes = 2;
        }
      ];

    };
  };

  services.hypridle = {
    enable = true;
    settings = {
      general = {
        after_sleep_cmd = "hyprctl dispatch dpms on";
        ignore_dbus_inhibit = false;
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "pidof hyprlock || hyprlock";
      };

      listener = [
        {
          timeout = 900;
          on-timeout = "pidof hyprlock || hyprlock";
        }
        {
          timeout = 1200;
          on-timeout = "hyprctl dispatch dpms off";
          on-resume = "hyprctl dispatch dpms on";
        }
      ];
    };
  };
}
