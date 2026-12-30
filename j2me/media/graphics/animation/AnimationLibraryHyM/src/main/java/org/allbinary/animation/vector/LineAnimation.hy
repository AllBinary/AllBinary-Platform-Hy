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
; package org.allbinary.animation.vector
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.Animation [Animation])
(import org.allbinary.graphics.color.ColorCompositeInterface [ColorCompositeInterface])
(import org.allbinary.layer.PositionInterface [PositionInterface])
(defclass [java_inherited_overloads] LineAnimation [#* (java_bases Animation ColorCompositeInterface PositionInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "newLine" None))
    (. (vars self) (setdefault "tempLine" None))
    (. (vars self) (setdefault "line" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.newLine (lfor _ (range 2) (* [0] 2)))
    (setv self.tempLine (. (NullUtil.getInstance) NULL_INT_ARRAY_ARRAY))
    (setv self.line (lfor _ (range 2) (* [0] 2)))
    None)
  (defn __init__ [self #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setBasicColorP basicColor)
    None)
  (defn init [self #^ int x #^ int y]
    (setv (get (get self.newLine 0) 0) x)
    (setv (get (get self.newLine 0) 1) y)
    (setv (get (get self.newLine 1) 0) x)
    (setv (get (get self.newLine 1) 1) y)
    (setv self.tempLine self.line)
    (setv self.line self.newLine)
    (setv self.newLine self.tempLine)
    None)
  (defn setPosition [self #^ int x #^ int y #^ int z]
    (setv (get (get self.newLine 0) 0) (get (get self.line 1) 0))
    (setv (get (get self.newLine 0) 1) (get (get self.line 1) 1))
    (setv (get (get self.newLine 1) 0) x)
    (setv (get (get self.newLine 1) 1) y)
    (setv self.tempLine self.line)
    (setv self.line self.newLine)
    (setv self.newLine self.tempLine)
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv currentLine self.line)
    (self.basicSetColorUtil.setBasicColorP3 graphics (self.getBasicColorP) (self.getColor))
    (graphics.drawLine (get (get currentLine 0) 0) (get (get currentLine 0) 1) (get (get currentLine 1) 0) (get (get currentLine 1) 1))
    None)
  (defn nextFrame [self]
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (java_super_call (super) "getBasicColorP")))
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (java_super_call (super) "setBasicColorP" basicColor)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.NullUtil import NullUtil

