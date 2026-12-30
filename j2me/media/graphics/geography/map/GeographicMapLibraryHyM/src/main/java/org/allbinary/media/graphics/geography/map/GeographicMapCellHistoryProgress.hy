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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgressBase [GeographicMapCellHistoryProgressBase])
(defclass [java_inherited_overloads] GeographicMapCellHistoryProgress [GeographicMapCellHistoryProgressBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "totalVisitedArray" None))
    (. (vars self) (setdefault "geographicMapCellHistoryArray" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.totalVisitedArray (. (NullUtil.getInstance) NULL_INT_ARRAY))
    (setv self.geographicMapCellHistoryArray GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY)
    None)
  (defn __init__ [self #^ (get list GeographicMapCellHistory) geographicMapCellHistoryArray]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.geographicMapCellHistoryArray geographicMapCellHistoryArray)
    (self.init)
    None)
  (defn init [self]
    (setv self.totalVisitedArray (* [0] (len self.geographicMapCellHistoryArray)))
    None)
  (defn isAnyProgress [self]
    (setv isProgressing False)
    (setv size (len self.geographicMapCellHistoryArray))
    (setv currentTotalVisited 0)
    (setv totalVisited 0)
    (for [index (range 0 size)]
      (setv totalVisited (. (get self.geographicMapCellHistoryArray index) (getTotalVisited)))
      (setv currentTotalVisited (get self.totalVisitedArray index))
      (when (< currentTotalVisited totalVisited)
        (setv isProgressing True)
        (setv (get self.totalVisitedArray index) totalVisited)))
    (return isProgressing)))

; from org.allbinary.logic.NullUtil import NullUtil
(import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])

