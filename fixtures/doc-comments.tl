#!/usr/bin/env tl

-- Ordinary line comment.
--[[ Ordinary block comment. ]]

--- Returns the provided name.
---
--- @param name The name to return.
local function greet(name: string): string
    return name -- Ordinary inline comment.
end

--[=[-- A documentation block with a long-bracket delimiter. ]=]
local message: string = greet("--- This is a string, not a comment.")

--[[-- A documentation block. ]]--
print(message)
