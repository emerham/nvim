---
local utils = {}

function utils.read_file(path)
    local f = io.open(path, "rb")

    if not f then
        return nil
    end

    local content = f:read("*a")
    f:close()

    return content
end

function utils.get_intelephense_license_key()
    local home = os.getenv("HOME")

    local content = utils.read_file(home .. "/.config/intelephense/license.txt")

    if not content then
        return nil
    end

    return vim.trim(content)
end

return utils
