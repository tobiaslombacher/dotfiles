-- File: core/CreateFileIndex.lua

local function create_file_index()
 -- --- [ START: ROBUST OVERWRITE LOGIC ] ---
    -- Get the filename of the current buffer using the robust expand() function.
    -- "%:t" means "Current file name, tail part (filename only)".
    local current_file_name = vim.fn.expand("%:t")
    -- Convert both names to lowercase for a case-insensitive comparison
    if current_file_name:lower() ~= "index.md" then
        vim.notify("Index generation stopped: Current file is '" .. current_file_name .. "'. Please ensure you are in the 'index.md' file.", vim.log.levels.ERROR)
        return
    end
    -- 2. Clear the entire buffer content (from line 1 to the end)
    vim.cmd [[%d]]
    -- --- [ END: OVERWRITE LOGIC ] ---

    -- 1. Define the ABSOLUTE path to ripgrep (using forward slashes)
    local RG_PATH = "C:/ProgramData/chocolatey/bin/rg.exe"
    local root_dir = vim.fn.getcwd()   
    -- 2. Define the arguments as a Lua list (table)
    local rg_args = {
        "--files",
        "--hidden",
        
        -- Exclusions (Use ! to negate/exclude files)
        "--glob", "!.git",
        "--glob", "!.svn",
        
        -- EXCLUDE ALL VIM BACKUP/SWAP FILES (FILES ENDING IN ~)
        "--glob", "!*~",
        
        -- EXCLUDE THE INDEX FILE BACKUP
        "--glob", "!index.md~",

        -- EXCLUDE the large journal backup file
        "--glob", "!journal_backup.md",
        
        -- NOTE: We will exclude 'index.md' itself in the Lua code, 
        -- but excluding it here is cleaner too:
        "--glob", "!index.md",
        
        ".", -- Search from the current directory (which is C:\journal\journal)
    }
    -- 3. Construct the final command list: [executable, arg1, arg2, ...]
    local cmd_list = {RG_PATH}
    vim.list_extend(cmd_list, rg_args)

    -- Execute the command using vim.fn.system()
    -- NOTE: We use vim.fn.system() which returns a single string, 
    -- then we split it into lines later.
    local output_str = vim.fn.system(cmd_list)
    
    -- Check for errors during command execution
    if vim.v.shell_error ~= 0 then
        -- This should now catch real execution errors
        vim.notify("Index failed. Error code: " .. vim.v.shell_error .. ". Output: " .. output_str, vim.log.levels.ERROR)
        return
    end

    -- Convert the output string into a list of lines for processing
    local output = vim.split(output_str, '\n', {})
    
    -- 4. Format the output as a Markdown list
    local markdown_list = {}
    for _, line in ipairs(output) do
        -- Skip empty lines
        if line:len() > 0 then
            local path_relative = vim.fn.fnamemodify(line, ":.")
            -- FIX: Convert backslashes to forward slashes for correct link syntax
            local link_path = path_relative:gsub('\\', '/')
            local file_name = vim.fn.fnamemodify(path_relative, ":t")
            
            -- No need for 'if file_name ~= "index.md"' check here anymore!
            table.insert(markdown_list, string.format("* [%s](%s)", file_name, path_relative))
        end
    end

    -- 5. Insert the generated list into the current buffer
    vim.api.nvim_put(markdown_list, "l", false, true)
    vim.notify("File index created successfully.", vim.log.levels.INFO)
end

-- Expose the function and create the command
vim.api.nvim_set_var("g:CreateFileIndex", create_file_index)
vim.api.nvim_create_user_command('IndexFiles', 'lua vim.api.nvim_get_var("g:CreateFileIndex")()', {
    desc = 'Generate recursive file index in current buffer',
})

-- (Optional Keymap if you put it here instead of keymaps.lua)
vim.keymap.set('n', '<leader>fi', ':IndexFiles<CR>', { desc = 'Generate File Index' })
