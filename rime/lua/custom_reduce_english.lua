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
	local index = 0
	local reorder = false
	local all = {}
	local head = {}
	local tail = {}

	for candidate in input:iter() do
		index = index + 1

		table.insert(all, candidate)

		-- reorder candidates only when there're non-english ones
		if candidate.text:match("[^A-Za-z]") then
			reorder = true
		end

		if
			candidate.preedit:find(" ")
			or candidate.type == "user_table"
			or candidate.text:match("[^a-z]")
		then
			-- non-english or proper names
			table.insert(head, candidate)
		else
			-- other english words
			table.insert(tail, candidate)
		end

		if index >= M.config.index + #tail - 1 then
			break
		end
	end

	if reorder then
		for _, candidate in ipairs(head) do
			yield(candidate)
		end
		for _, candidate in ipairs(tail) do
			yield(candidate)
		end
	else
		for _, candidate in ipairs(all) do
			yield(candidate)
		end
	end

	for candidate in input:iter() do
		yield(candidate)
	end
end

return M
