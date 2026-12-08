local M = {}

---Return a normalized absolute path or nil for an empty value.
---@param path string|nil
---@return string|nil
local function normalize(path)
  if not path or path == "" then
    return nil
  end
  local normalized = vim.fs.normalize(vim.fn.fnamemodify(path, ":p"))
  return normalized == "/" and normalized or normalized:gsub("/$", "")
end

---Return the directory used as the starting point for upward searches.
---@param path string|nil
---@return string
local function start_directory(path)
  local candidate = normalize(path) or normalize(vim.api.nvim_buf_get_name(0)) or normalize(vim.uv.cwd())
  local stat = candidate and vim.uv.fs_stat(candidate)
  if stat and stat.type == "directory" then
    return candidate
  end
  return vim.fs.dirname(candidate)
end

---Report whether path is root itself or is contained by root.
---@param root string|nil
---@param path string|nil
---@return boolean
local function contains(root, path)
  root = normalize(root)
  path = normalize(path)
  if not root or not path then
    return false
  end
  if root == "/" then
    return true
  end
  return path == root or path:sub(1, #root + 1) == root .. "/"
end

---Report whether generic filesystem safe mode was requested by the launcher.
---@return boolean
function M.safe_mode()
  local value = (vim.env.VIEWFORGE_SAFE_MODE or ""):lower()
  return value == "1" or value == "true" or value == "yes" or value == "on"
end

---Validate a .git directory or gitdir pointer without running Git.
---@param root string
---@return boolean
local function valid_git_marker(root)
  local marker = root .. "/.git"
  local stat = vim.uv.fs_stat(marker)
  if not stat then
    return false
  end
  if stat.type == "directory" then
    return true
  end
  if stat.type ~= "file" then
    return false
  end

  local file = io.open(marker, "r")
  if not file then
    return false
  end
  local first_line = file:read("*l")
  file:close()
  local git_dir = first_line and first_line:match("^gitdir:%s*(.+)%s*$")
  if not git_dir then
    return false
  end
  git_dir = vim.trim(git_dir)
  if not vim.startswith(git_dir, "/") then
    git_dir = vim.fs.normalize(root .. "/" .. git_dir)
  end
  local git_stat = vim.uv.fs_stat(git_dir)
  return git_stat ~= nil and git_stat.type == "directory"
end

---Locate the nearest structurally valid Git root without invoking Git.
---@param path string|nil
---@return string|nil
function M.git_root(path)
  local directory = start_directory(path)
  while directory do
    if valid_git_marker(directory) then
      return normalize(directory)
    end
    local parent = vim.fs.dirname(directory)
    if not parent or parent == directory then
      break
    end
    directory = parent
  end
  return nil
end

---Resolve a portable project root without relying on a particular SCM.
---VIEWFORGE_PROJECT_ROOT takes priority when it contains the current path.
---@param path string|nil
---@return string
function M.root(path)
  local directory = start_directory(path)
  local configured_root = normalize(vim.env.VIEWFORGE_PROJECT_ROOT)
  local configured_stat = configured_root and vim.uv.fs_stat(configured_root)
  if configured_stat and configured_stat.type == "directory" and contains(configured_root, directory) then
    return configured_root
  end

  local compilation_marker = vim.fs.find(
    { "compile_commands.json", "compile_flags.txt" },
    { path = directory, upward = true, type = "file" }
  )[1]
  if compilation_marker then
    return normalize(vim.fs.dirname(compilation_marker))
  end

  return M.git_root(path) or directory
end

---Return a concise description of the current project context.
---@param path string|nil
---@return string
function M.describe(path)
  local git_root = M.git_root(path)
  local lines = { "Project root: " .. M.root(path) }
  table.insert(lines, "Filesystem safe mode: " .. (M.safe_mode() and "enabled" or "disabled"))
  table.insert(lines, git_root and ("Git root: " .. git_root) or "Git root: not detected")
  return table.concat(lines, "\n")
end

return M

