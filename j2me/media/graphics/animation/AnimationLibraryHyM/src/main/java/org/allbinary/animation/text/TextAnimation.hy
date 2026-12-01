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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(defclass [java_inherited_overloads] TextAnimation [#* (java_bases IndexedAnimation UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "updateMyFontProcessor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "textArrayP" None))
    (. (vars self) (setdefault "anchor" 0))
    (. (vars self) (setdefault "fontHeight" 0))
    (. (vars self) (setdefault "offsetY" 0))
    (. (vars self) (setdefault "textChangeListener" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (setv self.textArrayP (. (StringUtil.getInstance) ONE_EMPTY_STRING_ARRAY))
    (setv self.anchor Anchor.TOP_LEFT)
    (setv self.fontHeight 0)
    (setv self.offsetY 0)
    (setv self.textChangeListener (TextChangeListener.getInstance))
    None)
  (defn __init__ [self text animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (self.setText text)
    None)
  (defn updateMeasurement [self graphics]
    (import org.allbinary.animation.text.TextChangeListener [TextChangeListener])
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (import org.allbinary.graphics.threed.SWTJOGLProcessor [SWTJOGLProcessor])
    (setv font (graphics.getFont))
    (setv self.fontHeight (font.getHeight))
    (setv adjustedFontHeight (int (* (- (float self.fontHeight)) 2.00)))
    (setv self.offsetY (if (java_predicate (SWTJOGLProcessor.getInstance) "isJOGL") adjustedFontHeight 0))
    (self.textChangeListener.onMeasure)
    (setv self.textChangeListener (TextChangeListener.getInstance))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn nextFrame [self]
    None)
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (self.paintXYNoUpdate graphics x y)
    None)
  (defn paintXYNoUpdate [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.basicSetColorUtil.setBasicColorP3 graphics (self.getBasicColorP) (self.getColor))
    (setv size (len self.textArrayP))
    (for [index (range 0 size)]
      (graphics.drawString (get self.textArrayP index) x (+ y self.offsetY (* index self.fontHeight)) self.anchor))
    None)
  (defn setTextWithOnMeasure [self text textChangeListener]
    (self.setText text)
    (setv self.textChangeListener textChangeListener)
    None)
  (defn setText [self text]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv list_ (BasicArrayListD))
    (when (> (len text) 0)
      (setv index 0)
      (setv startIndex 0)
      (setv endIndex 0)
      (while (>= index 0)
        (setv startIndex index)
        (setv index (text.find "\n" startIndex))
        (setv endIndex index)
        (when (< index 0)
          (setv endIndex (len text)))
        (list_.add (cut text startIndex endIndex None))
        (when (< index 0)
          (break))
        (+= index 1)))
    (if (> (list_.size) 0)
      (do
        (setv textArray (* [None] (list_.size)))
        (setv size (list_.size))
        (for [index (range 0 size)]
          (setv (get textArray index) (list_.get index)))
        (setv self.textArrayP textArray))
      (setv self.textArrayP (. (StringUtil.getInstance) ONE_EMPTY_STRING_ARRAY)))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn getTextArray [self]
    (return self.textArrayP))
  (defn getFontHeight [self]
    (return self.fontHeight)))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.graphics.threed.SWTJOGLProcessor import SWTJOGLProcessor
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(import org.allbinary.animation.text.TextChangeListener [TextChangeListener])

