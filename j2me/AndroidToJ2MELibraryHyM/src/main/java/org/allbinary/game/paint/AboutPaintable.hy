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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.Paintable [Paintable])
;AndroidToJ2ME
(defclass [java_inherited_overloads] AboutPaintable [#* (java_bases Paintable UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "displayInfoSingleton" None))
    (. (vars self) (setdefault "ABOUT" None))
    (. (vars self) (setdefault "info" None))
    (. (vars self) (setdefault "developers" None))
    (. (vars self) (setdefault "paintableArray" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "charHeight" 0))
    (. (vars self) (setdefault "aboutBeginWidth" 0))
    (. (vars self) (setdefault "infoBeginWidth" None))
    (. (vars self) (setdefault "developersBeginWidth" None))
    (. (vars self) (setdefault "anchor" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv self.ABOUT (. (CanvasStrings.getInstance) ABOUT))
    (when (not-in "info" (vars self))
      (setv self.info None))
    (when (not-in "developers" (vars self))
      (setv self.developers None))
    (setv self.paintableArray [self])
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (when (not-in "charHeight" (vars self))
      (setv self.charHeight 0))
    (when (not-in "aboutBeginWidth" (vars self))
      (setv self.aboutBeginWidth 0))
    (when (not-in "infoBeginWidth" (vars self))
      (setv self.infoBeginWidth None))
    (when (not-in "developersBeginWidth" (vars self))
      (setv self.developersBeginWidth None))
    (setv self.anchor Anchor.TOP_LEFT)
    None)
  (defn [staticmethod] getInstance [info developers]
    (return (AboutPaintable info developers)))
  (defn __init__ [self info developers]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.info info)
    (setv self.infoBeginWidth (* [0] (len self.info)))
    (setv self.developers developers)
    (setv self.developersBeginWidth (* [0] (len self.developers)))
    None)
  (defn updateMeasurement [self graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.charHeight (font.getHeight))
    (setv self.aboutBeginWidth (>> (font.stringWidth self.ABOUT) 1))
    (setv infoSize (len self.info))
    (for [index (range 0 infoSize)]
      (setv (get self.infoBeginWidth index) (>> (font.stringWidth (get self.info index)) 1)))
    (setv size (len self.developers))
    (for [index (range 0 size)]
      (setv (get self.developersBeginWidth index) (>> (font.stringWidth (get self.developers index)) 1)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn getPaintableArrayInstance [self]
    (return self.paintableArray))
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (setv halfWidth (self.displayInfoSingleton.getLastHalfWidth))
    (graphics.drawString self.ABOUT (- halfWidth self.aboutBeginWidth) (* 2 self.charHeight) self.anchor)
    (setv infoSize (len self.info))
    (for [index (range 0 infoSize)]
      (graphics.drawString (get self.info index) (- halfWidth (get self.infoBeginWidth index)) (* (+ 4 index) self.charHeight) self.anchor))
    (setv size (len self.developers))
    (for [index (range 0 size)]
      (graphics.drawString (get self.developers index) (- halfWidth (get self.developersBeginWidth index)) (* (+ 5 infoSize index) self.charHeight) self.anchor))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor

