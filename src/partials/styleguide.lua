return maivi.component(function(_, _)
  return h.raw(fs.read("@data/styleguide.md"))
end)
