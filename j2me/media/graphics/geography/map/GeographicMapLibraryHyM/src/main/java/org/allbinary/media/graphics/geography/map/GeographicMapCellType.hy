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
; package org.allbinary.media.graphics.geography.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GeographicMapCellType []
  (setv #^ (get list GeographicMapCellType) NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY (* [None] 0))
  (setv #^ GeographicMapCellType NULL_GEOGRAPHIC_MAP_CELL_TYPE None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "type_" (vars self))
      (setv self.type_ 0))
    None)
  (defn __init__ [self type_ reset]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
    (__class__._init_fields self)
    (setv self.type_ type_)
    (when (!= type_ (- 2147483648))
      (setv geographicMapCellTypeFactory (GeographicMapCellTypeFactory.getInstance))
      (setv geographicMapCellTypeArray (geographicMapCellTypeFactory.getGeographicMapCellTypeArray))
      (if (or (is (get geographicMapCellTypeArray type_) None) (= reset 1))
        (setv (get geographicMapCellTypeArray type_) self)
        (when (!= reset (- 1))
          (raise (RuntimeError)))))
    None)
  (defn getType [self]
    (return self.type_))
  (defn toString [self]
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (return (str (. (SmallIntegerSingletonFactory.getInstance) (getAt self.type_)))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
(defn _GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE []
  (return (GeographicMapCellType (- 2147483648) 0)))

(lazy_static GeographicMapCellType "NULL_GEOGRAPHIC_MAP_CELL_TYPE" _GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE)

