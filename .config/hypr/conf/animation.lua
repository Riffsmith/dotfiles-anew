--  █████╗ ███╗   ██╗██╗███╗   ███╗ █████╗ ████████╗██╗ ██████╗ ███╗   ██╗
-- ██╔══██╗████╗  ██║██║████╗ ████║██╔══██╗╚══██╔══╝██║██╔═══██╗████╗  ██║
-- ███████║██╔██╗ ██║██║██╔████╔██║███████║   ██║   ██║██║   ██║██╔██╗ ██║
-- ██╔══██║██║╚██╗██║██║██║╚██╔╝██║██╔══██║   ██║   ██║██║   ██║██║╚██╗██║
-- ██║  ██║██║ ╚████║██║██║ ╚═╝ ██║██║  ██║   ██║   ██║╚██████╔╝██║ ╚████║
-- ╚═╝  ╚═╝╚═╝  ╚═══╝╚═╝╚═╝     ╚═╝╚═╝  ╚═╝   ╚═╝   ╚═╝ ╚═════╝ ╚═╝  ╚═══╝
------------------------------------------------------------------------



hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("ease",     { type = "bezier", points = { {0.25, 0.1}, {0.25, 1.0} } })
hl.curve("overshot", { type = "bezier", points = { {0.13, 0.99}, {0.29, 1.05} } })

hl.animation({ leaf = "windows",     enabled = true, speed = 5, bezier = "overshot", style = "gnomed" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 5, bezier = "overshot", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 5, bezier = "ease",     style = "slide bottom" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, bezier = "overshot", style = "slide" })

hl.animation({ leaf = "fadeIn",  enabled = true, speed = 3, bezier = "ease" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3, bezier = "ease" })
hl.animation({ leaf = "fade",    enabled = true, speed = 3, bezier = "ease" })

hl.animation({ leaf = "layers",        enabled = true, speed = 5, bezier = "ease", style = "fade" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 5, bezier = "ease", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 5, bezier = "ease", style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 5, bezier = "ease" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 5, bezier = "ease" })

hl.animation({ leaf = "border",     enabled = true, speed = 2, bezier = "ease" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "overshot", style = "slide" })
