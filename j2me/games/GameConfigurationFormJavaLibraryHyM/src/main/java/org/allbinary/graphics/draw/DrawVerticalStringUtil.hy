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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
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
  (defn updateMeasurement [self #^ Graphics graphics #^ str string]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.animation.text.TextAnimation [TextAnimation])
    (import org.allbinary.graphics.opengles.OpenGLFeatureUtil [OpenGLFeatureUtil])
    (setv openGLFeatureUtil (OpenGLFeatureUtil.getInstance))
    (setv font (graphics.getFont))
    (setv self.charHeight (font.getHeight))
    (setv self.offsetY 0)
    (setv isExact (not (java_predicate TextAnimation "isFontTextureOffset")))
    (cond
      isExact
        None
      (java_predicate J2MEUtil "isHTML")
        (setv self.charHeight (if (<= self.charHeight 2147483646) (+ self.charHeight 1) (- self.charHeight 4294967295)))
      (java_predicate openGLFeatureUtil "isAnyThreed")
        (do
          (setv self.charHeight (if (<= self.charHeight 2147483645) (+ self.charHeight 2) (- self.charHeight 4294967294)))
          (if (java_predicate AndroidUtil "isAndroid")
            None
            (setv self.offsetY (if (and (<= (setx _jw (+ 2 (java_idiv (if (and (<= (setx _jw (* self.charHeight 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 3))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))))
    (setv size (len string))
    (setv aChar "\x00")
    (setv offsetXArray (* [0] size))
    (for [index (range (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv aChar (get string index))
      (cond
        isExact
          (setv (get offsetXArray index) (>> (- (font.charWidth aChar)) 1))
        (java_predicate openGLFeatureUtil "isAnyThreed")
          (setv (get offsetXArray index) (java_divide (font.charWidth aChar) 2))))
    (setv self.offsetXArray offsetXArray)
    None)
  (defn paintVerticle [self #^ Graphics graphics #^ str string #^ int x #^ int y #^ int anchor]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv size (len string))
    (setv aChar "\x00")
    (for [index (range (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv aChar (get string index))
      (graphics.drawChar aChar (if (and (<= (setx _jw (+ x (get self.offsetXArray index))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y (* self.charHeight index) self.offsetY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) anchor))
    None)
  (defn drawCenterString [self #^ Graphics graphics #^ str string #^ int offset #^ int length #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv width (>> (. (graphics.getFont) (substringWidth string offset length)) 1))
    (try
      (graphics.drawSubstring string offset length (if (and (<= (setx _jw (- x width)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) y self.anchor)
      (except [e Exception]
        (PreLogUtil.put (str (. (StringMaker) (append "Exception: stringLength: ") (appendint (len string)) (append " offset: ") (appendint offset) (append " currentLength: ") (appendint length))) self "drawCenterString")))
    None)
  (defn drawCenterStrings [self #^ Graphics graphics #^ (get list str) stringArray #^ int maxWidth #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv extraLines 0)
    (for [index (range 0 (len stringArray))]
      (setv string (get stringArray index))
      (when (!= string self.EMPTY_STRING)
        (setv width (. (graphics.getFont) (stringWidth string)))
        (setv minTotalLines 1)
        (when (> width maxWidth)
          (setv minTotalLines (if (and (<= (setx _jw (+ (java_idiv width maxWidth) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (setv linePortion (java_idiv (len string) minTotalLines))
        (setv offset 0)
        (setv currentLength linePortion)
        (setv size (len string))
        (while (< offset size)
          (when (> (if (and (<= (setx _jw (+ offset currentLength)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) size)
            (setv currentLength (if (and (<= (setx _jw (- size offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
          (when (!= (if (and (<= (setx _jw (+ offset currentLength)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) size)
            (while (and (> currentLength 0) (!= (get (get stringArray index) (if (and (<= (setx _jw (+ offset currentLength)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) " "))
              (setv currentLength (if (!= currentLength (- 2147483648)) (- currentLength 1) 2147483647)))
            (when (<= currentLength 4)
              (setv currentLength linePortion)))
          (self.drawCenterString graphics string offset currentLength x (if (and (<= (setx _jw (+ y (* (+ index (if (< extraLines 1073741823) (- (setx extraLines (+ extraLines 1)) 1) (if (!= extraLines 2147483647) (- (setx extraLines (+ extraLines 1)) 1) (+ (setx extraLines (- 2147483648)) 4294967295)))) self.charHeight))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv offset (if (and (<= (setx _jw (+ offset currentLength)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv currentLength linePortion))
        (setv extraLines (if (!= extraLines (- 2147483648)) (- extraLines 1) 2147483647))))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.animation.text.TextAnimation import TextAnimation
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.opengles.OpenGLFeatureUtil import OpenGLFeatureUtil
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _DrawVerticalStringUtil_instance []
  (return (DrawVerticalStringUtil)))

(lazy_static DrawVerticalStringUtil "instance" _DrawVerticalStringUtil_instance)

