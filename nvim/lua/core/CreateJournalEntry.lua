local function create_journal_entry()
    -- Get the current date and time
    local date = os.date("*t")
    local year = string.format("%02d", date.year % 100)  -- Get last two digits of the year
    local month = string.format("%02d", date.month)
    local day = string.format("%02d", date.day)
    local time = os.date("%H:%M")  -- Get current time in HH:MM format

    -- Define the base directory
    local base_dir = "journal\\journal"
    
    -- Determine the operating system
    local is_windows = package.config:sub(1,1) == '\\'

    -- Define the directory and file path based on the OS
    local dir_path, file_path
    if is_windows then
        dir_path = string.format("C:\\%s\\%s\\%s", base_dir, year, month)
        file_path = string.format("%s\\%s.md", dir_path, day)
    else
        dir_path = string.format("/%s/%s/%s", base_dir, year, month)
        file_path = string.format("%s/%s.md", dir_path, day)
    end

    -- Create directories if they don't exist
    local mkdir_command = is_windows and string.format("mkdir %s", dir_path) or string.format("mkdir -p %s", dir_path)
    os.execute(mkdir_command)

    -- Check if the file already exists
    local file = io.open(file_path, "r")
    if file then
        file:close()
        -- If the file exists, just open it
        vim.cmd(string.format("edit %s", file_path))
        print("Opened existing journal entry: " .. file_path)
        return
    end

    -- Define the template content with date and time
    local template_content = string.format([[
---
date: %04d-%02d-%02d
time: %s
---

#  
]], date.year, date.month, date.day, time)

    -- Create the markdown file with the template content
    file = io.open(file_path, "w")
    if file then
        file:write(template_content)
        file:close()
        print("Journal entry created: " .. file_path)
        -- Open the newly created file
        vim.cmd(string.format("edit %s", file_path))
    else
        print("Failed to create journal entry.")
    end
end

return create_journal_entry

