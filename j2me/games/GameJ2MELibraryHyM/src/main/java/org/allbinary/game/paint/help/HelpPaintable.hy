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
; package org.allbinary.game.paint.help
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] HelpPaintable [#* (java_bases Paintable UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "displayInfo" None))
    (. (vars self) (setdefault "updateMyFontProcessor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "anchor" 0))
    (. (vars self) (setdefault "title" None))
    (. (vars self) (setdefault "inputInfo" None))
    (. (vars self) (setdefault "basicColor" None))
    (. (vars self) (setdefault "titleBeginWidth" 0))
    (. (vars self) (setdefault "beginWidthArray" None))
    (. (vars self) (setdefault "charHeight" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.displayInfo (DisplayInfoSingleton.getInstance))
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (setv self.anchor Anchor.TOP_LEFT)
    (when (not-in "title" (vars self))
      (setv self.title None))
    (setv self.inputInfo (. (StringUtil.getInstance) (getArrayInstance)))
    (when (not-in "basicColor" (vars self))
      (setv self.basicColor None))
    (when (not-in "titleBeginWidth" (vars self))
      (setv self.titleBeginWidth 0))
    (setv self.beginWidthArray (. (NullUtil.getInstance) NULL_INT_ARRAY))
    (when (not-in "charHeight" (vars self))
      (setv self.charHeight 0))
    None)
  (defn __init__ [self title backgroundBasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.title title)
    (setv self.basicColor basicColor)
    None)
  (defn updateMeasurement [self graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.titleBeginWidth (>> (font.stringWidth self.title) 1))
    (setv self.charHeight (font.getHeight))
    (setv size (len self.inputInfo))
    (for [index (range 0 size)]
      (setv (get self.beginWidthArray index) (>> (font.stringWidth (get self.inputInfo index)) 1)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn setInputInfoP [self inputInfo]
    (setv self.inputInfo inputInfo)
    (setv self.beginWidthArray (* [0] (len self.inputInfo)))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (setv halfWidth (self.displayInfo.getLastHalfWidth))
    (graphics.setColor (int self.basicColor))
    (graphics.drawString self.title (- halfWidth self.titleBeginWidth) self.charHeight self.anchor)
    (setv size (len self.inputInfo))
    (for [index (range 0 size)]
      (graphics.drawString (get self.inputInfo index) (- halfWidth (get self.beginWidthArray index)) (* (+ index 3) self.charHeight) self.anchor))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil

