--!nonstrict
local JR = require(("../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
--
-- AllBinary Open License Version 1
-- Copyright (c) 2026 AllBinary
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

local MIDPUtil = {}
JR.loaded["org.allbinary.MIDPUtil"] = MIDPUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local IOException = java_lazy("java.io.IOException")
local InputStream = java_lazy("java.io.InputStream")
local Form = java_lazy("javax.microedition.lcdui.Form")
local Image = java_lazy("javax.microedition.lcdui.Image")
local Item = java_lazy("javax.microedition.lcdui.Item")
local Manager = java_lazy("javax.microedition.media.Manager")
local MediaException = java_lazy("javax.microedition.media.MediaException")
local Player = java_lazy("javax.microedition.media.Player")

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

--like microemu-playn, so the languages without overloading can be generated. J2ME uses the MIDP overloads.
-- class table MIDPUtil is declared before the requires
MIDPUtil.__index = MIDPUtil
MIDPUtil.className = "MIDPUtil"
MIDPUtil.javaClassName = "org.allbinary.MIDPUtil"

function MIDPUtil._jinit(self)
    return self
end

function MIDPUtil.new()
    return MIDPUtil._jinit(setmetatable({}, MIDPUtil))
end


function MIDPUtil.getInstance()
        return MIDPUtil.instance_f
end


function MIDPUtil:createImageWH(width, height)
        return Image.createImage(width, height)
end


function MIDPUtil:createImageFromByteArray(imageData, imageOffset, imageLength)
        return Image.createImage(imageData, imageOffset, imageLength)
end


-- throws IOException
function MIDPUtil:createImageFromInputStream(inputStream)
        return Image.createImage(inputStream)
end


-- throws IOException, MediaException
function MIDPUtil:createPlayerFromInputStream(inputStream, type)
        return Manager.createPlayer(inputStream, type)
end


function MIDPUtil:appendItem(form, item)
        return form:append(item)
end

MIDPUtil.instance_f = MIDPUtil.new()

return MIDPUtil

