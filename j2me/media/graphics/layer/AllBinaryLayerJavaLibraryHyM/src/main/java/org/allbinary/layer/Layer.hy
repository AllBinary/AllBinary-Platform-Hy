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
; package org.allbinary.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass Layer []
  (setv #^ int ID None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "x" (vars self))
      (setv self.x 0))
    (when (not-in "y" (vars self))
      (setv self.y 0))
    (setv self.z 3)
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    (setv self.visible True)
    None)
  (defn __init__ [self #^ int width #^ int height]
    (__class__._init_fields self)
    (self.setLayerWidth width)
    (self.setLayerHeight height)
    None)
  (defn setPosition [self #^ int x #^ int y #^ int z]
    (setv self.x x)
    (setv self.y y)
    (setv self.z z)
    None)
  (defn moveDXY [self #^ int dx #^ int dy]
    (setv self.x (if (and (<= (setx _jw (+ self.x dx)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.y (if (and (<= (setx _jw (+ self.y dy)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn moveDXYZ [self #^ int dx #^ int dy #^ int dz]
    (setv self.x (if (and (<= (setx _jw (+ self.x dx)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.y (if (and (<= (setx _jw (+ self.y dy)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.z (if (and (<= (setx _jw (+ self.z dz)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn getXP [self]
    (return self.x))
  (defn getYP [self]
    (return self.y))
  (defn getZP [self]
    (return self.z))
  (defn getWidth [self]
    (return self.width))
  (defn getHeight [self]
    (return self.height))
  (defn getDepth [self]
    (return 0))
  (defn setVisible [self #^ bool visible]
    (setv self.visible visible)
    None)
  (defn isVisible [self]
    (return self.visible))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv canvasStrings (CanvasStrings.getInstance))
    (self.logUtil.putF commonStrings.NOT_IMPLEMENTED self canvasStrings.PAINT)
    None)
  (defn setLayerWidth [self #^ int width]
    (when (< width 0)
      (raise (ValueError)))
    (setv self.width width)
    None)
  (defn setLayerHeight [self #^ int height]
    (when (< height 0)
      (raise (ValueError)))
    (setv self.height height)
    None)
  (defn toStringAppend [self #^ StringMaker stringBuffer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _Layer_ID []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 0))))

(lazy_static Layer "ID" _Layer_ID)

