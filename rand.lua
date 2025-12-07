return {
	-- Ty, gh https://gist.github.com/haggen/2fd643ea9a261fea2094?permalink_comment_id=4496230#gistcomment-4496230
	rand_str = function(len)
		local sets = { { 97, 122 }, { 65, 90 }, { 48, 57 } } -- a-z, A-Z, 0-9
		local str = ""
		for _ = 1, len do
			math.randomseed(os.clock() * 2352039580239580)
			local charset = sets[math.random(1, #sets)]
			str = str .. string.char(math.random(charset[1], charset[2]))

			-- local r = math.random(0, 255)
			-- 37 == '%'
			-- while str == 37 do
			-- 	r = math.random(0, 255)
			-- end

			-- str = str .. string.char(r)
		end
		return str
	end,

	rand_num = function(len)
		local str = ""
		for _ = 1, len do
			math.randomseed(os.clock() * 2352039580239580)
			str = str .. tostring(math.random(0, 9))
		end
		return str
	end,

	rand_whitespace = function(len)
		local wh = { 9, 32 }
		local str = ""
		for _ = 1, len do
			math.randomseed(os.clock() * 2352039580239580)
			local i = math.random(1, #wh)
			str = str .. string.char(wh[i])
		end
		return str
	end,
}
