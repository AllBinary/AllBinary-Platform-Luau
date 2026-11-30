--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview

local TopViewCharacterBehavior = {}
JR.loaded["org.allbinary.game.behavior.topview.TopViewCharacterBehavior"] = TopViewCharacterBehavior

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local Direction = java_lazy("org.allbinary.direction.Direction")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCellType = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellType")
local BasicTopViewGeographicMapCellTypeFactory = java_lazy("org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory")

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- class table TopViewCharacterBehavior is declared before the requires
TopViewCharacterBehavior.__index = TopViewCharacterBehavior
TopViewCharacterBehavior.className = "TopViewCharacterBehavior"
TopViewCharacterBehavior.javaClassName = "org.allbinary.game.behavior.topview.TopViewCharacterBehavior"

function TopViewCharacterBehavior._jinit(self)
    return self
end

function TopViewCharacterBehavior.new()
    return TopViewCharacterBehavior._jinit(setmetatable({}, TopViewCharacterBehavior))
end


-- throws Exception
function TopViewCharacterBehavior:terrainEvent(layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition)
end


function TopViewCharacterBehavior:terrainMove(layer, geographicMapInterfaceArray, x, y)
end


function TopViewCharacterBehavior:hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
        local size = (geographicMapInterfaceArray.n or #geographicMapInterfaceArray)
        local basicTopViewGeographicMapCellTypeFactory = nil
        for index = 0, size - 1 do
            basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index + 1]:getGeographicMapCellTypeFactory()
            if basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE:isType(geographicMapCellTypeArray[index + 1]) then
                return true
            end
        end
        return false
end

return TopViewCharacterBehavior

