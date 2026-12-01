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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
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
  (defn [staticmethod] createHud [maxlevel location direction]
    (return (LevelHudWidget maxlevel location direction)))
  (defn __init__ [self maxlevel location direction]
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
  (defn updateMeasurement [self graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv font (graphics.getFont))
    (setv self.updateMaxWidth (* (font.getSize) 4))
    (setv self.offset (+ (font.charsWidth self.levelString 0 (len self.levelString)) (font.getSize)))
    (java_super_call (super) "updateMeasurement" graphics)
    None)
  (defn update [self]
    (setv self.levelNumberCharArray (self.primitiveLongUtil.getCharArray self.level))
    (setv self.levelNumberTotalDigits (self.primitiveLongUtil.getCurrentTotalDigits))
    None)
  (defn setLevel [self level]
    (setv self.level level)
    (self.update)
    None)
  (defn nextLevel [self]
    (+= self.level 1)
    (self.update)
    None)
  (defn previousLevel [self]
    (-= self.level 1)
    (when (< self.level 0)
      (setv self.level 0))
    (self.update)
    None)
  (defn isComplete [self]
    (if (<= self.level self.maxlevel)
      (return False)
      (return True))
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintDX" graphics self.levelString 0 (len self.levelString) self.levelNumberCharArray 0 self.levelNumberTotalDigits self.offset)
    None)
  (defn paintThreed [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.math.PrimitiveLongUtil import PrimitiveLongUtil

