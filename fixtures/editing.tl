local record Counter
    value: integer
    type Step = integer
    record Options
        limit: integer
    end
    add: function(self: Counter, step: Step)
end

global interface Named
    name: string
end

local enum Mode
    "up"
    "down"
end

local type Counters = {Counter}

function Counter:add(step: Counter.Step)
    self.value = self.value + step
end

local function advance(counter: Counter, options: Counter.Options, mode: Mode)
    local function adjust(step: integer)
        if step < 0 then
            counter:add(-1)
        elseif step > 0 then
            counter:add(1)
        elseif counter.value == 0 then
            print('start')
        else
            print([[unchanged]])
        end
    end

    for i = 1, options.limit do
        adjust(i)
    end
    while counter.value > options.limit do
        adjust(-1)
    end
    repeat
        adjust(mode == "up" and 1 or -1)
    until counter.value ~= 0
end

local counter: Counter = { value = 0 }
local counters: Counters = { counter }
for _, entry in ipairs(counters) do
    advance(entry, { limit = 2 }, "up")
    print(counters[1].value)
end
