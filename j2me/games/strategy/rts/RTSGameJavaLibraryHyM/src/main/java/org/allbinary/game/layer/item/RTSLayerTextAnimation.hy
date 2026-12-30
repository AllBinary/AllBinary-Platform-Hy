; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.Animation [Animation])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(defclass [java_inherited_overloads] RTSLayerTextAnimation [#* (java_bases Animation UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "image" None))
    (. (vars self) (setdefault "text" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "fontHeight" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (when (not-in "image" (vars self))
      (setv self.image None))
    (when (not-in "text" (vars self))
      (setv self.text None))
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (setv self.fontHeight 0)
    None)
  (defn __init__ [self #^ str text #^ Image image]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.text text)
    (setv self.image image)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.fontHeight (font.getHeight))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (java_super_call (super) "paintXY" graphics x y)
    (setv adjustedCostY (- (self.image.getHeight) self.fontHeight))
    (graphics.drawString self.text x (if (and (<= (setx _jw (+ y adjustedCostY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor

