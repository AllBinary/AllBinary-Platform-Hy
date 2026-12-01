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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.Animation [Animation])
(import org.allbinary.graphics.color.ColorCompositeInterface [ColorCompositeInterface])
(defclass [java_inherited_overloads] CircleAnimation [#* (java_bases Animation ColorCompositeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "TOTAL_ANGLE" 0))
    (. (vars self) (setdefault "width" 0))
    (. (vars self) (setdefault "height" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv self.TOTAL_ANGLE (int (. (AngleFactory.getInstance) TOTAL_ANGLE)))
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    None)
  (defn __init__ [self width height basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.width width)
    (setv self.height height)
    (self.setBasicColorP basicColor)
    None)
  (defn nextFrame [self]
    None)
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.basicSetColorUtil.setBasicColorP3 graphics (self.getBasicColorP) (self.getColor))
    (graphics.drawArc x y self.width self.height 0 self.TOTAL_ANGLE)
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (java_super_call (super) "getBasicColorP")))
  (defn setBasicColorP [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (java_super_call (super) "setBasicColorP" basicColor)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.math.AngleFactory import AngleFactory

