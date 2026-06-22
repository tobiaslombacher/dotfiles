local function get_changed_files()
  local handle = io.popen("git diff --name-only")
  local result = handle:read("*a")
  handle:close()
  return result:gsub("\n", ", ")
end

local function git_commit_and_push()
  local changed_files = get_changed_files()
  local commit_message = string.format('Autocommit @ %s - Changed files: %s', os.date(), changed_files)
  local cmd = string.format('cd c:\\journal\\journal && git add . && git commit -m "%s" && git push', commit_message)
  
  local handle = io.popen(cmd)
  local result = handle:read("*a")
  handle:close()
  
  if result:find("error") then
    print("Git commit and push failed.")
  else
    print("Git commit and push successful.")
  end
end

local function start_auto_commit_timer()
  vim.defer_fn(function()
    git_commit_and_push()
    start_auto_commit_timer()  -- Restart the timer
  end, 3600 * 1000)  -- 3600 seconds = 1 hour
end

return {
  start_auto_commit_timer = start_auto_commit_timer
}
