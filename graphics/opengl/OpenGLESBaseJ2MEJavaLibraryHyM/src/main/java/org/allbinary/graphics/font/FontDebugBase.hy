; Generated Code Do Not Modify
; package org.allbinary.graphics.font
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
;OpenGLESBaseJ2MEJavaLibrary
(defclass FontDebugBase []
  (setv #^ FontDebugBase instanceBase None)
  (defn _init_fields [self]
    (setv self.SET_FONT "setFont")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return FontDebugBase.instanceBase))
  (defn debugMetrics [self currentFont convertedTextSize displayMetrics stringBuffer]
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    None)
  (defn debugDpi [self densityDpi stringBuffer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    None)
  (defn debugDimension [self currentFont convertedTextSize longestDimensionTotalPixels stringBuffer]
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    None))

; from javax.microedition.lcdui.Font import Font
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _FontDebugBase_instanceBase []
  (return (FontDebugBase)))

(lazy_static FontDebugBase "instanceBase" _FontDebugBase_instanceBase)

