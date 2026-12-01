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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(import org.allbinary.animation.VectorAnimationInterface [VectorAnimationInterface])
(defclass [java_inherited_overloads] VectorAnimation [#* (java_bases IndexedAnimation VectorAnimationInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "currentPoints" None))
    (. (vars self) (setdefault "circularIndexUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.currentPoints (. (NullUtil.getInstance) NULL_INT_ARRAY_ARRAY_ARRAY))
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance 0))
    None)
  (defn [staticmethod] createVectorAnimation [currentPoints2 basicColor animationBehavior]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv currentPoints (lfor _ (range 1) (lfor _ (range (len currentPoints2)) (* [0] 2))))
    (setv size (len currentPoints2))
    (for [index (range 0 size)]
      (setv (get (get (get currentPoints 0) index) 0) (get (get currentPoints2 index) 0))
      (setv (get (get (get currentPoints 0) index) 1) (get (get currentPoints2 index) 1)))
    (return (VectorAnimation currentPoints basicColor animationBehavior)))
  (defn __init__ [self currentPoints basicColor animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (self.setPoints currentPoints)
    (self.setBasicColorP basicColor)
    None)
  (defn setBasicColorP [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv changed False)
    (when (or (is (self.getBasicColorP) None) (!= (int (self.getBasicColorP)) (int basicColor)))
      (setv changed True))
    (java_super_call (super) "setBasicColorP" basicColor)
    (when changed
      (self.updateModifiers))
    None)
  (defn changeBasicColor [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv changed False)
    (when (or (is (self.getChangeBasicColor) None) (!= (int (self.getChangeBasicColor)) (int basicColor)))
      (setv changed True))
    (java_super_call (super) "changeBasicColor" basicColor)
    (when changed
      (self.updateModifiers))
    None)
  (defn setAlpha [self alpha]
    (setv changed False)
    (when (!= self.alphaP alpha)
      (setv changed True))
    (java_super_call (super) "setAlpha" alpha)
    (when changed
      (self.updateModifiers))
    None)
  (defn setScale [self scaleX scaleY]
    None)
  (defn setMaxScale [self maxScaleX maxScaleY]
    None)
  (defn updateModifiers [self]
    None)
  (defn getAnimationSize [self]
    (return (self.getSize)))
  (defn getSize [self]
    (return (len self.currentPoints)))
  (defn setSequence [self sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn nextFrame [self]
    (self.circularIndexUtil.next)
    None)
  (defn previousFrame [self]
    (self.circularIndexUtil.previous)
    None)
  (defn paintVectors [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (try
      (setv nextPointX 0)
      (setv nextPointY 0)
      (setv nextPoint None)
      (setv point None)
      (setv currentPointsFrame (get self.currentPoints (self.circularIndexUtil.getIndex)))
      (setv size (len currentPointsFrame))
      (setv index (- size 2))
      (while (>= (setx index (- index 1)) 0)
        (setv nextPoint (get currentPointsFrame index))
        (setv point (get currentPointsFrame (+ index 1)))
        (setv nextPointX (get nextPoint 0))
        (setv nextPointY (get nextPoint 1))
        (if (!= nextPointX 1000)
          (graphics.drawLine (+ (get point 0) x) (+ (get point 1) y) (+ nextPointX x) (+ nextPointY y))
          (-= index 1)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "paintVectors" e)))
    None)
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.basicSetColorUtil.setBasicColorP graphics self.basicColor)
    (self.paintVectors graphics x y)
    None)
  (defn getFrame [self]
    (return (self.circularIndexUtil.getIndex)))
  (defn setFrame [self index]
    (self.circularIndexUtil.setIndex index)
    None)
  (defn getPoints [self frame]
    (return (get self.currentPoints frame)))
  (defn setPoints [self currentPoints]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.currentPoints currentPoints)
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance (len currentPoints)))
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (java_super_call (super) "getBasicColorP"))))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

