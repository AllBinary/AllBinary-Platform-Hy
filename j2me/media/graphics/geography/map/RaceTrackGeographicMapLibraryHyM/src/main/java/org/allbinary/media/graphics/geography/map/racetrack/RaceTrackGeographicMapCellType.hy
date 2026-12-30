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
; package org.allbinary.media.graphics.geography.map.racetrack
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
(defclass [java_inherited_overloads] RaceTrackGeographicMapCellType [GeographicMapCellType]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "travelCost" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "travelCost" (vars self))
      (setv self.travelCost 0))
    None)
  (defn __init__ [self #^ str name #^ int type_ #^ int travelCost #^ int reset]
    (__class__._java_defaults self)
    (. (super) (__init__ type_ reset))
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.travelCost travelCost)
    None)
  (defn getTravelCost [self]
    (return self.travelCost)))

; from org.allbinary.string.CommonStrings import CommonStrings

