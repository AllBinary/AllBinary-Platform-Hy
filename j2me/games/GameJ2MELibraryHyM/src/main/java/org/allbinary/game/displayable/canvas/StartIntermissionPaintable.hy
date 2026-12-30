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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.InitUpdatePaintable [InitUpdatePaintable])
(defclass [java_inherited_overloads] StartIntermissionPaintable [#* (java_bases InitUpdatePaintable UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "fontDebugFactory" None))
    (. (vars self) (setdefault "basicSetColorUtil" None))
    (. (vars self) (setdefault "gameCanvas" None))
    (. (vars self) (setdefault "stringArray" None))
    (. (vars self) (setdefault "fontSize" 0))
    (. (vars self) (setdefault "font" None))
    (. (vars self) (setdefault "lastWidth" None))
    (. (vars self) (setdefault "updateMyFontProcessor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "basicColor" None))
    (. (vars self) (setdefault "color" 0))
    (. (vars self) (setdefault "lineYOffsetArray" None))
    (. (vars self) (setdefault "hasChanged" False))
    (. (vars self) (setdefault "anchor" 0))
    (. (vars self) (setdefault "fontHeightP" 0))
    (. (vars self) (setdefault "BEGIN_LEVEL" None))
    (. (vars self) (setdefault "EMPTY_STRING" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.color.BasicColorSetUtil [BasicColorSetUtil])
    (import org.allbinary.graphics.font.FontDebugFactory [FontDebugFactory])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.fontDebugFactory (FontDebugFactory.getInstance))
    (setv self.basicSetColorUtil (BasicColorSetUtil.getInstance))
    (when (not-in "gameCanvas" (vars self))
      (setv self.gameCanvas None))
    (when (not-in "stringArray" (vars self))
      (setv self.stringArray None))
    (when (not-in "fontSize" (vars self))
      (setv self.fontSize 0))
    (when (not-in "font" (vars self))
      (setv self.font None))
    (when (not-in "lastWidth" (vars self))
      (setv self.lastWidth None))
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (setv self.basicColor (. (BasicColorFactory.getInstance) BLACK))
    (when (not-in "color" (vars self))
      (setv self.color 0))
    (setv self.lineYOffsetArray (. (NullUtil.getInstance) NULL_INT_ARRAY))
    (setv self.hasChanged True)
    (setv self.anchor Anchor.TOP_LEFT)
    (when (not-in "fontHeightP" (vars self))
      (setv self.fontHeightP 0))
    (setv self.BEGIN_LEVEL "Begin Level ")
    (setv self.EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas gameCanvas #^ (get list str) stringArray #^ BasicColor basicColor #^ Font font]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.gameCanvas gameCanvas)
    (setv self.stringArray stringArray)
    (setv self.lastWidth (* [0] (len self.stringArray)))
    (self.setBasicColorP basicColor)
    (setv self.color (int basicColor))
    (setv self.fontSize (font.getSize))
    (setv self.font font)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.fontHeightP (font.getHeight))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (self.myFontProcessor.process graphics)
    (setv existingFont (graphics.getFont))
    (self.fontDebugFactory.setFont self.font graphics)
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (self.basicSetColorUtil.setBasicColorP3 graphics self.basicColor self.color)
    (setv beginWidth 0)
    (for [index (range (if (and (<= (setx _jw (- (len self.lineYOffsetArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (when self.hasChanged
        (self.lastWidth.__setitem__ index (>> (. (graphics.getFont) (stringWidth (get self.stringArray index))) 1)))
      (setv beginWidth (get self.lastWidth index))
      (graphics.drawString (get self.stringArray index) (- (displayInfo.getLastHalfWidth) beginWidth) (- (displayInfo.getLastHalfHeight) (get self.lineYOffsetArray index)) self.anchor))
    (setv self.hasChanged False)
    (self.fontDebugFactory.setFont existingFont graphics)
    None)
  (defn update [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv level (. (self.gameCanvas.getLayerManager) (getGameInfo) (getCurrentLevel)))
    (self.stringArray.__setitem__ 0 (str (. (StringMaker) (append self.BEGIN_LEVEL) (appendint level))))
    (for [index (range (if (and (<= (setx _jw (- (len self.stringArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 1 1) (- 1))]
      (setv (get self.stringArray index) self.EMPTY_STRING))
    None)
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor)))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.FontDebugFactory import FontDebugFactory
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil

