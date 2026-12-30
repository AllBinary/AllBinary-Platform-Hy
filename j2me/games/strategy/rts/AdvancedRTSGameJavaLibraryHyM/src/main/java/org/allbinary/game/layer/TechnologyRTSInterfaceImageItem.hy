; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.form.item.ABCustomImageItem [ABCustomImageItem])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(defclass [java_inherited_overloads] TechnologyRTSInterfaceImageItem [#* (java_bases ABCustomImageItem UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "rtsInterface" None))
    (. (vars self) (setdefault "primitiveLongUtil" None))
    (. (vars self) (setdefault "LEVEL" None))
    (. (vars self) (setdefault "COST" None))
    (. (vars self) (setdefault "DOLLAR" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "costString" None))
    (. (vars self) (setdefault "costLength" 0))
    (. (vars self) (setdefault "levelString" None))
    (. (vars self) (setdefault "levelLength" 0))
    (. (vars self) (setdefault "adjustedCostLabelY" 0))
    (. (vars self) (setdefault "adjustedCostX" 0))
    (. (vars self) (setdefault "adjustedCostY" 0))
    (. (vars self) (setdefault "adjustedLevelX" 0))
    (. (vars self) (setdefault "adjustedLevelY" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.java.character.CharArrayFactory [CharArrayFactory])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.logic.math.PrimitiveLongUtil [PrimitiveLongUtil])
    (when (not-in "rtsInterface" (vars self))
      (setv self.rtsInterface None))
    (setv self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 10000))
    (setv self.LEVEL "Level")
    (setv self.COST "Cost")
    (setv self.DOLLAR "$")
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (setv self.costString (. (CharArrayFactory.getInstance) (getZeroCharArray)))
    (when (not-in "costLength" (vars self))
      (setv self.costLength 0))
    (setv self.levelString (. (CharArrayFactory.getInstance) (getZeroCharArray)))
    (when (not-in "levelLength" (vars self))
      (setv self.levelLength 0))
    (when (not-in "adjustedCostLabelY" (vars self))
      (setv self.adjustedCostLabelY 0))
    (when (not-in "adjustedCostX" (vars self))
      (setv self.adjustedCostX 0))
    (when (not-in "adjustedCostY" (vars self))
      (setv self.adjustedCostY 0))
    (when (not-in "adjustedLevelX" (vars self))
      (setv self.adjustedLevelX 0))
    (when (not-in "adjustedLevelY" (vars self))
      (setv self.adjustedLevelY 0))
    None)
  (defn __init__ [self #^ str label #^ Image img #^ int layout #^ str altText #^ BasicColor basicColor #^ RTSInterface rtsInterface]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ label img layout altText basicColor 0))
    (__class__._init_fields self)
    (setv self.rtsInterface rtsInterface)
    (self.update)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv fontHeight (font.getHeight))
    (setv imageHeight 0)
    (setv image (self.getImage))
    (when (is-not image NullImage.NULL_IMAGE)
      (setv imageHeight (image.getHeight)))
    (setv self.adjustedCostLabelY (if (and (<= (setx _jw (- (+ (if (and (<= (setx _jw (- self.yOffset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) imageHeight) (* 3 fontHeight))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.adjustedCostY (if (and (<= (setx _jw (- (+ (if (and (<= (setx _jw (- self.yOffset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) imageHeight) (* 2 fontHeight))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.adjustedCostX (if (and (<= (setx _jw (+ 2 (* (len self.DOLLAR) (- fontHeight 1)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.adjustedLevelY (if (and (<= (setx _jw (- (+ (if (and (<= (setx _jw (- self.yOffset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) imageHeight) fontHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.adjustedLevelX (if (and (<= (setx _jw (+ 2 (* (len self.LEVEL) (- fontHeight 1)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn getRtsInterface [self]
    (return self.rtsInterface))
  (defn update [self]
    (setv self.costString (self.primitiveLongUtil.getCharArray (. (self.getRtsInterface) (getUpgradeCost))))
    (setv self.levelString (self.primitiveLongUtil.getCharArray (. (self.getRtsInterface) (getLevel))))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (java_super_call (super) "paintXY" graphics x y)
    (setv xa (if (and (<= (setx _jw (+ x 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (graphics.drawString self.COST xa (if (and (<= (setx _jw (+ y self.adjustedCostLabelY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    (graphics.drawString self.DOLLAR xa (if (and (<= (setx _jw (+ y self.adjustedCostY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    (graphics.drawChars self.costString 0 self.costLength (if (and (<= (setx _jw (+ x self.adjustedCostX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.adjustedCostY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    (graphics.drawString self.LEVEL xa (if (and (<= (setx _jw (+ y self.adjustedLevelY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    (graphics.drawChars self.levelString 0 self.levelLength (if (and (<= (setx _jw (+ x self.adjustedLevelX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.adjustedLevelY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.logic.java.character.CharArrayFactory import CharArrayFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.logic.math.PrimitiveLongUtil import PrimitiveLongUtil

