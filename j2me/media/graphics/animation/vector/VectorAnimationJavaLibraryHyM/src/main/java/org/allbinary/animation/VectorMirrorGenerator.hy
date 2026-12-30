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
(defclass VectorMirrorGenerator []
  (setv #^ VectorMirrorGenerator instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.vectorAnimationUtil (VectorAnimationUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return VectorMirrorGenerator.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j2_1 [self #^ (get list (get list (get list int))) points #^ int width]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (try
      (setv pointFactory (PointFactory.getInstance))
      (setv pointBasicArrayList None)
      (setv nextPoints None)
      (setv size2 0)
      (setv size (len points))
      (setv pointsBasicArrayList (BasicArrayListS size))
      (for [frame (range 0 size)]
        (setv nextPoints (get points frame))
        (setv size2 (len nextPoints))
        (setv pointBasicArrayList (BasicArrayListS size2))
        (for [index (range 0 size2)]
          (pointBasicArrayList.add (pointFactory.createXY (get (get nextPoints index) 0) (get (get nextPoints index) 1))))
        (pointsBasicArrayList.add pointBasicArrayList))
      (for [index (range 0 (len points))]
        (pointsBasicArrayList.add ((if (= (. (type self) __name__) "VectorMirrorGenerator") (getattr self "getInstance_j2_2" self.getInstance) self.getInstance) (get pointsBasicArrayList.objectArray index) width)))
      (setv newPoints (self.vectorAnimationUtil.toAnimationArrayFromListOfPointList pointsBasicArrayList))
      (return newPoints)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)
        (return (. (NullUtil.getInstance) NULL_INT_ARRAY_ARRAY_ARRAY))))
    None)
  (defn getInstance_j2_2 [self #^ BasicArrayList pointBasicArrayList #^ int width]
    (import org.allbinary.graphics.pipeline.BasicGraphicsPipeline [BasicGraphicsPipeline])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv graphicsPipe (BasicGraphicsPipeline pointBasicArrayList))
    (graphicsPipe.createMatrix)
    (graphicsPipe.mirror width)
    (return (graphicsPipe.getMatrix)))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (when (and (= (len args) 2) True (or (is (get args 0) None) (isinstance (get args 0) list)) (isinstance (get args 1) int) (not (isinstance (get args 1) bool)))
      (return ((. (get __class__.__dict__ "getInstance_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "getInstance_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.pipeline.BasicGraphicsPipeline import BasicGraphicsPipeline
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListS import BasicArrayListS
(import org.allbinary.animation.VectorAnimationUtil [VectorAnimationUtil])
(defn _VectorMirrorGenerator_instance []
  (return (VectorMirrorGenerator)))

(lazy_static VectorMirrorGenerator "instance" _VectorMirrorGenerator_instance)

