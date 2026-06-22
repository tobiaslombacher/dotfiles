local cmp = require('cmp')
local plenary = require('plenary')

local journal_source = {}

journal_source.new = function()
  local self = setmetatable({}, { __index = journal_source })

  self.items = {}

  -- Function to read files and populate completion items
  local function read_journal_files()
    local base_dir = "C:/journal/25"
    local files = plenary.scandir.scan_dir(base_dir, { hidden = true, add_dirs = false })
    for _, file in ipairs(files) do
      local f = io.open(file, "r")
      if f then
        for line in f:lines() do
          table.insert(self.items, { label = line })
        end
        f:close()
      end
    end
  end

  -- Initialize items
  read_journal_files()

  return self
end

journal_source.complete = function(self, request, callback)
  callback(self.items)
end

return journal_source
