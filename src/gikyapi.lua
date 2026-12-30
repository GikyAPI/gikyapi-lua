local M = {
  VERSION = "1.0.0",
  DEFAULT_BASE_URL = "https://gikyapi.com",
}

function M.new(opts)
  opts = opts or {}
  return {
    api_key = opts.api_key or os.getenv("GIKY_API_KEY") or "",
    base_url = (opts.base_url or M.DEFAULT_BASE_URL):gsub("/+$", ""),
    catalog_url = function(self) return self.base_url .. "/api/catalog" end,
    tasks_url = function(self) return self.base_url .. "/v1/tasks" end,
    task_url = function(self, id) return self.base_url .. "/v1/tasks/" .. tostring(id) end,
    balance_url = function(self) return self.base_url .. "/v1/balance" end,
  }
end

return M
