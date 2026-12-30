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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] SWTBlackPaintable [Paintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicSetColorUtil" None))
    (. (vars self) (setdefault "BLACK" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.color.BasicColorSetUtil [BasicColorSetUtil])
    (setv self.basicSetColorUtil (BasicColorSetUtil.getInstance))
    (setv self.BLACK (. (BasicColorFactory.getInstance) BLACK))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.basicSetColorUtil.setBasicColorP graphics self.BLACK)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil

