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
; package org.allbinary.graphics.pipeline
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BasicGraphicsPipeline []
  (defn _init_fields [self]
    (import org.allbinary.math.NoDecimalTrigTable [NoDecimalTrigTable])
    (when (not-in "pointBasicArrayList" (vars self))
      (setv self.pointBasicArrayList None))
    (setv self.noDecimalTrigTable (NoDecimalTrigTable.getInstance))
    None)
  (defn __init__ [self #^ BasicArrayList points]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.pointBasicArrayList points)
    None)
  (defn setInitMatrix [self #^ BasicArrayList points]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.pointBasicArrayList points)
    None)
  (defn createMatrix [self]
    None)
  (defn translate [self #^ int x #^ int y]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv newBasicArrayList (BasicArrayListD))
    (setv size (self.pointBasicArrayList.size))
    (setv pointFactory (PointFactory.getInstance))
    (setv secondPoint None)
    (for [index (range 0 size)]
      (setv secondPoint (get self.pointBasicArrayList.objectArray index))
      (if (!= (secondPoint.getX) 1000)
        (newBasicArrayList.add (pointFactory.createXY (+ (secondPoint.getX) x) (+ (secondPoint.getY) y)))
        (newBasicArrayList.add secondPoint)))
    (setv self.pointBasicArrayList newBasicArrayList)
    None)
  (defn rotateToAngle [self #^ Angle angle]
    (import org.allbinary.math.Angle [Angle])
    (self.rotate (int (angle.getValue)))
    None)
  (defn rotate [self #^ int angle]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv newBasicArrayList (BasicArrayListD))
    (setv secondPoint None)
    (setv y 0)
    (setv secondX 0)
    (setv secondY 0)
    (setv point None)
    (setv pointFactory (PointFactory.getInstance))
    (setv size (self.pointBasicArrayList.size))
    (setv sin 0)
    (setv cos 0)
    (for [index (range 0 size)]
      (setv secondPoint (get self.pointBasicArrayList.objectArray index))
      (if (!= (secondPoint.getX) 1000)
        (do
          (setv sin (self.noDecimalTrigTable.sin angle))
          (setv cos (self.noDecimalTrigTable.cos angle))
          (setv y (* (secondPoint.getY) sin))
          (setv secondX (- (* (secondPoint.getX) cos) y))
          (setv secondY (+ (* (secondPoint.getX) sin) (* (secondPoint.getY) cos)))
          (setv point (pointFactory.createXY (java_idiv (if (and (<= (setx _jw secondX) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 10000) (java_idiv (if (and (<= (setx _jw secondY) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 10000)))
          (newBasicArrayList.add point))
        (newBasicArrayList.add secondPoint)))
    (setv self.pointBasicArrayList newBasicArrayList)
    None)
  (defn mirror [self #^ int width]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv pointFactory (PointFactory.getInstance))
    (setv halfWidth (>> (int width) (& (int 1) 31)))
    (setv newBasicArrayList (BasicArrayListD))
    (setv secondPoint None)
    (setv newX 0)
    (setv point None)
    (setv size (self.pointBasicArrayList.size))
    (for [index (range 0 size)]
      (setv secondPoint (get self.pointBasicArrayList.objectArray index))
      (if (!= (secondPoint.getX) 1000)
        (do
          (setv newX 0)
          (if (> (secondPoint.getX) halfWidth)
            (setv newX (- halfWidth (- (secondPoint.getX) halfWidth)))
            (setv newX (+ halfWidth (- halfWidth (secondPoint.getX)))))
          (setv point (pointFactory.createXY newX (secondPoint.getY)))
          (newBasicArrayList.add point))
        (newBasicArrayList.add secondPoint)))
    (setv self.pointBasicArrayList newBasicArrayList)
    None)
  (defn getMatrix [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.pointBasicArrayList)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.math.Angle import Angle
; from org.allbinary.math.NoDecimalTrigTable import NoDecimalTrigTable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

