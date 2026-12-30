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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.InitUpdatePaintable [InitUpdatePaintable])
(defclass [java_inherited_overloads] GamePerformanceInitUpdatePaintable [#* (java_bases InitUpdatePaintable UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "halfHeight" 0))
    (. (vars self) (setdefault "yArray" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "baseRefreshHelperCharArray" None))
    (. (vars self) (setdefault "defaultStringWidth" 0))
    (. (vars self) (setdefault "RED" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.halfHeight (. (DisplayInfoSingleton.getInstance) (getLastHalfHeight)))
    (setv self.yArray [(- (& (+ self.halfHeight 30 0x80000000) 0xffffffff) 0x80000000) (- (& (+ self.halfHeight 30 0x80000000) 0xffffffff) 0x80000000) (- (& (+ self.halfHeight 30 15 0x80000000) 0xffffffff) 0x80000000) (- (& (+ self.halfHeight 30 15 0x80000000) 0xffffffff) 0x80000000) (- (& (+ self.halfHeight 30 30 0x80000000) 0xffffffff) 0x80000000) (- (& (+ self.halfHeight 30 30 0x80000000) 0xffffffff) 0x80000000) (- (& (+ self.halfHeight 30 45 0x80000000) 0xffffffff) 0x80000000) (- (& (+ self.halfHeight 30 45 0x80000000) 0xffffffff) 0x80000000)])
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (setv self.baseRefreshHelperCharArray (lfor _ (range 0) (* ["\x00"] 0)))
    (when (not-in "defaultStringWidth" (vars self))
      (setv self.defaultStringWidth 0))
    (setv self.RED (int (. (BasicColorFactory.getInstance) RED)))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.defaultStringWidth (MyFontProcessor.defaultStringWidth font 2))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn init [self]
    None)
  (defn update [self]
    (import org.allbinary.canvas.GameStatisticsFactory [GameStatisticsFactory])
    (setv self.baseRefreshHelperCharArray (. (GameStatisticsFactory.getInstance) (to2DCharArray)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (graphics.setColor self.RED)
    (setv charArray None)
    (setv charArray2 None)
    (setv size2 0)
    (setv size3 0)
    (setv size (if (and (<= (setx _jw (- (len self.baseRefreshHelperCharArray) 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (for [index (range size (- 0 1) (- 2))]
      (setv charArray (get self.baseRefreshHelperCharArray index))
      (setv charArray2 (get self.baseRefreshHelperCharArray (+ index 1)))
      (setv size2 (len charArray))
      (setv size3 (len charArray2))
      (graphics.drawChars charArray 0 size2 0 (get self.yArray index) 0)
      (graphics.drawChars charArray2 0 size3 (if (and (<= (setx _jw (* size2 self.defaultStringWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (get self.yArray (+ index 1)) 0))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.canvas.GameStatisticsFactory import GameStatisticsFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor

