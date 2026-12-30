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
; package org.allbinary.animation.text
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.text.TextAnimation [TextAnimation])
(import org.allbinary.animation.text.TextInterface [TextInterface])
(defclass [java_inherited_overloads] CustomTextAnimation [#* (java_bases TextAnimation TextInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "fontDebugFactory" None))
    (. (vars self) (setdefault "fontSize" 0))
    (. (vars self) (setdefault "font" None))
    (. (vars self) (setdefault "lastText" None))
    (. (vars self) (setdefault "hasChanged" False))
    (. (vars self) (setdefault "textWidth" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.font.FontDebugFactory [FontDebugFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.fontDebugFactory (FontDebugFactory.getInstance))
    (when (not-in "fontSize" (vars self))
      (setv self.fontSize 0))
    (when (not-in "font" (vars self))
      (setv self.font None))
    (setv self.lastText (. (StringUtil.getInstance) INIT_STRING))
    (setv self.hasChanged True)
    (when (not-in "textWidth" (vars self))
      (setv self.textWidth 0))
    None)
  (defn __init__ [self #^ str text #^ int fontSize #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ text animationBehavior))
    (__class__._init_fields self)
    (setv self.fontSize fontSize)
    (setv self.font (Font.getFont Font.FACE_SYSTEM Font.STYLE_PLAIN fontSize))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (setv existingFont (graphics.getFont))
    (self.fontDebugFactory.setFont self.font graphics)
    (java_super_call (super) "paintXYNoUpdate" graphics x y)
    (self.fontDebugFactory.setFont existingFont graphics)
    None)
  (defn setScale [self #^ float scaleX #^ float scaleY]
    (import javax.microedition.lcdui.Font [Font])
    (when (!= scaleX scaleY)
      (raise (RuntimeError)))
    (setv self.hasChanged True)
    (setv self.font (Font.getFont Font.FACE_SYSTEM Font.STYLE_PLAIN (java_d2i (* (float self.fontSize) scaleX))))
    None)
  (defn setTextWithOnMeasure [self #^ str text #^ TextChangeListener textChangeListener]
    (java_super_call (super) "setTextWithOnMeasure" text textChangeListener)
    None)
  (defn setText [self #^ str text]
    (when (!= self.lastText text)
      (setv self.hasChanged True)
      (setv self.lastText text)
      (java_super_call (super) "setText" text))
    None)
  (defn getText [self]
    (return self.lastText))
  (defn getWidth [self]
    (when self.hasChanged
      (setv self.textWidth (self.font.stringWidth (get self.textArrayP 0)))
      (setv self.hasChanged False))
    (return self.textWidth))
  (defn getFontHeight [self]
    (return (self.font.getHeight))))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.font.FontDebugFactory import FontDebugFactory
; from org.allbinary.logic.string.StringUtil import StringUtil

