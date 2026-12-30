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
(import org.allbinary.game.paint.ColorFillBasePaintable [ColorFillBasePaintable])
(defclass [java_inherited_overloads] ColorFillPaintable [ColorFillBasePaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "displayInfoSingleton" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    None)
  (defn __init__ [self #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ basicColor))
    (__class__._init_fields self)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.setColor self.colorP)
    (graphics.fillRect 0 0 (self.displayInfoSingleton.getLastWidth) (self.displayInfoSingleton.getLastHeight))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton

