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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import org.allbinary.animation.vector.CircleAnimation [CircleAnimation])
(defclass [java_inherited_overloads] AdjustedCircleAnimation [CircleAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "xAdjustment" 0))
    (. (vars self) (setdefault "yAdjustment" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "xAdjustment" (vars self))
      (setv self.xAdjustment 0))
    (when (not-in "yAdjustment" (vars self))
      (setv self.yAdjustment 0))
    None)
  (defn [staticmethod] createAnimation [width height xAdjustment yAdjustment basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv adjustedCircleAnimation (AdjustedCircleAnimation width height basicColor))
    (adjustedCircleAnimation.initXY xAdjustment yAdjustment)
    (return adjustedCircleAnimation))
  (defn [staticmethod] createW [width height innerWidth basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv adjustedCircleAnimation (AdjustedCircleAnimation width height basicColor))
    (adjustedCircleAnimation.init innerWidth)
    (return adjustedCircleAnimation))
  (defn __init__ [self width height basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ width height basicColor))
    (__class__._init_fields self)
    None)
  (defn initXY [self xAdjustment yAdjustment]
    (setv self.xAdjustment xAdjustment)
    (setv self.yAdjustment yAdjustment)
    None)
  (defn init [self innerWidth]
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (if (java_predicate AndroidUtil "isAndroid")
      (do
        (setv widthPortion (int (/ (* (int (/ innerWidth 3)) 10) 7)))
        (setv self.xAdjustment (- (- (>> self.width 1)) widthPortion))
        (setv self.yAdjustment self.xAdjustment))
      (do
        (setv self.xAdjustment (- (- (>> self.width 1)) innerWidth))
        (setv self.yAdjustment self.xAdjustment)))
    None)
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.basicSetColorUtil.setBasicColorP3 graphics (self.getBasicColorP) (self.getColor))
    (graphics.drawArc (+ x self.xAdjustment) (+ y self.yAdjustment) self.width self.height 0 self.TOTAL_ANGLE)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.graphics.color.BasicColor import BasicColor

