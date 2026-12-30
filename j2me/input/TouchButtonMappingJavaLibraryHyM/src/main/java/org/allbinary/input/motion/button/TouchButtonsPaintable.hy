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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] TouchButtonsPaintable [Paintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "foregroundBasicColor" None))
    (. (vars self) (setdefault "foregroundColor" 0))
    (. (vars self) (setdefault "basicSetColorUtil" None))
    (. (vars self) (setdefault "touchButtonFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorSetUtil [BasicColorSetUtil])
    (when (not-in "foregroundBasicColor" (vars self))
      (setv self.foregroundBasicColor None))
    (when (not-in "foregroundColor" (vars self))
      (setv self.foregroundColor 0))
    (setv self.basicSetColorUtil (BasicColorSetUtil.getInstance))
    (setv self.touchButtonFactory (TouchButtonFactory.getInstance))
    None)
  (defn __init__ [self #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.foregroundBasicColor basicColor)
    (setv self.foregroundColor (int basicColor))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (self.touchButtonFactory.getList))
    (self.basicSetColorUtil.setBasicColorP3 graphics self.foregroundBasicColor self.foregroundColor)
    (setv touchButton None)
    (setv index (list_.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv touchButton (get list_.objectArray index))
      (touchButton.paint graphics))
    (setv index (list_.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv touchButton (get list_.objectArray index))
      (touchButton.paintHint graphics))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
(import org.allbinary.input.motion.button.TouchButtonFactory [TouchButtonFactory])

