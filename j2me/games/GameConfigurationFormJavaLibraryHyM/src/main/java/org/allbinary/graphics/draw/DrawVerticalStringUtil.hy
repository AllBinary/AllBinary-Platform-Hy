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
; package org.allbinary.graphics.draw
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DrawVerticalStringUtil []
  (setv #^ DrawVerticalStringUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.anchor Anchor.TOP_LEFT)
    (when (not-in "charHeight" (vars self))
      (setv self.charHeight 0))
    (when (not-in "offsetY" (vars self))
      (setv self.offsetY 0))
    (setv self.offsetXArray (. (NullUtil.getInstance) NULL_INT_ARRAY))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return DrawVerticalStringUtil.instance))
  (defn updateMeasurement [self graphics string]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.graphics.opengles.OpenGLFeatureUtil [OpenGLFeatureUtil])
    (setv openGLFeatureUtil (OpenGLFeatureUtil.getInstance))
    (setv font (graphics.getFont))
    (setv self.charHeight (font.getHeight))
    (setv self.offsetY 0)
    (cond
      (java_predicate J2MEUtil "isHTML")
        (+= self.charHeight 1)
      (java_predicate openGLFeatureUtil "isAnyThreed")
        (do
          (+= self.charHeight 2)
          (if (java_predicate AndroidUtil "isAndroid")
            None
            (setv self.offsetY (+ 2 (int (/ (* self.charHeight 2) 3)))))))
    (setv size (len string))
    (setv aChar "\x00")
    (setv offsetXArray (* [0] size))
    (for [index (range (- size 1) (- 0 1) (- 1))]
      (setv aChar (get string index))
      (when (java_predicate openGLFeatureUtil "isAnyThreed")
        (setv (get offsetXArray index) (java_divide (font.charWidth aChar) 2))))
    (setv self.offsetXArray offsetXArray)
    None)
  (defn paintVerticle [self graphics string x y anchor]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv size (len string))
    (setv aChar "\x00")
    (for [index (range (- size 1) (- 0 1) (- 1))]
      (setv aChar (get string index))
      (graphics.drawChar aChar (+ x (get self.offsetXArray index)) (+ y (* self.charHeight index) self.offsetY) anchor))
    None)
  (defn drawCenterString [self graphics string offset length x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv width (>> (. (graphics.getFont) (substringWidth string offset length)) 1))
    (try
      (graphics.drawSubstring string offset length (- x width) y self.anchor)
      (except [e Exception]
        (PreLogUtil.put (str (. (StringMaker) (append "Exception: stringLength: ") (appendint (len string)) (append " offset: ") (appendint offset) (append " currentLength: ") (appendint length))) self "drawCenterString")))
    None)
  (defn drawCenterStrings [self graphics stringArray maxWidth x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv extraLines 0)
    (for [index (range 0 (len stringArray))]
      (setv string (get stringArray index))
      (when (!= string self.EMPTY_STRING)
        (setv width (. (graphics.getFont) (stringWidth string)))
        (setv minTotalLines 1)
        (when (> width maxWidth)
          (setv minTotalLines (+ (int (/ width maxWidth)) 1)))
        (setv linePortion (int (/ (len string) minTotalLines)))
        (setv offset 0)
        (setv currentLength linePortion)
        (setv size (len string))
        (while (< offset size)
          (when (> (+ offset currentLength) size)
            (setv currentLength (- size offset)))
          (when (!= (+ offset currentLength) size)
            (while (and (> currentLength 0) (!= (. (get stringArray index) (charAt (+ offset currentLength))) " "))
              (-= currentLength 1))
            (when (<= currentLength 4)
              (setv currentLength linePortion)))
          (self.drawCenterString graphics string offset currentLength x (+ y (* (+ index (- (setx extraLines (+ extraLines 1)) 1)) self.charHeight)))
          (setv offset (+ offset currentLength))
          (setv currentLength linePortion))
        (-= extraLines 1)))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.opengles.OpenGLFeatureUtil import OpenGLFeatureUtil
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _DrawVerticalStringUtil_instance []
  (return (DrawVerticalStringUtil)))

(lazy_static DrawVerticalStringUtil "instance" _DrawVerticalStringUtil_instance)

