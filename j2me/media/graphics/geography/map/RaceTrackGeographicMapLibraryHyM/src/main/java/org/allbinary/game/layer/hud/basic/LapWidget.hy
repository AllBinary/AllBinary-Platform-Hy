;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
; 
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
; 
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
; 
; Created By: Travis Berthelot
;  
; Generated Code Do Not Modify
; package org.allbinary.game.layer.hud.basic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.graphics.hud.BasicHud [BasicHud])
(defclass [java_inherited_overloads] LapWidget [BasicHud]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "LAP_STR" None))
    (. (vars self) (setdefault "OF_STR" None))
    (. (vars self) (setdefault "string" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.LAP_STR "Lap ")
    (setv self.OF_STR " of ")
    (setv self.string (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self #^ int location #^ int direction #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ location direction 2 basicColor))
    (__class__._init_fields self)
    (setv self.updateMaxHeight 15)
    (setv self.updateMaxWidth 40)
    None)
  (defn update [self #^ LapInfo lapInfo]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.game.layer.hud.LapInfo [LapInfo])
    (setv stringBuffer (StringMaker))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append self.LAP_STR)
    (stringBuffer.appendint (int (lapInfo.getCurrentLap)))
    (stringBuffer.append self.OF_STR)
    (stringBuffer.appendint (int (lapInfo.getTotalLaps)))
    (setv self.string (str stringBuffer))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintString" graphics self.string)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.game.layer.hud.LapInfo import LapInfo
; from org.allbinary.graphics.color.BasicColor import BasicColor

