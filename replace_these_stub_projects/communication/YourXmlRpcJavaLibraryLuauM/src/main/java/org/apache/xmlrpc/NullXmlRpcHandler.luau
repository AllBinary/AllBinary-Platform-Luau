--!nonstrict
local JR = require(("../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.apache.xmlrpc

local NullXmlRpcHandler = {}
JR.loaded["org.apache.xmlrpc.NullXmlRpcHandler"] = NullXmlRpcHandler

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Exception = JR.java_lazy("java.lang.Exception")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local XmlRpcHandler = require("org.apache.xmlrpc.XmlRpcHandler")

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

-- class table NullXmlRpcHandler is declared before the requires
NullXmlRpcHandler.__index = NullXmlRpcHandler
NullXmlRpcHandler.className = "NullXmlRpcHandler"
NullXmlRpcHandler.javaClassName = "org.apache.xmlrpc.NullXmlRpcHandler"
NullXmlRpcHandler.java_implements = " XmlRpcHandler "
NullXmlRpcHandler.java_interfaces = function() return {XmlRpcHandler} end

function NullXmlRpcHandler._jinit(self)
    return self
end

function NullXmlRpcHandler.new()
    return NullXmlRpcHandler._jinit(setmetatable({}, NullXmlRpcHandler))
end


-- throws Exception
function NullXmlRpcHandler:execute(method, params)
        return NullUtil.getInstance().NULL_OBJECT
end

NullXmlRpcHandler.NULL_XML_RPC_HANDLER = NullXmlRpcHandler.new()

return NullXmlRpcHandler

