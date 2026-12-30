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
; package org.allbinary.graphics.j2me.workarea.tools
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PointsUtil []
  (setv #^ PointsUtil instance None)
  (defn [staticmethod] getInstance []
    (return PointsUtil.instance))
  (defn doTransforms [self #^ BasicArrayList pointVector #^ float angle #^ GPoint fulcrumPoint]
    (import org.allbinary.animation.VectorRotationGenerator [VectorRotationGenerator])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (. (VectorRotationGenerator.getInstance) (getListAtAngle (fulcrumPoint.getX) (fulcrumPoint.getY) pointVector (. (AngleFactory.getInstance) (getAt (int angle))))))))

; from org.allbinary.animation.VectorRotationGenerator import VectorRotationGenerator
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _PointsUtil_instance []
  (return (PointsUtil)))

(lazy_static PointsUtil "instance" _PointsUtil_instance)

