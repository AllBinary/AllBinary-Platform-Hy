; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
(defclass [java_inherited_overloads] CustomCustomItem [#* (java_bases ABCustomItem UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "updateMyFontProcessor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn __init__ [self #^ str label #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ label backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor

