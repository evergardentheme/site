local palette = require("@self/partials/palette")
local ports = require("@self/partials/ports")
local styleguide = require("@self/partials/styleguide")

local function _drawertoggle(name, checked)
  local id = name .. "-toggle"
  local label = name

  return h.span({
    h.label({
      noselect = true,
      ["for"] = id,
      label,
    }),
    h.input({
      type = "radio",
      name = "drawertoggle",
      id = id,
      checked = checked,
    }),
  })
end

return maivi.component(function(_, _)
  return h({
    h.main({
      h.div({
        class = "description",
        h.h1("evergarden"),
        h.p({
          [[
          evergarden is a colorscheme inspired by lush forests, enchanted groves, and the
          calm of nature. It was also inspired by the lively art of ]],
          h.em([[Studio Ghibli]]),
          [[, ]],
          h.em([[Gravity Falls]]),
          [[ and ]],
          h.em([[The Legend of Zelda: The Minish Cap]]),
          [[. It's designed to be easy on the eyes, elegant, and just plain nice to look
          at - whether you're coding, writing, or just staring at your terminal for fun
          (we won't judge). ]],
        }),
        h.p([[
by the way, you can try out the colors in your terminal by running: ]]),
        h.pre({
          h.code({
            h.span({ h.raw([[&#36; ]]) }),
            h.span({ style = "color: var(--skye);", [[curl ]] }),
            h.span({ style = "color: var(--subtext1);", [[-L ]] }),
            h.span({ style = "color: var(--text);", [[evergarden.moe]] }),
          }),
        }),
      }),
      palette,
      h.footer({
        h.div({
          [[this site is built with ]],
          h.a({
            href = "https://codeberg.org/comfysage/maivi",
            target = "_blank",
            "maivi",
          }),
          [[ <3]],
        }),
        h.div({
          [[& powered by ]],
          h.a({
            href = "https://ebil.club",
            target = "_blank",
            "ebil.club",
          }),
          [[ >:3]],
        }),
      }),
    }),
    h.div({
      id = "drawer",
      h.div({
        id = "drawer-bar",
        h.fieldset({
          id = "drawer-toggles",
          _drawertoggle("ports", true),
          _drawertoggle("styleguide"),
        }),
        h.span({
          id = "ports-callout",
          [[ <- look at our cute ports ! ]],
        }),
        h.div({
          class = "links",
          h.a({ href = "https://codeberg.org/evergarden", "codeberg" }),
          h.a({ href = "https://github.com/everviolet", "github" }),
          h.a({
            href = "https://codeberg.org/evergarden/.profile",
            "resources",
          }),
          h.a({ href = "https://robinwobin.dev/redirect/discord", "discord" }),
          h.a({
            href = "https://bsky.app/profile/did:plc:yyfc3u72l35gztckwgnw2g6c",
            "bluesky",
          }),
        }),
      }),
      h.div({
        id = "drawer-content",
        open = false,
        h.section({
          id = "drawer-tab-ports",
          ports,
        }),
        h.section({
          id = "drawer-tab-styleguide",
          styleguide,
        }),
      }),
    }),
    h.div({ class = "dim-overlay" }),
  })
end)
