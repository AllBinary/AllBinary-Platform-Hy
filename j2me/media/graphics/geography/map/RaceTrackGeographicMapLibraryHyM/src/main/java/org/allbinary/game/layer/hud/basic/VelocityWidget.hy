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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.graphics.hud.BasicHud [BasicHud])
(defclass [java_inherited_overloads] VelocityWidget [BasicHud]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "KILOMETERS_PER_HOUR_STR" None))
    (. (vars self) (setdefault "totalChars" 0))
    (. (vars self) (setdefault "velocity" 0))
    (. (vars self) (setdefault "maxVelocity" 0))
    (. (vars self) (setdefault "string" None))
    (. (vars self) (setdefault "totalDigits" 0))
    (. (vars self) (setdefault "powerOfTenVelocity" 0))
    (. (vars self) (setdefault "primitiveLongUtil" None))
    (. (vars self) (setdefault "offset" 0))
    (. (vars self) (setdefault "offset2" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.PrimitiveLongSingleton [PrimitiveLongSingleton])
    (setv self.KILOMETERS_PER_HOUR_STR [" " "k" "m" "/" "h"])
    (setv self.totalChars (len self.KILOMETERS_PER_HOUR_STR))
    (when (not-in "velocity" (vars self))
      (setv self.velocity 0))
    (when (not-in "maxVelocity" (vars self))
      (setv self.maxVelocity 0))
    (setv self.string (. (PrimitiveLongSingleton.getInstance) ZERO))
    (setv self.totalDigits 1)
    (when (not-in "powerOfTenVelocity" (vars self))
      (setv self.powerOfTenVelocity 0))
    (when (not-in "primitiveLongUtil" (vars self))
      (setv self.primitiveLongUtil None))
    (setv self.offset 0)
    (setv self.offset2 0)
    None)
  (defn __init__ [self #^ int powerOfTenVelocity #^ int location #^ int direction #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.math.PrimitiveLongUtil [PrimitiveLongUtil])
    (. (super) (__init__ location direction 2 basicColor))
    (__class__._init_fields self)
    (setv self.powerOfTenVelocity powerOfTenVelocity)
    (setv self.maxVelocity powerOfTenVelocity)
    (setv self.velocity 0)
    (setv self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen powerOfTenVelocity))
    (setv self.updateMaxHeight 14)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (setv font (graphics.getFont))
    (setv self.updateMaxWidth (* (font.getSize) (+ 5 (. (MathUtil.getInstance) (getTotalDigits self.powerOfTenVelocity)) 1)))
    (java_super_call (super) "updateMeasurement" graphics)
    (setv self.offset (+ (MyFontProcessor.defaultStringWidth font (self.primitiveLongUtil.getMaxDigits)) (MyFontProcessor.defaultStringWidth font 2)))
    (setv self.offset2 (- self.offset (MyFontProcessor.defaultStringWidth font self.totalDigits) (MyFontProcessor.defaultStringWidth font 2)))
    None)
  (defn get [self]
    (return self.velocity))
  (defn add [self #^ int value]
    (self.set (if (and (<= (setx _jw (+ self.velocity value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn set [self #^ int value]
    (import org.allbinary.graphics.opengles.OpenGLFeatureUtil [OpenGLFeatureUtil])
    (setv lastVelocity self.velocity)
    (setv self.velocity value)
    (when (> self.velocity self.maxVelocity)
      (setv self.velocity 0))
    (when (!= lastVelocity self.velocity)
      (setv self.string (self.primitiveLongUtil.getCharArray (if (and (<= (setx _jw (* self.velocity 18)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (if (java_predicate (OpenGLFeatureUtil.getInstance) "isAnyThreed")
        (setv self.totalDigits (+ (self.primitiveLongUtil.getCurrentTotalDigits) 1))
        (setv self.totalDigits (self.primitiveLongUtil.getCurrentTotalDigits)))
      (setv self.myFontProcessor self.updateMyFontProcessor))
    None)
  (defn reduce [self #^ int value]
    (self.set (if (and (<= (setx _jw (- self.velocity value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintDXY" graphics self.string 0 self.totalDigits self.KILOMETERS_PER_HOUR_STR 0 self.totalChars self.offset2 self.offset)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.opengles.OpenGLFeatureUtil import OpenGLFeatureUtil
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.logic.math.MathUtil import MathUtil
; from org.allbinary.logic.math.PrimitiveLongSingleton import PrimitiveLongSingleton
; from org.allbinary.logic.math.PrimitiveLongUtil import PrimitiveLongUtil

