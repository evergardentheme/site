local md4c

do
  local ok
  ok, md4c = pcall(require, "md4c")
  if not ok then
    error(("could not initialise markdown plugin:\n\t%s"):format(md4c))
    return
  end
end

local function skip_frontmatter(str)
  if string.sub(str, 0, 3) ~= "+++" then
    return str
  end

  local pat = "\n+++"
  local i = string.find(str, pat)
  return string.sub(str, i and i + #pat or 0)
end

maivi.hook("read", { pattern = "%.md$" }, function(ctx)
  local content = skip_frontmatter(ctx.content)
  local ret = md4c.tohtml(content)
  ctx:use(ret)
end)
