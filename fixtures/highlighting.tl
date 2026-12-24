-- A generic record and function exercise type names and value names.
local record Box<T>
   value: T
end

local function identity<T>(value: T): T
   return value
end

local box: Box<string> = { value = "Hello, Teal!\n" }
local count: integer = 1
if count > 0 then
   print(identity(box.value))
end
