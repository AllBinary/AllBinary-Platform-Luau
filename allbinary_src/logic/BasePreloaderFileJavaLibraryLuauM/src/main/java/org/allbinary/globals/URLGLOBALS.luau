--!nonstrict
local JR = require(("../../../allbinary_java"))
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
-- package org.allbinary.globals

local URLGLOBALS = {}
JR.loaded["org.allbinary.globals.URLGLOBALS"] = URLGLOBALS

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Exception = JR.java_lazy("java.lang.Exception")
local AppUrlGlobals = java_lazy("org.allbinary.globals.AppUrlGlobals")
local UrlGlobalsInterface = java_lazy("org.allbinary.globals.UrlGlobalsInterface")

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

-- class table URLGLOBALS is declared before the requires
URLGLOBALS.__index = URLGLOBALS
URLGLOBALS.className = "URLGLOBALS"
URLGLOBALS.javaClassName = "org.allbinary.globals.URLGLOBALS"

function URLGLOBALS._jinit(self)
    return self
end

function URLGLOBALS.new()
    return URLGLOBALS._jinit(setmetatable({}, URLGLOBALS))
end


function URLGLOBALS.init(urlGlobalsInterface)
        URLGLOBALS.urlGlobalsInterface = urlGlobalsInterface
end


function URLGLOBALS.isTestingMode()
        return URLGLOBALS.urlGlobalsInterface:isTestingMode()
end


function URLGLOBALS.getWebappPath()
        return URLGLOBALS.urlGlobalsInterface:getWebappPath()
end


function URLGLOBALS.getTestHtmlPath()
        return URLGLOBALS.urlGlobalsInterface:getTestHtmlPath()
end


-- throws Exception
function URLGLOBALS.getMainPath()
        return URLGLOBALS.urlGlobalsInterface:getMainPath()
end

URLGLOBALS.urlGlobalsInterface = AppUrlGlobals.NULL_APP_URL_GLOBALS

return URLGLOBALS

