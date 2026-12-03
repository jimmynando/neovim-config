return {
  "nvim-telescope/telescope.nvim",
  lazy = false,
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  opts = {
    defaults = {
      preview = {
        -- Called for files that aren't text: draw images with catimg,
        -- show a message for any other binary file.
        mime_hook = function(filepath, bufnr, opts)
          -- No gif: catimg animates it forever, so the preview would never finish.
          local images = { png = true, jpg = true, jpeg = true, bmp = true }
          local ext = (filepath:match("%.(%w+)$") or ""):lower()

          if not images[ext] then
            require("telescope.previewers.utils").set_preview_message(bufnr, opts.winid, "Binary cannot be previewed")
            return
          end

          local term = vim.api.nvim_open_term(bufnr, {})
          local win_w = vim.api.nvim_win_get_width(opts.winid)
          local win_h = vim.api.nvim_win_get_height(opts.winid)

          -- catimg sizes count half-cells: "-w 2N" gives N columns, "-H 2N" gives N rows.
          -- Fill the pane's width, or its height if the image would be too tall,
          -- then pad with spaces and empty lines so the image sits in the middle.
          local function draw(size_flag, size)
            vim.system({ "catimg", size_flag, tostring(size * 2), filepath }, { text = true }, function(result)
              vim.schedule(function()
                local lines = {}
                for _, line in ipairs(vim.split(result.stdout or "", "\n")) do
                  -- Keep only color codes; catimg's cursor codes break the padding.
                  line = line:gsub("\27%[[%d;?]*[^%d;?m]", "")
                  local visible = line:gsub("\27%[[%d;]*m", "")
                  if visible ~= "" then
                    table.insert(lines, { raw = line, width = vim.fn.strdisplaywidth(visible) })
                  end
                end

                if size_flag == "-w" and #lines > win_h then
                  return draw("-H", win_h)
                end

                local img_w = lines[1] and lines[1].width or 0
                local left = string.rep(" ", math.max(0, math.floor((win_w - img_w) / 2)))
                local out = {}
                for _, line in ipairs(lines) do
                  table.insert(out, left .. line.raw .. "\27[m")
                end
                local top = string.rep("\r\n", math.max(0, math.floor((win_h - #lines) / 2)))
                -- pcall: the preview may already be closed when catimg finishes
                pcall(vim.api.nvim_chan_send, term, top .. table.concat(out, "\r\n"))
              end)
            end)
          end

          draw("-w", win_w)
        end,
      },
    },
  },
}