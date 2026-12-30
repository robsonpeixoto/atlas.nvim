local notify = require("atlas.core.notify")

local M = {}

---@param subject { url?: string }|nil A comment or a review
---@return boolean copied
function M.copy(subject)
	local url = tostring(subject and subject.url or "")
	if url == "" then
		return false
	end
	vim.fn.setreg("+", url)
	notify.success("Copied comment URL", { timeout = 1200 })
	return true
end

return M
