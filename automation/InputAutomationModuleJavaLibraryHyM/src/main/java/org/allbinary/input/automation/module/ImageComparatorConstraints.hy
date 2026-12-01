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
; package org.allbinary.input.automation.module
(import __future__ [annotations])
(import org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface [ImageComparatorConstraintsInterface])
(defclass ImageComparatorConstraints [ImageComparatorConstraintsInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "avoidVector" (vars self))
      (setv self.avoidVector None))
    (when (not-in "maxNonMatchingPixelDeltas" (vars self))
      (setv self.maxNonMatchingPixelDeltas 0))
    (when (not-in "doImageComparisonEveryNthFrame" (vars self))
      (setv self.doImageComparisonEveryNthFrame 0))
    None)
  (defn __init__ [self doImageComparisonEveryNthFrame]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.doImageComparisonEveryNthFrame doImageComparisonEveryNthFrame)
    (self.setAvoidVector (BasicArrayListD))
    None)
  (defn getAvoidVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.avoidVector))
  (defn isColorAllowed [self frame point color]
    (import org.allbinary.graphics.GPoint [GPoint])
    (raise (RuntimeError)))
  (defn isCollisionWithAvoidRectangles_j1_1 [self rectangle]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.collision.RectangleCollisionUtil [RectangleCollisionUtil])
    (setv isCollsionWithAvoidRectangles False)
    (setv avoidVector (self.getAvoidVector))
    (setv size (avoidVector.size))
    (for [index (range 0 size)]
      (setv avoidRectangle (avoidVector.get index))
      (when (RectangleCollisionUtil.isCollision avoidRectangle rectangle)
        (setv isCollsionWithAvoidRectangles True)))
    (return isCollsionWithAvoidRectangles))
  (defn isCollisionWithAvoidRectangles_j1_2 [self point]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.collision.RectangleCollisionUtil [RectangleCollisionUtil])
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv isCollsionWithAvoidRectangles False)
    (setv avoidVector (self.getAvoidVector))
    (setv size (avoidVector.size))
    (for [index (range 0 size)]
      (setv avoidRectangle (avoidVector.get index))
      (when (RectangleCollisionUtil.isCollision avoidRectangle point)
        (setv isCollsionWithAvoidRectangles True)
        (break)))
    (return isCollsionWithAvoidRectangles))
  (defn isCollisionWithAvoidRectangles [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Rectangle")))))
      (return ((. (get __class__.__dict__ "isCollisionWithAvoidRectangles_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "isCollisionWithAvoidRectangles_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "isCollisionWithAvoidRectangles_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (isCollisionWithAvoidRectangles #* args))))
  (defn setAvoidVector [self avoidVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.avoidVector avoidVector)
    None)
  (defn getMaxNonMatchingPixelDeltas [self]
    (return self.maxNonMatchingPixelDeltas))
  (defn setMaxNonMatchingPixelDeltas [self maxNonMatchingPixelDeltas]
    (setv self.maxNonMatchingPixelDeltas maxNonMatchingPixelDeltas)
    None)
  (defn isFrameAllowed [self frame]
    (setv remainder (% (+ frame 1) self.doImageComparisonEveryNthFrame))
    (self.logUtil.putF (+ " Frame: " (str frame) " remainder: " (str remainder) " this.doImageComparisonEveryNthFrame: " (str self.doImageComparisonEveryNthFrame)) self "isCollisionWithAvoidRectangles")
    (if (= remainder 0)
      (return True)
      (return False))
    None)
  (defn isImageValid [self bufferedImage]
    (raise (RuntimeError)))
  (defn log [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv avoidVector (self.getAvoidVector))
    (setv size (avoidVector.size))
    (for [index (range 0 size)]
      (setv avoidRectangle (avoidVector.get index))
      (self.logUtil.putF (+ "Avoid Rectangle: " (str avoidRectangle)) self "log"))
    None))

; from java.awt.Color import Color
; from java.awt.Rectangle import Rectangle
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.collision.RectangleCollisionUtil import RectangleCollisionUtil
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

