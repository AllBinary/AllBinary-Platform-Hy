; Generated Code Do Not Modify
; package org.allbinary.graphics.font
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
;OpenGLNoneOther2JavaLibrary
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
  (defn debugMetrics [self #^ Font currentFont #^ float convertedTextSize #^ object displayMetrics #^ StringMaker stringBuffer]
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    None)
  (defn debugDpi [self #^ int densityDpi #^ StringMaker stringBuffer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    None)
  (defn debugDimension [self #^ Font currentFont #^ float convertedTextSize #^ int longestDimensionTotalPixels #^ StringMaker stringBuffer]
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    None))

; from javax.microedition.lcdui.Font import Font
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _FontDebugBase_instanceBase []
  (return (FontDebugBase)))

(lazy_static FontDebugBase "instanceBase" _FontDebugBase_instanceBase)

