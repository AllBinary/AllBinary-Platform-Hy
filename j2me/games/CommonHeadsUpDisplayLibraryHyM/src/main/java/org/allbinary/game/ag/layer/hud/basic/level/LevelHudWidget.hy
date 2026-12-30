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
; package org.allbinary.game.ag.layer.hud.basic.level
(import __future__ [annotations])
(import math)
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_fmax java_fmin])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.graphics.hud.BasicHud [BasicHud])
(import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
(defclass [java_inherited_overloads] LevelHudWidget [#* (java_bases BasicHud PaintableInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "level" 0))
    (. (vars self) (setdefault "maxlevel" 0))
    (. (vars self) (setdefault "levelString" None))
    (. (vars self) (setdefault "levelNumberCharArray" None))
    (. (vars self) (setdefault "levelNumberTotalDigits" 0))
    (. (vars self) (setdefault "offset" 0))
    (. (vars self) (setdefault "primitiveLongUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (not-in "level" (vars self))
      (setv self.level 0))
    (when (not-in "maxlevel" (vars self))
      (setv self.maxlevel 0))
    (when (not-in "levelString" (vars self))
      (setv self.levelString None))
    (setv self.levelNumberCharArray (. (NullUtil.getInstance) NULL_CHAR_ARRAY))
    (when (not-in "levelNumberTotalDigits" (vars self))
      (setv self.levelNumberTotalDigits 0))
    (when (not-in "offset" (vars self))
      (setv self.offset 0))
    (when (not-in "primitiveLongUtil" (vars self))
      (setv self.primitiveLongUtil None))
    None)
  (defn [staticmethod] createHud [#^ int maxlevel #^ int location #^ int direction]
    (return (LevelHudWidget maxlevel location direction)))
  (defn __init__ [self #^ int maxlevel #^ int location #^ int direction]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.math.PrimitiveLongUtil [PrimitiveLongUtil])
    (. (super) (__init__ location direction 2 (. (BasicColorFactory.getInstance) GREY)))
    (__class__._init_fields self)
    (setv self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 1000))
    (setv LEVEL "Lv ")
    (setv self.levelString (list LEVEL))
    (setv self.maxlevel maxlevel)
    (setv self.level maxlevel)
    (self.update)
    (setv self.updateMaxHeight 14)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.offset (+ (font.charsWidth self.levelString 0 (len self.levelString)) (font.getSize)))
    (setv self.updateMaxWidth (max (* (font.getSize) 4) (+ self.offset (MyFontProcessor.defaultStringWidth font 2))))
    (java_super_call (super) "updateMeasurement" graphics)
    None)
  (defn update [self]
    (setv self.levelNumberCharArray (self.primitiveLongUtil.getCharArray self.level))
    (setv self.levelNumberTotalDigits (self.primitiveLongUtil.getCurrentTotalDigits))
    None)
  (defn setLevel [self #^ int level]
    (setv self.level level)
    (self.update)
    None)
  (defn nextLevel [self]
    (setv self.level (if (!= self.level 2147483647) (+ self.level 1) (- 2147483648)))
    (self.update)
    None)
  (defn previousLevel [self]
    (setv self.level (if (!= self.level (- 2147483648)) (- self.level 1) 2147483647))
    (when (< self.level 0)
      (setv self.level 0))
    (self.update)
    None)
  (defn isComplete [self]
    (if (<= self.level self.maxlevel)
      (return False)
      (return True))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintDX" graphics self.levelString 0 (len self.levelString) self.levelNumberCharArray 0 self.levelNumberTotalDigits self.offset)
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.math.PrimitiveLongUtil import PrimitiveLongUtil

