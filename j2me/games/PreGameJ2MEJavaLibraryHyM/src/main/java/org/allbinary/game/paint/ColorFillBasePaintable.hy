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
; package org.allbinary.game.paint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.color.ColorCompositeInterface [ColorCompositeInterface])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] ColorFillBasePaintable [#* (java_bases Paintable ColorCompositeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicColor" None))
    (. (vars self) (setdefault "colorP" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (setv self.basicColor (. (BasicColorFactory.getInstance) WHITE))
    (when (not-in "colorP" (vars self))
      (setv self.colorP 0))
    None)
  (defn __init__ [self #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setBasicColorP basicColor)
    None)
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    (self.setColor (int (self.getBasicColorP)))
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor))
  (defn getColor [self]
    (return self.colorP))
  (defn setColor [self #^ int color]
    (setv self.colorP color)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory

