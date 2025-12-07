local rand = require("rand")
-- @s string
-- @d number
-- @w whitespace
local tests = {
	"@s\n",
	"-#@s\n",
	"-#@w@s\n",
	"-#<@s\n",
	"-# <@s\n",
	"-# <:@s\n",
	"-# <:@s>\n",
	"-# <:@s:>\n",
	"-# <:@s:@s>\n",
	"-# <:@s:@d>\n",
	"-# <@s:@d>\n",
	"-# <:@s:@d> @s\n",
	"@s -# <:@s:@d>\n",
	"-# <:@s:@d> -# @s\n",
	"-# @s <:@s:@d> -# <:abc:1234>\n",

	-- spoilers
	"||@s||\n",
	"-#||@s||\n",
	"-# ||@s||\n",
	"-#@w||@w@s@w||\n",
	"-# ||<:@s:@d>||\n",
	"-# ||<:@s:@s>||\n",
	"-# ||<:@s:@d> @s\n",
	"-#@w||@w<:@s:@d>@w||\n",
	"-# ||@w<:@s:@d> @s||\n",
	"@s -# ||<:@s:@d>||\n",
	"-# || <:@s:@d> @s||\n",
	"-# || @s <:@s:@d> || -# <:abc:1234>\n",
	"||-# <@s:@d>||\n",
	"-# ||<:@s:@d>\n",
	"-# || @s",
	"-# || <:@s",
	"-# ||@w||",
}

local rand_str_len = 10
local rand_num_len = 5
local rand_whitespace_len = 10

-- Amount of times to generate a fuzz for each test
local rep_count = 10

local function generate()
	local file = io.open("./gen/gen.txt", "w")
	if file == nil then
		return
	end

	for _, t in ipairs(tests) do
		for _ = 1, rep_count do
			-- Why no |> operator D:
			local s = string.gsub(t, "@s", rand.rand_str(rand_str_len))
			local d = string.gsub(s, "@d", rand.rand_num(rand_num_len))
			local w = string.gsub(d, "@w", rand.rand_whitespace(rand_whitespace_len))
			file:write(w)
		end
	end

	print("\a")
end

generate()
