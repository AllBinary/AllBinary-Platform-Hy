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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.media.graphics.geography.pathfinding.PathGeneratorInterface [PathGeneratorInterface])
(defclass StaticPathGenerator [PathGeneratorInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    None)
  (defn __init__ [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (__class__._init_fields self)
    (PreLogUtil.put "Using Static Path Finding" self (. (CommonStrings.getInstance) CONSTRUCTOR))
    None)
  (defn init [self #^ object geographicMapInterface #^ int totalPaths]
    None)
  (defn getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList [self #^ BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory #^ BasicArrayList pathList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv list_ (BasicArrayListD))
    (setv size (pathList.size))
    (setv basicGeographicMapCellPosition None)
    (setv geographicMapCellPosition None)
    (for [index (range 0 size)]
      (setv basicGeographicMapCellPosition (pathList.get index))
      (setv geographicMapCellPosition (geographicMapCellPositionFactory.getAt (basicGeographicMapCellPosition.getColumn) (basicGeographicMapCellPosition.getRow)))
      (list_.add geographicMapCellPosition))
    (return list_))
  (defn createList [self #^ BasicGeographicMap geographicMapInterface #^ GeographicMapCellHistory geographicMapCellHistory #^ PathFindingInfo pathFindingInfo #^ int totalPaths]
    (import org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory [PathCacheFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.media.graphics.geography.map.PathData [PathData])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (setv pathCacheFactory (PathCacheFactory.getInstance))
      (setv mapIdInteger (. (geographicMapInterface.getAllBinaryTiledLayer) (getDataId)))
      (setv list_ (pathCacheFactory.getOrCreate mapIdInteger))
      (when (is list_ (self.basicArrayListUtil.getImmutableInstance))
        (setv list_ (BasicArrayListD))
        (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
        (setv geographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
        (setv id (if (and (<= (setx _jw (+ (. (PathData.getInstance) OFFSET) (int mapIdInteger))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv basicList (pathCacheFactory.getOrCreate (smallIntegerSingletonFactory.getAt id)))
        (setv size (basicList.size))
        (setv pathList None)
        (for [index (range 0 size)]
          (setv pathList (self.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList geographicMapCellPositionFactory (basicList.get index)))
          (list_.add pathList))
        (pathCacheFactory.add mapIdInteger list_)
        (pathCacheFactory.remove (smallIntegerSingletonFactory.getAt id)))
      (self.logUtil.putF (str (. (StringMaker) (append "Using Cached Path(s): ") (append (. (StringUtil.getInstance) (toString list_))))) self commonStrings.GET_INSTANCE)
      (return list_)
      (except [e Exception]
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)
        (return (BasicArrayListD))))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.PathData import PathData
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil

