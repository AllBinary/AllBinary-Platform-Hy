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
; package org.allbinary.media.graphics.geography.pathfinding
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GeographicPathFinderBase []
  (setv #^ GeographicPathFinderBase NULL_GEOGRAPHIC_PATH_FINDER_BASE None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn searchTotalPath [self #^ BasicArrayList startPathFindingNodeList #^ BasicArrayList endPathFindingNodeList #^ int totalPaths]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn searchTotalPathN [self #^ BasicArrayList startPathFindingNodeList #^ BasicArrayList endPathFindingNodeList #^ int totalPaths #^ MultipassState multipassState]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError))))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASE []
  (return (GeographicPathFinderBase)))

(lazy_static GeographicPathFinderBase "NULL_GEOGRAPHIC_PATH_FINDER_BASE" _GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASE)

