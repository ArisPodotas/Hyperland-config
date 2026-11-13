-- Invert positions for inverted monitors
hl.monitor({
        output = "eDP-1",
        mode = "preferred",
        position = "0x0",
        scale = 1
    }
)

hl.monitor({
        output = "HDMI-A-1",
        mode = "preferred",
        position = "1920x0",
        scale = 1
    }
)

hl.workspace_rule({workspace = "1", monitor = "eDP-1", default_name = "File Navigator"})
hl.workspace_rule({workspace = "2", monitor = "eDP-1", default_name = "Discord"})
hl.workspace_rule({workspace = "3", monitor = "eDP-1", default_name = "Video"})
hl.workspace_rule({workspace = "4", monitor = "eDP-1"})
hl.workspace_rule({workspace = "5", monitor = "eDP-1"})
hl.workspace_rule({workspace = "6", monitor = "HDMI-A-1"})
hl.workspace_rule({workspace = "7", monitor = "HDMI-A-1"})
hl.workspace_rule({workspace = "8", monitor = "HDMI-A-1", default_name = "Zotero"})
hl.workspace_rule({workspace = "9", monitor = "HDMI-A-1", default_name = "Browser"})
hl.workspace_rule({workspace = "10", monitor = "HDMI-A-1", default_name = "Editor"})
