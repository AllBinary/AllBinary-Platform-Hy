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
; package org.allbinary.graphics.paint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] SimpleTextPaintable [#* (java_bases Paintable UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "displayInfoSingleton" None))
    (. (vars self) (setdefault "updateMyFontProcessor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "text" None))
    (. (vars self) (setdefault "basicColor" None))
    (. (vars self) (setdefault "topScoresWidth" 0))
    (. (vars self) (setdefault "fontHeight" 0))
    (. (vars self) (setdefault "anchor" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (when (not-in "text" (vars self))
      (setv self.text None))
    (when (not-in "basicColor" (vars self))
      (setv self.basicColor None))
    (setv self.topScoresWidth 0)
    (setv self.fontHeight 0)
    (setv self.anchor Anchor.TOP_LEFT)
    None)
  (defn __init__ [self #^ str text #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.text text)
    (setv self.basicColor basicColor)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.topScoresWidth (>> (font.stringWidth self.text) 1))
    (setv self.fontHeight (font.getHeight))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (setv width (get (self.displayInfoSingleton.getLast) self.displayInfoSingleton.WIDTH))
    (graphics.setColor (int (self.getBasicColorP)))
    (graphics.drawString self.text (if (and (<= (setx _jw (- (>> (int width) (& (int 1) 31)) self.topScoresWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.fontHeight self.anchor)
    None)
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor))
  (defn setText [self #^ str text]
    (setv self.text text)
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn getText [self]
    (return self.text)))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor

