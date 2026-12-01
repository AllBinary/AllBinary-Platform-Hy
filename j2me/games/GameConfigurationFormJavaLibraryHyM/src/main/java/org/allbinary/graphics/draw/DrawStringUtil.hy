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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DrawStringUtil []
  (setv #^ DrawStringUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.anchor Anchor.TOP_LEFT)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return DrawStringUtil.instance))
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
  (defn drawCenterStrings [self graphics stringArray maxWidth charHeight x y]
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
          (self.drawCenterString graphics string offset currentLength x (+ y (* (+ index (- (setx extraLines (+ extraLines 1)) 1)) charHeight)))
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
(defn _DrawStringUtil_instance []
  (return (DrawStringUtil)))

(lazy_static DrawStringUtil "instance" _DrawStringUtil_instance)

