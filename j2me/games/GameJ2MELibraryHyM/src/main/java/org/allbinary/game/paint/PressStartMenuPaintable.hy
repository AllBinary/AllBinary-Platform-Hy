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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] PressStartMenuPaintable [#* (java_bases Paintable UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "displayInfo" None))
    (. (vars self) (setdefault "PRESS_START" None))
    (. (vars self) (setdefault "KEY_START" None))
    (. (vars self) (setdefault "MENU_START" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "startString" None))
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "flash" False))
    (. (vars self) (setdefault "anchor" 0))
    (. (vars self) (setdefault "beginWidth" 0))
    (. (vars self) (setdefault "line" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.displayInfo (DisplayInfoSingleton.getInstance))
    (setv self.PRESS_START "Press Screen To Start")
    (setv self.KEY_START "Press or Click F2 To Begin")
    (setv self.MENU_START "Press Start From The Menu To Begin")
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (setv self.startString (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.timeDelayHelper (TimeDelayHelper 1100))
    (when (not-in "flash" (vars self))
      (setv self.flash False))
    (setv self.anchor Anchor.TOP_LEFT)
    (when (not-in "beginWidth" (vars self))
      (setv self.beginWidth 0))
    (when (not-in "line" (vars self))
      (setv self.line 0))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.AppletUtil [AppletUtil])
    (import org.allbinary.input.motion.button.TouchScreenFactory [TouchScreenFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (cond
      (java_predicate (TouchScreenFactory.getInstance) "isTouch")
        (setv self.startString self.PRESS_START)
      (AppletUtil.isAppletLoader self)
        (setv self.startString self.KEY_START)
      True
        (setv self.startString self.MENU_START))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.beginWidth (>> (. (graphics.getFont) (stringWidth self.startString)) 1))
    (setv self.line (+ (* 4 (MyFontProcessor.defaultCharWidth font)) (>> (font.getHeight) 1)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (when (java_predicate self.timeDelayHelper "isTimeTNT")
      (if (java_predicate self "isFlash")
        (self.setFlash False)
        (self.setFlash True)))
    (when (java_predicate self "isFlash")
      (self.myFontProcessor.process graphics)
      (graphics.drawString self.startString (- (self.displayInfo.getLastHalfWidth) self.beginWidth) (- (self.displayInfo.getLastHeight) self.line) self.anchor))
    None)
  (defn setFlash [self #^ bool flash]
    (setv self.flash flash)
    None)
  (defn isFlash [self]
    (return self.flash)))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.AppletUtil import AppletUtil
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.input.motion.button.TouchScreenFactory import TouchScreenFactory
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

