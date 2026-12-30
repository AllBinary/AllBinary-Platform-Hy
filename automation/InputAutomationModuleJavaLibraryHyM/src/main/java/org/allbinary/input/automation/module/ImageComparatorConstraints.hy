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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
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
  (defn __init__ [self #^ int doImageComparisonEveryNthFrame]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.doImageComparisonEveryNthFrame doImageComparisonEveryNthFrame)
    (self.setAvoidVector (BasicArrayListD))
    None)
  (defn getAvoidVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.avoidVector))
  (defn isColorAllowed [self #^ int frame #^ GPoint point #^ Color color]
    (import org.allbinary.graphics.GPoint [GPoint])
    (raise (RuntimeError)))
  (defn isCollisionWithAvoidRectangles_j1_1 [self #^ Rectangle rectangle]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.collision.RectangleCollisionUtil [RectangleCollisionUtil])
    (setv isCollsionWithAvoidRectangles False)
    (setv avoidVector (self.getAvoidVector))
    (setv size (avoidVector.size))
    (for [index (range 0 size)]
      (setv avoidRectangle (avoidVector.get index))
      (when ((getattr RectangleCollisionUtil "isCollision_j2_2" RectangleCollisionUtil.isCollision) avoidRectangle rectangle)
        (setv isCollsionWithAvoidRectangles True)))
    (return isCollsionWithAvoidRectangles))
  (defn isCollisionWithAvoidRectangles_j1_2 [self #^ GPoint point]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.collision.RectangleCollisionUtil [RectangleCollisionUtil])
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv isCollsionWithAvoidRectangles False)
    (setv avoidVector (self.getAvoidVector))
    (setv size (avoidVector.size))
    (for [index (range 0 size)]
      (setv avoidRectangle (avoidVector.get index))
      (when ((getattr RectangleCollisionUtil "isCollision_j2_1" RectangleCollisionUtil.isCollision) avoidRectangle point)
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
  (defn setAvoidVector [self #^ BasicArrayList avoidVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.avoidVector avoidVector)
    None)
  (defn getMaxNonMatchingPixelDeltas [self]
    (return self.maxNonMatchingPixelDeltas))
  (defn setMaxNonMatchingPixelDeltas [self #^ int maxNonMatchingPixelDeltas]
    (setv self.maxNonMatchingPixelDeltas maxNonMatchingPixelDeltas)
    None)
  (defn isFrameAllowed [self #^ int frame]
    (setv remainder (java_irem (if (and (<= (setx _jw (+ frame 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.doImageComparisonEveryNthFrame))
    (self.logUtil.putF (+ " Frame: " (str frame) " remainder: " (str remainder) " this.doImageComparisonEveryNthFrame: " (str self.doImageComparisonEveryNthFrame)) self "isCollisionWithAvoidRectangles")
    (if (= remainder 0)
      (return True)
      (return False))
    None)
  (defn isImageValid [self #^ BufferedImage bufferedImage]
    (raise (RuntimeError)))
  (defn log [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv avoidVector (self.getAvoidVector))
    (setv size (avoidVector.size))
    (for [index (range 0 size)]
      (setv avoidRectangle (avoidVector.get index))
      (self.logUtil.putF (+ "Avoid Rectangle: " (java_str avoidRectangle)) self "log"))
    None))

; from java.awt.Color import Color
; from java.awt.Rectangle import Rectangle
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.collision.RectangleCollisionUtil import RectangleCollisionUtil
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

