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
; package org.allbinary.game.ag.layer.hud.basic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.graphics.hud.BasicHud [BasicHud])
(import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
(defclass [java_inherited_overloads] NumberStringHud [#* (java_bases BasicHud PaintableInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "primitiveLongUtil" None))
    (. (vars self) (setdefault "prependString" None))
    (. (vars self) (setdefault "PREPEND_STRING" None))
    (. (vars self) (setdefault "value" 0))
    (. (vars self) (setdefault "max" 0))
    (. (vars self) (setdefault "offset" 0))
    (. (vars self) (setdefault "valueString" None))
    (. (vars self) (setdefault "valueTotalDigits" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "primitiveLongUtil" (vars self))
      (setv self.primitiveLongUtil None))
    (when (not-in "prependString" (vars self))
      (setv self.prependString None))
    (when (not-in "PREPEND_STRING" (vars self))
      (setv self.PREPEND_STRING None))
    (when (not-in "value" (vars self))
      (setv self.value 0))
    (when (not-in "max" (vars self))
      (setv self.max 0))
    (when (not-in "offset" (vars self))
      (setv self.offset 0))
    (when (not-in "valueString" (vars self))
      (setv self.valueString None))
    (when (not-in "valueTotalDigits" (vars self))
      (setv self.valueTotalDigits 0))
    None)
  (defn __init__ [self #^ str prependString #^ int max #^ int location #^ int direction #^ int bufferZone #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.math.PrimitiveLongSingleton [PrimitiveLongSingleton])
    (import org.allbinary.logic.math.PrimitiveLongUtil [PrimitiveLongUtil])
    (. (super) (__init__ location direction bufferZone basicColor))
    (__class__._init_fields self)
    (setv self.prependString prependString)
    (setv self.PREPEND_STRING (list prependString))
    (setv self.valueString (get (. (PrimitiveLongSingleton.getInstance) NUMBER_CHAR_ARRAYS) 0))
    (setv self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen (if (and (<= (setx _jw (+ max 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv self.max max)
    (setv self.value 0)
    (when (= direction 0)
      (raise (RuntimeError (. (BasicHudFactory.getInstance) DIRECTION_EXCEPTION))))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.offset (+ (font.stringWidth self.prependString) (MyFontProcessor.defaultCharWidth font)))
    (java_super_call (super) "updateMeasurement" graphics)
    None)
  (defn get [self]
    (return self.value))
  (defn add [self #^ int value]
    (self.set (if (and (<= (setx _jw (+ self.value value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn set [self #^ int value]
    (setv self.value value)
    (when (> self.value self.max)
      (setv self.value 0))
    (setv self.valueString (self.primitiveLongUtil.getCharArray self.value))
    (setv self.valueTotalDigits (self.primitiveLongUtil.getCurrentTotalDigits))
    None)
  (defn reduce [self #^ int value]
    (self.set (if (and (<= (setx _jw (- self.value value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintDX" graphics self.PREPEND_STRING 0 (len self.PREPEND_STRING) self.valueString 0 self.valueTotalDigits self.offset)
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (setv charArray self.PREPEND_STRING)
    (setv len_ (len self.PREPEND_STRING))
    (setv charArray2 self.valueString)
    (setv len2 self.valueTotalDigits)
    (self.basicSetColorUtil.setBasicColorP graphics (self.getBasicColorP))
    (graphics.drawChars charArray 0 len_ x y 0)
    (graphics.drawChars charArray2 0 len2 (if (and (<= (setx _jw (- x self.offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) y 0)
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.graphics.hud.BasicHudFactory import BasicHudFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.logic.math.PrimitiveLongSingleton import PrimitiveLongSingleton
; from org.allbinary.logic.math.PrimitiveLongUtil import PrimitiveLongUtil

