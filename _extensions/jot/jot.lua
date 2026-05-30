local function read_note(file, name)
  local handle = io.open(file, "r")
  if handle == nil then
    return nil
  end

  local in_note = false
  for line in handle:lines() do
    local key = line:match("^([^%s:#][^:]*):")
    if key ~= nil then
      in_note = key == name
    elseif in_note then
      local content = line:match("^%s+content:%s*(.-)%s*$")
      if content ~= nil then
        handle:close()
        return content:gsub([[^"(.*)"$]], "%1"):gsub([[^'(.*)'$]], "%1")
      end
    end
  end

  handle:close()
  return nil
end

return {
  ["jot"] = function(args, kwargs, meta, raw_args, context)
    local name = pandoc.utils.stringify(quarto.shortcode.read_arg(args, 1))
    local file = quarto.metadata.get("jot")

    if name == "" then
      return quarto.shortcode.error_output("jot", "The jot shortcode requires a note name, for example `{{< jot estimate >}}`.", context)
    elseif file == nil then
      return quarto.shortcode.error_output("jot", "Missing required document metadata `jot`.", context)
    end

    file = pandoc.utils.stringify(file)
    if pandoc.path.is_relative(file) then
      file = pandoc.path.join({ pandoc.path.directory(quarto.doc.input_file), file })
    end

    local content = read_note(file, name)
    if content == nil then
      return quarto.shortcode.error_output("jot", "No jot note named `" .. name .. "` with a `content` field was found.", context)
    end

    return quarto.utils.string_to_inlines(content)
  end
}
