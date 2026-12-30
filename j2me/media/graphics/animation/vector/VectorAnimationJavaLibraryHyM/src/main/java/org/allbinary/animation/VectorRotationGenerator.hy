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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass VectorRotationGenerator []
  (setv #^ VectorRotationGenerator instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.vectorAnimationUtil (VectorAnimationUtil.getInstance))
    (setv self.angleFactory (AngleFactory.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return VectorRotationGenerator.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j1 [self #^ VectorInfo vectorRotationInfo]
    (import org.allbinary.vector.VectorInfo [VectorInfo])
    (return (self.getInstanceFrames (vectorRotationInfo.getWidth) (vectorRotationInfo.getHeight) (vectorRotationInfo.getPoints) (vectorRotationInfo.getTotalFrames))))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args))))
  (defn getInstanceFrames [self #^ int width #^ int height #^ (get list (get list int)) points #^ int frames]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (try
      (setv totalAngle self.angleFactory.TOTAL_ANGLE)
      (setv angleIncrement (java_idiv totalAngle frames))
      (setv pointsBasicArrayList (BasicArrayListS (java_idiv totalAngle angleIncrement)))
      (setv pointBasicArrayList (BasicArrayListS (len points)))
      (setv pointFactory (PointFactory.getInstance))
      (setv size (len points))
      (for [index (range 0 size)]
        (pointBasicArrayList.add (pointFactory.createXY (get (get points index) 0) (get (get points index) 1))))
      (setv index 0)
      (while (< index totalAngle)
        (pointsBasicArrayList.add (self.getListAtAngle width height pointBasicArrayList (self.angleFactory.getAt index)))
        (setv index (if (and (<= (setx _jw (+ index angleIncrement)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (setv newPoints (self.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame pointsBasicArrayList (pointBasicArrayList.size)))
      (return newPoints)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)
        (return (. (NullUtil.getInstance) NULL_INT_ARRAY_ARRAY_ARRAY))))
    None)
  (defn getListAtAngle [self #^ int width #^ int height #^ BasicArrayList pointBasicArrayList #^ Angle angle]
    (import org.allbinary.graphics.pipeline.BasicGraphicsPipeline [BasicGraphicsPipeline])
    (import org.allbinary.math.Angle [Angle])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv graphicsPipe (BasicGraphicsPipeline pointBasicArrayList))
    (graphicsPipe.createMatrix)
    (graphicsPipe.translate (if (and (<= (setx _jw (>> (- (int width)) (& (int 1) 31))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (>> (- (int height)) (& (int 1) 31))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (graphicsPipe.rotateToAngle angle)
    (graphicsPipe.translate (>> (int width) (& (int 1) 31)) (>> (int height) (& (int 1) 31)))
    (return (graphicsPipe.getMatrix))))

; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.pipeline.BasicGraphicsPipeline import BasicGraphicsPipeline
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.math.Angle import Angle
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListS import BasicArrayListS
; from org.allbinary.vector.VectorInfo import VectorInfo
(import org.allbinary.animation.VectorAnimationUtil [VectorAnimationUtil])
(defn _VectorRotationGenerator_instance []
  (return (VectorRotationGenerator)))

(lazy_static VectorRotationGenerator "instance" _VectorRotationGenerator_instance)

