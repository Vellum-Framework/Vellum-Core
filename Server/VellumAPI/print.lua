local printColors = {
    ["Blue"] = "34", -- All Vellum scripts will name themselves with this color so avoid using if possible please. Not required but will make the console easier to read for people.
    ["Red"] = "31",
    ["Cyan"] = "36",
    ["Yellow"] = "33",
    ["Green"] = "32",
    ["White"] = "37",

    ["BrightBlue"] = "94",
    ["BrightRed"] = "91",
    ["BrightGreen"] = "92",
    ["BrightYellow"] = "93",
    ["BrightCyan"] = "96"
}

--- Will allow you to print things in a more pretty way
---@param color string The color you want your text to be in
---@param bold boolean Should this message be bold
---@param isErrorMessage boolean Is this an error message
---@param text string What you want the print to say
---@param modName string The name of your script/mod
---@param modNameColor string The color you want your mod name to show up as in the print
function Vellum.Print.PrintLog(color, bold, isErrorMessage, text, modName, modNameColor)
    local styleCodes = {}
    if bold then
        styleCodes[#styleCodes + 1] = "1"
    end

    if color ~= nil then
        local colorCode = printColors[color]
        if not colorCode then
            error("Unsupported print color: " .. tostring(color), 2)
        end
        styleCodes[#styleCodes + 1] = colorCode
    end

    local modNamePrefix = "[" .. tostring(modName) .. "] "
    if modNameColor ~= nil then
        local modNameColorCode = printColors[modNameColor]
        if not modNameColorCode then
            error("Unsupported mod name color: " .. tostring(modNameColor), 2)
        end
        modNamePrefix = "\27[" .. modNameColorCode .. "m" .. modNamePrefix .. "\27[0m"
    end

    local message = tostring(text)
    if #styleCodes > 0 then
        message = "\27[" .. table.concat(styleCodes, ";") .. "m" .. message .. "\27[0m"
    end

    if isErrorMessage then
        message = "\27[1;91mERROR:\27[0m " .. message
    end

    message = modNamePrefix .. message
    Log(message)
end

-- Copied the code from a stack overflow comment in this thread: https://stackoverflow.com/questions/9168058/how-to-dump-a-table-to-console
local function dump(o)
   if type(o) == 'table' then
      local s = '{ '
      for k,v in pairs(o) do
         if type(k) ~= 'number' then k = '"'..k..'"' end
         s = s .. '['..k..'] = ' .. dump(v) .. ','
      end
      return s .. '} '
   else
      return tostring(o)
   end
end

--- Will dump an entire lua table and all its children
---@param table table The table you want to dump
function Vellum.Print.DumpTable(table)
    Log(dump(table))
end