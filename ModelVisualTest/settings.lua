
local graphics = require("prototypes.automated_sets")

local keyset = {}
local n = 0
for k, v in pairs(graphics) do 
	n = n + 1
	keyset[n] = k
end

data:extend({
    {
        type = "string-setting",
        name = "test-item-graphic",
        setting_type = "startup",
		default_value = keyset[1],
		allowed_values = keyset
    }, {
        type = "bool-setting",
        name = "test-item-use-fixed-tint",
        setting_type = "startup",
		default_value = false
    }
})