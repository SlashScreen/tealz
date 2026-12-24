-- The API of a hypothetical Lua module, with no implementation.
local record Greeting
   message: string
   format: function(name: string): string
end

return Greeting
