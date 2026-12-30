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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface [OpenGLSurfaceChangedInterface])
(import org.allbinary.animation.AnimationInterface [AnimationInterface])
(defclass Animation [#* (java_bases AnimationInterface OpenGLSurfaceChangedInterface)]
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.color.BasicColorSetUtil [BasicColorSetUtil])
    (setv self.basicSetColorUtil (BasicColorSetUtil.getInstance))
    (setv self.basicColor (. (BasicColorFactory.getInstance) WHITE))
    (when (not-in "colorP" (vars self))
      (setv self.colorP 0))
    (setv self.changeBasicColorP (. (BasicColorFactory.getInstance) NULL_COLOR))
    (when (not-in "changeColorP" (vars self))
      (setv self.changeColorP 0))
    (when (not-in "alphaP" (vars self))
      (setv self.alphaP 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setAlpha [self #^ int alpha]
    (setv self.alphaP alpha)
    None)
  (defn nextFrame [self]
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.basicSetColorUtil.setBasicColorP3 graphics (self.getBasicColorP) (self.getColor))
    None)
  (defn paintThreedXYZ [self #^ Graphics graphics #^ int x #^ int y #^ int z]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn isThreed [self]
    (return False))
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor))
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    (setv self.colorP (int self.basicColor))
    None)
  (defn setBackgroundBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn getChangeBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.changeBasicColorP))
  (defn changeBasicColor [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.changeBasicColorP basicColor)
    (setv self.changeColorP (int self.changeBasicColorP))
    None)
  (defn getChangeColor [self]
    (return self.changeColorP))
  (defn getColor [self]
    (return self.colorP))
  (defn setScale [self #^ float scaleX #^ float scaleY]
    None)
  (defn setMaxScale [self #^ float maxScaleX #^ float maxScaleY]
    None)
  (defn set [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    None)
  (defn setDx [self #^ int dx]
    None)
  (defn getDx [self]
    (return 0))
  (defn setDy [self #^ int dy]
    None)
  (defn getDy [self]
    (return 0)))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil

