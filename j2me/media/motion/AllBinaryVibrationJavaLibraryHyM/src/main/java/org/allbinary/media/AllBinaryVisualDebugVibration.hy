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
; package org.allbinary.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.media.AllBinaryVibrationME [AllBinaryVibrationME])
(defclass [java_inherited_overloads] AllBinaryVisualDebugVibration [#* (java_bases AllBinaryVibrationME UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "displayInfoSingleton" None))
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "VIBRATING" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "anchor" 0))
    (. (vars self) (setdefault "width" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv self.timeDelayHelper (TimeDelayHelper 2147483647))
    (setv self.VIBRATING "Vibrating")
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (setv self.anchor Anchor.TOP_LEFT)
    (when (not-in "width" (vars self))
      (setv self.width 0))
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
    (setv self.width (font.stringWidth self.VIBRATING))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn vibrate [self #^ int duration #^ int type_ #^ int volume]
    (setv self.timeDelayHelper.delay duration)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (when (java_predicate self.timeDelayHelper "isTimeTNT")
      (setv self.timeDelayHelper.delay 2147483647)
      (self.myFontProcessor.process graphics)
      (graphics.drawString self.VIBRATING (- (self.displayInfoSingleton.getLastHalfWidth) (>> (int self.width) (& (int 1) 31))) 0 self.anchor))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

