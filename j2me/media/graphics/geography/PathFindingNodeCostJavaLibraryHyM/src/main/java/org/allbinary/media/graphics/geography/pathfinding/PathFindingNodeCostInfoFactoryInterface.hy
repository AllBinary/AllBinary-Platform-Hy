;
; AllBinary Open License Version 1
; Copyright (c) 2006 AllBinary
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
; package org.allbinary.media.graphics.geography.pathfinding
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBaseInterface [PathFindingNodeCostInfoFactoryBaseInterface])
; Java interface
(defclass [java_inherited_overloads] PathFindingNodeCostInfoFactoryInterface [PathFindingNodeCostInfoFactoryBaseInterface]
  (defn getInstance_j4 [self #^ GeographicMapCellPosition comingFromGeographicMapCellPosition #^ GeographicMapCellPosition geographicMapCellPosition #^ long costFromStart #^ long costToEnd]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (NotImplementedError)))
  (defn getInstance_j2 [self #^ GeographicMapCellPosition comingFromGeographicMapCellPosition #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (NotImplementedError)))
  (defn getInstance [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args))))
  (defn getTotalCost [self #^ GeographicMapCellPosition comingFromGeographicMapCellPosition #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (NotImplementedError))))

; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition

