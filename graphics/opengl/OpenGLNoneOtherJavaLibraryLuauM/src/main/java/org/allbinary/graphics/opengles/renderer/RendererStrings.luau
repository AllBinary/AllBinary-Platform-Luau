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
-- package org.allbinary.graphics.opengles.renderer

local RendererStrings = {}
JR.loaded["org.allbinary.graphics.opengles.renderer.RendererStrings"] = RendererStrings

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")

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

-- class table RendererStrings is declared before the requires
RendererStrings.__index = RendererStrings
RendererStrings.className = "RendererStrings"
RendererStrings.javaClassName = "org.allbinary.graphics.opengles.renderer.RendererStrings"

function RendererStrings:_init_fields()
    self.ON_SURFACE_CREATED = "onSurfaceCreated"
    self.ON_SURFACE_CHANGED = "onSurfaceChanged"
    self.ON_DRAW_FRAME = "onDrawFrame"
    self.ON_DRAW_FRAME_THREED = "onDrawFrameThreed"
    self.ON_DRAW_FRAME_2D = "onDrawFrame2d"
end

function RendererStrings._jinit(self)
    RendererStrings._init_fields(self)
    return self
end

function RendererStrings.new()
    return RendererStrings._jinit(setmetatable({}, RendererStrings))
end


function RendererStrings.getInstance()
        return RendererStrings.instance_f
end

RendererStrings.instance_f = RendererStrings.new()

return RendererStrings

