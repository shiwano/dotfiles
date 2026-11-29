local M = {}

local function split_env(name)
  return vim.split(vim.env[name] or "", ",", { trimempty = true })
end

local function normalize(path)
  return vim.fs.normalize(vim.fn.resolve(vim.fn.fnamemodify(vim.fn.expand(path), ":p")))
end

local function is_disabled_path(path)
  if path == "" then
    return false
  end
  local file = normalize(path)
  for _, dir in ipairs(split_env("NVIM_DISABLE_FORMAT_DIRS")) do
    local d = normalize(vim.trim(dir)):gsub("/$", "")
    if file == d or file:sub(1, #d + 1) == d .. "/" then
      return true
    end
  end
  return false
end

function M.is_disabled(bufnr)
  bufnr = bufnr or 0
  if vim.tbl_contains(split_env("NVIM_DISABLE_FORMAT_FT"), vim.bo[bufnr].filetype) then
    return true
  end
  return is_disabled_path(vim.api.nvim_buf_get_name(bufnr))
end

return M
