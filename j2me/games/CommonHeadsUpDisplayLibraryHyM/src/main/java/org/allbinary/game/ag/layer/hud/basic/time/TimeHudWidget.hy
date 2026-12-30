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
; package org.allbinary.game.ag.layer.hud.basic.time
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.graphics.hud.BasicHud [BasicHud])
(defclass [java_inherited_overloads] TimeHudWidget [BasicHud]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "TIME_STRING" None))
    (. (vars self) (setdefault "TIME_CHAR_ARRAY" None))
    (. (vars self) (setdefault "offset" 0))
    (. (vars self) (setdefault "string" None))
    (. (vars self) (setdefault "totalDigits" 0))
    (. (vars self) (setdefault "timer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.PrimitiveLongSingleton [PrimitiveLongSingleton])
    (setv self.TIME_STRING "Time ")
    (setv self.TIME_CHAR_ARRAY ["T" "i" "m" "e" " "])
    (when (not-in "offset" (vars self))
      (setv self.offset 0))
    (setv self.string (. (PrimitiveLongSingleton.getInstance) ZERO))
    (setv self.totalDigits 1)
    (when (not-in "timer" (vars self))
      (setv self.timer None))
    None)
  (defn [staticmethod] getInstance [#^ int location #^ int direction #^ BasicColor basicColor #^ HudTimer timer]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (TimeHudWidget location direction 2 basicColor timer)))
  (defn __init__ [self #^ int location #^ int direction #^ int bufferZone #^ BasicColor basicColor #^ HudTimer timer]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ location direction bufferZone basicColor))
    (__class__._init_fields self)
    (setv self.timer timer)
    (self.set)
    (setv self.updateMaxHeight 14)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.updateMaxWidth (* (font.getSize) 5))
    (setv self.offset (+ (font.stringWidth self.TIME_STRING) (MyFontProcessor.defaultStringWidth font 3)))
    (java_super_call (super) "updateMeasurement" graphics)
    None)
  (defn update [self]
    (self.timer.update)
    (self.set)
    None)
  (defn set [self]
    (setv self.string (self.timer.getTimeChars))
    (setv self.totalDigits (self.timer.getCurrentTotalDigits))
    None)
  (defn getTimer [self]
    (return self.timer))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintDX" graphics self.TIME_CHAR_ARRAY 0 (len self.TIME_CHAR_ARRAY) self.string 0 self.totalDigits self.offset)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.logic.math.PrimitiveLongSingleton import PrimitiveLongSingleton

