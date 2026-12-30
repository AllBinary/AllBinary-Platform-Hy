; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
(defclass [java_inherited_overloads] ABCustomImageItem [ABCustomItem]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "yOffset" 0))
    None)
  (defn _init_fields [self]
    (setv self.yOffset 0)
    None)
  (defn __init__ [self #^ str label #^ Image image #^ int layout #^ str altText #^ BasicColor basicColor #^ int yOffset]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ label basicColor basicColor))
    (__class__._init_fields self)
    None)
  (defn getImage [self]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (return NullImage.NULL_IMAGE)))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.graphics.color.BasicColor import BasicColor

