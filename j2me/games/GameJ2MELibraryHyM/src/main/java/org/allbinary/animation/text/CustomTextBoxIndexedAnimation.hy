; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(import org.allbinary.game.input.event.RawKeyEventListener [RawKeyEventListener])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.animation.text.TextInterface [TextInterface])
(defclass [java_inherited_overloads] CustomTextBoxIndexedAnimation [#* (java_bases IndexedAnimation RawKeyEventListener UpdateMyFontInterface TextInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "customTextBox" None))
    (. (vars self) (setdefault "lastText" None))
    (. (vars self) (setdefault "hasChanged" False))
    (. (vars self) (setdefault "textChangeListener" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (not-in "customTextBox" (vars self))
      (setv self.customTextBox None))
    (setv self.lastText (. (StringUtil.getInstance) INIT_STRING))
    (setv self.hasChanged True)
    (setv self.textChangeListener (TextChangeListener.getInstance))
    None)
  (defn __init__ [self customTextBox]
    (__class__._java_defaults self)
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.graphics.form.item.CustomTextBox [CustomTextBox])
    (. (super) (__init__ (AnimationBehavior.getInstance)))
    (__class__._init_fields self)
    (setv self.customTextBox customTextBox)
    None)
  (defn setBasicColorP [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (self.customTextBox.getTextFieldItem) (setForegroundBasicColorP basicColor))
    None)
  (defn setBackgroundBasicColorP [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (self.customTextBox.getTextFieldItem) (setBackgroundBasicColorP basicColor))
    None)
  (defn setTextWithOnMeasure [self text textChangeListener]
    (self.setText text)
    (setv self.textChangeListener textChangeListener)
    None)
  (defn updateMeasurement [self graphics]
    (import org.allbinary.animation.text.TextChangeListener [TextChangeListener])
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv font (graphics.getFont))
    (self.textChangeListener.onMeasure)
    (setv self.textChangeListener (TextChangeListener.getInstance))
    None)
  (defn setText [self text]
    (when (!= self.lastText text)
      (setv self.hasChanged True)
      (setv self.lastText text)
      (. (self.customTextBox.getTextFieldItem) (setString text)))
    None)
  (defn getText [self]
    (return (. (self.customTextBox.getTextFieldItem) (getString))))
  (defn onEventRaw [self keyCode deviceId repeated]
    (self.customTextBox.onEventRaw keyCode deviceId repeated)
    None)
  (defn getFontHeight [self]
    (return (. (self.customTextBox.getTextFieldItem) (getFontHeight))))
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.customTextBox.paintXY graphics x y)
    None)
  (defn paintThreedXYZ [self graphics x y z]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getWidth [self]
    (return (java_super_call (super) "getWidth"))))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.form.item.CustomTextBox import CustomTextBox
; from org.allbinary.logic.string.StringUtil import StringUtil
(import org.allbinary.animation.text.TextChangeListener [TextChangeListener])

