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
; package org.allbinary.media.image.comparison.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.image.comparison.motion.MotionRectangles [MotionRectangles])
(defclass [java_inherited_overloads] ConsolidateMotionRectangles [MotionRectangles]
  (setv #^ str NAME "consolidatedMotionRectangles_")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ MotionRectangles motionRectangles]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ ConsolidateMotionRectangles.NAME (motionRectangles.getImageComparisonResult)))
    (__class__._init_fields self)
    (setv vector (motionRectangles.getVector))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv motionRectangle (vector.get index))
      (vector.add (motionRectangle.clone)))
    (self.consolidateMotionRectangles)
    None)
  (defn consolidateMotionRectangles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (self.getVector))
    (self.logUtil.putF (+ "Start - Size Before: " (str (vector.size))) self "consolidateMotionRectangleConstraints")
    (setv removeVector (BasicArrayListD))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv motionRectangle (vector.get index))
      (setv i (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (while (< i (vector.size))
        (setv motionRectangle2 (vector.get i))
        (setv rectangle (motionRectangle.getRectangle))
        (setv rectangle2 (motionRectangle2.getRectangle))
        (setv x2 (+ rectangle.x rectangle.width))
        (setv y2 (+ rectangle.y rectangle.height))
        (setv rightX (+ rectangle2.x rectangle2.width))
        (setv bottomY (+ rectangle2.y rectangle2.height))
        (when (and (<= rectangle.x rectangle2.x) (<= rectangle.y rectangle2.y) (>= x2 rightX) (>= y2 bottomY))
          (removeVector.add motionRectangle2))
        (+= i 1)))
    (self.remove removeVector)
    None)
  (defn remove [self #^ BasicArrayList removeVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv vector (self.getVector))
    (setv size (removeVector.size))
    (for [index (range 0 size)]
      (vector.remove (removeVector.get index)))
    None))

; from java.awt.Rectangle import Rectangle
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

