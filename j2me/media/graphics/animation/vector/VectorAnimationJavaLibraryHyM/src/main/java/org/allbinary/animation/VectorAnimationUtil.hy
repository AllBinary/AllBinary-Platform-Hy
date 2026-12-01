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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass VectorAnimationUtil []
  (setv #^ VectorAnimationUtil instance None)
  (defn [staticmethod] getInstance []
    (return VectorAnimationUtil.instance))
  (defn __init__ [self]
    None)
  (defn toAnimationArrayFromListOfPointListWithPointsPerFrame [self vector pointsPerFrame]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (vector.size))
    (setv points (lfor _ (range size) (lfor _ (range pointsPerFrame) (* [0] 2))))
    (setv nextBasicArrayList None)
    (setv framePoints None)
    (for [index (range 0 size)]
      (setv nextBasicArrayList (get vector.objectArray index))
      (setv framePoints (self.toFrameArrayFromPointBasicArrayList nextBasicArrayList))
      (for [pointIndex (range 0 (len framePoints))]
        (setv (get (get (get points index) pointIndex) 0) (get (get framePoints pointIndex) 0))
        (setv (get (get (get points index) pointIndex) 1) (get (get framePoints pointIndex) 1))))
    (return points))
  (defn toAnimationArrayFromListOfPointList [self vector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (vector.size))
    (setv points (lfor _ (range size) (lfor _ (range 0) (* [0] 0))))
    (setv nextBasicArrayList None)
    (setv framePoints None)
    (for [index (range 0 size)]
      (setv nextBasicArrayList (get vector.objectArray index))
      (setv framePoints (self.toFrameArrayFromPointBasicArrayList nextBasicArrayList))
      (setv (get points index) (lfor _ (range (len framePoints)) (* [0] 2)))
      (for [pointIndex (range 0 (len framePoints))]
        (setv (get (get (get points index) pointIndex) 0) (get (get framePoints pointIndex) 0))
        (setv (get (get (get points index) pointIndex) 1) (get (get framePoints pointIndex) 1))))
    (return points))
  (defn toFrameArrayFromPointBasicArrayList [self list_]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv points (lfor _ (range (list_.size)) (* [0] 2)))
    (setv size (list_.size))
    (for [index (range 0 size)]
      (setv nextPoint (get list_.objectArray index))
      (setv (get (get points index) 0) (nextPoint.getX))
      (setv (get (get points index) 1) (nextPoint.getY)))
    (return points)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _VectorAnimationUtil_instance []
  (return (VectorAnimationUtil)))

(lazy_static VectorAnimationUtil "instance" _VectorAnimationUtil_instance)

