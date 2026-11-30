-- Derived from https://github.com/iDvel/rime-ice/blob/main/lua/reduce_english_filter.lua

local M = {}

M.config = {
	-- the index to put english words
	index = 5,
}

function M.init(env)
	--
end

function M.func(input, env)
	local pending = {}
	local index = 0

	for candidate in input:iter() do
		index = index + 1

		-- yield normal candidates or proper names, skip and store other english words
		if
			candidate.preedit:find(" ")
			or candidate.type == "user_table"
			or candidate.text:match("[^a-z]")
		then
			yield(candidate)
		else
			table.insert(pending, candidate)
		end

		if index >= M.config.index + #pending - 1 then
			break
		end
	end

	-- yield pending english words
	for _, candidate in ipairs(pending) do
		yield(candidate)
	end

	-- yield the rest
	for candidate in input:iter() do
		yield(candidate)
	end
end

return M
