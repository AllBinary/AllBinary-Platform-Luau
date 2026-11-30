--!nonstrict
local JR = require(("../../../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.media.graphics.geography.map.event

local GeographicMapCellPositionEventUtil = {}
JR.loaded["org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil"] = GeographicMapCellPositionEventUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local CellPositionFactory = java_lazy("org.allbinary.graphics.CellPositionFactory")
local GeographicMapCellPositionTracking = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking")
local GeographicMapCellPositionEvent = java_lazy("org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent")
local GeographicMapCellPositionEventHandler = java_lazy("org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler")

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

-- class table GeographicMapCellPositionEventUtil is declared before the requires
GeographicMapCellPositionEventUtil.__index = GeographicMapCellPositionEventUtil
GeographicMapCellPositionEventUtil.className = "GeographicMapCellPositionEventUtil"
GeographicMapCellPositionEventUtil.javaClassName = "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil"

function GeographicMapCellPositionEventUtil:_init_fields()
    if self.geographicMapCellPositionEvent == nil then self.geographicMapCellPositionEvent = nil end
    self.geographicMapCellPositionEventHandler = GeographicMapCellPositionEventHandler.getInstance()
end


function GeographicMapCellPositionEventUtil._jinit(self, anyType)
    GeographicMapCellPositionEventUtil._init_fields(self)
        self.geographicMapCellPositionEvent = GeographicMapCellPositionEvent.new(anyType, CellPositionFactory.getInstance().NONE)
    return self
end

function GeographicMapCellPositionEventUtil.new(...)
    local self = setmetatable({}, GeographicMapCellPositionEventUtil)
    GeographicMapCellPositionEventUtil._jinit(self, ...)
    return self
end


-- throws Exception
function GeographicMapCellPositionEventUtil:update(geographicMapCellPositionTracking)
        self.geographicMapCellPositionEvent:setGeographicMapCellPosition(geographicMapCellPositionTracking:getCurrentGeographicMapCellPosition())
        self.geographicMapCellPositionEventHandler:fireEvent(self.geographicMapCellPositionEvent)
end


-- throws Exception
function GeographicMapCellPositionEventUtil:remove(geographicMapCellPositionTracking)
        self.geographicMapCellPositionEvent:setGeographicMapCellPosition(geographicMapCellPositionTracking:getCurrentGeographicMapCellPosition())
        self.geographicMapCellPositionEventHandler:fireRemoveEvent(self.geographicMapCellPositionEvent)
end

return GeographicMapCellPositionEventUtil

