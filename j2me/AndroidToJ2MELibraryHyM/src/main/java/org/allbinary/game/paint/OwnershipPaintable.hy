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
; package org.allbinary.game.paint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.Paintable [Paintable])
;AndroidToJ2ME
(defclass [java_inherited_overloads] OwnershipPaintable [#* (java_bases Paintable UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "displayInfo" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "COPYRIGHT" None))
    (. (vars self) (setdefault "basicColor" None))
    (. (vars self) (setdefault "color" 0))
    (. (vars self) (setdefault "anchor" 0))
    (. (vars self) (setdefault "COPYRIGHT_Y" 0))
    (. (vars self) (setdefault "beginWidth" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.displayInfo (DisplayInfoSingleton.getInstance))
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (setv self.COPYRIGHT "AllBinary Copyright (c) 2011")
    (setv self.basicColor (. (BasicColorFactory.getInstance) WHITE))
    (setv self.color (int self.basicColor))
    (setv self.anchor Anchor.TOP_LEFT)
    (when (not-in "COPYRIGHT_Y" (vars self))
      (setv self.COPYRIGHT_Y 0))
    (when (not-in "beginWidth" (vars self))
      (setv self.beginWidth 0))
    None)
  (defn [staticmethod] getInstance []
    (return (OwnershipPaintable)))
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
    (setv self.COPYRIGHT_Y (* 2 (font.getHeight)))
    (setv self.beginWidth (>> (font.stringWidth self.COPYRIGHT) 1))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    (setv self.color (int basicColor))
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (graphics.setColor self.color)
    (setv halfWidth (self.displayInfo.getLastHalfWidth))
    (setv height (self.displayInfo.getLastHeight))
    (graphics.drawString self.COPYRIGHT (if (and (<= (setx _jw (- halfWidth self.beginWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- height self.COPYRIGHT_Y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.anchor)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

