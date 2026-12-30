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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass VectorExplosionGenerator []
  (setv #^ VectorExplosionGenerator instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.pipeline.RandomRotationFactory [RandomRotationFactory])
    (setv self.RANDOM (VectorExplosionType))
    (setv self.ROTATION (VectorExplosionType))
    (setv self.vectorAnimationUtil (VectorAnimationUtil.getInstance))
    (setv self.randomRotationFactory (RandomRotationFactory.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return VectorExplosionGenerator.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn createList [self #^ BasicArrayList list_ #^ int howMuch #^ VectorExplosionType type_]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv point None)
    (setv size (list_.size))
    (setv points (lfor _ (range size) (* [0] 2)))
    (for [index (range 0 size)]
      (setv point (get list_.objectArray index))
      (. (get points index) (__setitem__ 0 (point.getX)))
      (. (get points index) (__setitem__ 1 (point.getY))))
    (return (self.createListFromPoints list_ points howMuch type_)))
  (defn getInstance_j3 [self #^ (get list (get list int)) points #^ int howMuch #^ VectorExplosionType type_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv pointsBasicArrayList (self.getInstanceStartFrame points howMuch type_ True))
    (setv tempBasicArrayList (get pointsBasicArrayList.objectArray 0))
    (setv newPoints (self.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame pointsBasicArrayList (tempBasicArrayList.size)))
    (return newPoints))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args))))
  (defn getInstanceStartFrame [self #^ (get list (get list int)) points #^ int howMuch #^ VectorExplosionType type_ #^ bool startFrame]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (try
      (setv pointsBasicArrayList (BasicArrayListS howMuch))
      (pointsBasicArrayList.add (self.createPointsBasicArrayList points))
      (setv frameIndex 0)
      (setv tempBasicArrayList None)
      (setv pointBasicArrayList None)
      (while (< frameIndex howMuch)
        (setv tempBasicArrayList (get pointsBasicArrayList.objectArray frameIndex))
        (setv pointBasicArrayList (self.createListFromPoints tempBasicArrayList points howMuch type_))
        (pointsBasicArrayList.add pointBasicArrayList)
        (setv frameIndex (if (!= frameIndex 2147483647) (+ frameIndex 1) (- 2147483648))))
      (when (not startFrame)
        (pointsBasicArrayList.removeAt 0))
      (return pointsBasicArrayList)
      (except [e Exception]
        (raise e)))
    None)
  (defn createListFromPoints [self #^ BasicArrayList tempBasicArrayList #^ (get list (get list int)) points #^ int howMuch #^ VectorExplosionType type_]
    (import org.allbinary.graphics.pipeline.RandomTranslation [RandomTranslation])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv index 0)
    (setv pointBasicArrayList (BasicArrayListD))
    (setv sectionBasicArrayList None)
    (while (< index (len points))
      (setv sectionBasicArrayList (BasicArrayListD))
      (while (!= (get (get points index) 0) 1000)
        (sectionBasicArrayList.add (get tempBasicArrayList.objectArray index))
        (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648)))
        (when (>= index (len points))
          (break)))
      (setv sectionBasicArrayList (RandomTranslation.getInstance sectionBasicArrayList howMuch))
      (when (is type_ self.ROTATION)
        (setv sectionBasicArrayList (self.randomRotationFactory.getInstanceList sectionBasicArrayList howMuch)))
      (setv size (sectionBasicArrayList.size))
      (for [index2 (range 0 size)]
        (pointBasicArrayList.add (get sectionBasicArrayList.objectArray index2)))
      (cond
        (>= index (len points))
          (break)
        (= (get (get points index) 0) 1000)
          (do
            (pointBasicArrayList.add (get tempBasicArrayList.objectArray index))
            (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))))
    (return pointBasicArrayList))
  (defn createPointsBasicArrayList [self #^ (get list (get list int)) points]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (when (= (len points) 0)
      (raise (Exception "Not Points Provided")))
    (setv firstPointBasicArrayList (BasicArrayListS (len points)))
    (setv pointFactory (PointFactory.getInstance))
    (for [index (range 0 (len points))]
      (firstPointBasicArrayList.add (pointFactory.createXY (get (get points index) 0) (get (get points index) 1))))
    (return firstPointBasicArrayList)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.pipeline.RandomRotationFactory import RandomRotationFactory
; from org.allbinary.graphics.pipeline.RandomTranslation import RandomTranslation
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListS import BasicArrayListS
(import org.allbinary.animation.VectorExplosionType [VectorExplosionType])
(import org.allbinary.animation.VectorAnimationUtil [VectorAnimationUtil])
(defn _VectorExplosionGenerator_instance []
  (return (VectorExplosionGenerator)))

(lazy_static VectorExplosionGenerator "instance" _VectorExplosionGenerator_instance)

