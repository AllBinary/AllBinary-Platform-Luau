--!nonstrict
local JR = require(("../../allbinary_java"))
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
-- package org.allbinary

local DisposalUtil = {}
JR.loaded["org.allbinary.DisposalUtil"] = DisposalUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Image = java_lazy("javax.microedition.lcdui.Image")
local Resource = java_lazy("org.eclipse.swt.graphics.Resource")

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

-- class table DisposalUtil is declared before the requires
DisposalUtil.__index = DisposalUtil
DisposalUtil.className = "DisposalUtil"
DisposalUtil.javaClassName = "org.allbinary.DisposalUtil"

function DisposalUtil._jinit(self)
    return self
end

function DisposalUtil.new()
    return DisposalUtil._jinit(setmetatable({}, DisposalUtil))
end


function DisposalUtil.getInstance()
        return DisposalUtil.instance_f
end


function DisposalUtil:disposeImage(image)
end


function DisposalUtil:disposeResource(resource)
        if not (resource:isDisposed()) then
            resource:dispose()
        end
end

DisposalUtil.instance_f = DisposalUtil.new()

return DisposalUtil

