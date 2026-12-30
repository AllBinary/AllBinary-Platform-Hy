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
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RelativeRelationship []
  (setv #^ RelativeRelationship NULL_RELATIVE_RELATIONSHIP None)
  (defn _init_fields [self]
    (when (not-in "typesAllowedList" (vars self))
      (setv self.typesAllowedList None))
    (when (not-in "x" (vars self))
      (setv self.x 0))
    (when (not-in "y" (vars self))
      (setv self.y 0))
    (when (not-in "z" (vars self))
      (setv self.z 0))
    None)
  (defn __init__ [self #^ GPoint point #^ BasicArrayList typesAllowedList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.x (point.getX))
    (setv self.y (point.getY))
    (setv self.z (point.getZ))
    (setv self.typesAllowedList typesAllowedList)
    None)
  (defn getX [self]
    (return self.x))
  (defn getY [self]
    (return self.y))
  (defn getZ [self]
    (return self.z))
  (defn getTypesAllowedList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.typesAllowedList))
  (defn setTypesAllowedList [self #^ BasicArrayList typesAllowedList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.typesAllowedList typesAllowedList)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _RelativeRelationship_NULL_RELATIVE_RELATIONSHIP []
  (import org.allbinary.graphics.PointFactory [PointFactory])
  (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
  (return (RelativeRelationship (. (PointFactory.getInstance) ZERO_ZERO) (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))))

(lazy_static RelativeRelationship "NULL_RELATIVE_RELATIONSHIP" _RelativeRelationship_NULL_RELATIVE_RELATIONSHIP)

