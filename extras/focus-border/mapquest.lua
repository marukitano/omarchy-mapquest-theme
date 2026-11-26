-- Set the MapQuest window border width.
do
  local theme_file = io.open(os.getenv("HOME") .. "/.local/state/omarchy/current/theme.name", "r")
  if theme_file then
    local theme = theme_file:read("*l")
    theme_file:close()
    if theme == "mapquest" then
      hl.config({ general = { border_size = 3 } })
    end
  end
end
