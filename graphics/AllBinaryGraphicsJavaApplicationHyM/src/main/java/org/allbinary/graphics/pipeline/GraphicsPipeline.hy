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
(import math)
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.pipeline.BasicGraphicsPipeline [BasicGraphicsPipeline])
(defclass [java_inherited_overloads] GraphicsPipeline [BasicGraphicsPipeline]
  (defn __init__ [self #^ BasicArrayList points]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ points))
    None)
  (defn rotateTheta [self #^ float aTheta]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv newVector (BasicArrayListD))
    (setv size (self.pointBasicArrayList.size))
    (for [index (range 0 size)]
      (setv secondPoint (self.pointBasicArrayList.get index))
      (setv secondX (- (* (secondPoint.getX) (math.cos aTheta)) (* (secondPoint.getY) (math.sin aTheta))))
      (setv secondY (+ (* (secondPoint.getX) (math.sin aTheta)) (* (secondPoint.getY) (math.cos aTheta))))
      (setv point (. (PointFactory.getInstance) (createXY (java_d2i secondX) (java_d2i secondY))))
      (newVector.add point))
    (setv self.pointBasicArrayList newVector)
    None))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

