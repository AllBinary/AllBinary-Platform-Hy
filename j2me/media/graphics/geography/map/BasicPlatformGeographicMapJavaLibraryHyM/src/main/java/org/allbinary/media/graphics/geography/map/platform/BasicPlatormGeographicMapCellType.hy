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
; package org.allbinary.media.graphics.geography.map.platform
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BasicPlatormGeographicMapCellType []
  (defn _init_fields [self]
    (when (not-in "types" (vars self))
      (setv self.types None))
    None)
  (defn [staticmethod] createType [#^ int type_]
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (setv types (BasicArrayListS 1))
    (types.add (. (SmallIntegerSingletonFactory.getInstance) (getAt type_)))
    (setv basicPlatormGeographicMapCellType (BasicPlatormGeographicMapCellType types))
    (return basicPlatormGeographicMapCellType))
  (defn __init__ [self #^ BasicArrayList types]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv size (types.size))
    (setv typeArray (* [0] size))
    (setv typeAsInteger None)
    (setv type_ 0)
    (for [index (range 0 size)]
      (setv typeAsInteger (types.get index))
      (setv type_ (int typeAsInteger))
      (GeographicMapCellType type_ 0)
      (setv (get typeArray index) type_))
    (setv self.types typeArray)
    None)
  (defn isType [self #^ GeographicMapCellType type_]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (return (self.hasType (type_.getType))))
  (defn hasType [self #^ int type_]
    (setv size (len self.types))
    (for [index (range 0 size)]
      (when (= (get self.types index) type_)
        (return True)))
    (return False)))

; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListS import BasicArrayListS

