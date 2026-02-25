{ pkgs, ... }:

{
        hardware.bluetooth = {
                enable = true;
                settings = {
                        Policy.AutoEnable = true;
                        General = {
                                Experimental = true;
                        };
                };          
        };  

        systemd.services.rfkill-bluetooth = {
                description = "disable bluetooth at boot";

                after = [ "multi-user.target" "graphical.target" ];

                serviceConfig.ExecStart = "/home/ether/.local/bin/bluetooth-toggle";
                serviceConfig.Type = "oneshot";

                wantedBy = [ "multi-user.target" "graphical.target" ];
        };
}
