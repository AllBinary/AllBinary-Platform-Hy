; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
(defclass [java_inherited_overloads] ABCustomImageItem [ABCustomItem]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "yOffset" 0))
    None)
  (defn _init_fields [self]
    (setv self.yOffset 0)
    None)
  (defn __init__ [self label image layout altText basicColor yOffset]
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

