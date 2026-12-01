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
(import org.allbinary.input.motion.button.TouchButton [TouchButton])
(defclass [java_inherited_overloads] FullTouchButton [TouchButton]
  (defn [staticmethod] createButton [touchButtonInput touchButtonResource rawRectangle cellPosition xBorder yBorder]
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (return (FullTouchButton touchButtonInput (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get touchButtonResource.RESOURCE) (getInstance 0)) (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get touchButtonResource.HINT) (getInstance 0)) rawRectangle cellPosition xBorder yBorder)))
  (defn __init__ [self touchButtonInput animationInterface hintAnimationInterface rawRectangle cellPosition xBorder yBorder]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (. (super) (__init__ touchButtonInput animationInterface hintAnimationInterface rawRectangle cellPosition xBorder yBorder))
    None)
  (defn updateRectangle [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (try
      (setv pointFactory (PointFactory.getInstance))
      (setv x (* (self.rawRectangle.getWidth) (self.cellPositionP.getColumn)))
      (setv y (* (self.rawRectangle.getHeight) (self.cellPositionP.getRow)))
      (setv self.rectangleP (Rectangle (pointFactory.createXY x y) (+ (self.rawRectangle.getWidth) (* 2 self.xBorder)) (+ (self.rawRectangle.getHeight) (* 2 self.yBorder))))
      (setv point (self.rectangleP.getPoint))
      (setv self.animationX (+ (point.getX) self.xBorder))
      (setv self.animationY (+ (point.getY) self.yBorder))
      (setv self.hintAnimationY (>> (- self.animationY (self.rectangleP.getHeight)) 1))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "updateRectangle" e)))
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle

