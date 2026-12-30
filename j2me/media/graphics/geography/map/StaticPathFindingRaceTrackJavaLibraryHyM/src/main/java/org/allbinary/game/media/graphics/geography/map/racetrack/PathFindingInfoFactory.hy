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
; package org.allbinary.game.media.graphics.geography.map.racetrack
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory [BasePathFindingInfoFactory])
(defclass [java_inherited_overloads] PathFindingInfoFactory [BasePathFindingInfoFactory]
  (setv #^ PathFindingInfoFactory instance None)
  (defn [staticmethod] getInstance []
    (return PathFindingInfoFactory.instance))
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn getInstancePathFindingInfo [self #^ BasicGeographicMap geographicMapInterface #^ (get list (get list int)) graphArray]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory [RaceTrackRoadsGeographicMapCellHistoryFactory])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase [PathFindingNodeCostInfoFactoryBase])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (setv commonStrings (CommonStrings.getInstance))
    (PreLogUtil.put commonStrings.START self commonStrings.GET_INSTANCE)
    (setv pathFindingInfo (PathFindingInfo (PathFindingNodeCostInfoFactoryBase) (BasicArrayListS 1) (BasicArrayListS 1)))
    (. (RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance) (init))
    (self.init geographicMapInterface pathFindingInfo graphArray)
    (return pathFindingInfo)))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory import RaceTrackRoadsGeographicMapCellHistoryFactory
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo import PathFindingInfo
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase import PathFindingNodeCostInfoFactoryBase
; from org.allbinary.util.BasicArrayListS import BasicArrayListS
(defn _PathFindingInfoFactory_instance []
  (return (PathFindingInfoFactory)))

(lazy_static PathFindingInfoFactory "instance" _PathFindingInfoFactory_instance)

