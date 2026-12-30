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
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface [GeographicMapCellPositionFactoryInitVisitorInterface])
(defclass BasePathFindingInfoFactory []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self #^ BasicGeographicMap geographicMapInterface #^ PathFindingInfo pathFindingInfo #^ (get list (get list int)) mapArray]
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory [RaceTrackRoadsGeographicMapCellHistoryFactory])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (defclass RaceTrackGeographicMapCellPositionFactoryInitVisitor [GeographicMapCellPositionFactoryInitVisitorInterface]
      (defn _init_fields [self]
        (when (not-in "startLineId" (vars self))
          (setv self.startLineId 0))
        (when (not-in "finishLineId" (vars self))
          (setv self.finishLineId 0))
        (when (not-in "pathFindingInfoFactory" (vars self))
          (setv self.pathFindingInfoFactory None))
        (when (not-in "geographicMapInterface" (vars self))
          (setv self.geographicMapInterface None))
        (when (not-in "pathFindingInfo" (vars self))
          (setv self.pathFindingInfo None))
        (when (not-in "mapArray" (vars self))
          (setv self.mapArray None))
        None)
      (defn __init__ [self #^ BasePathFindingInfoFactory pathFindingInfoFactory #^ BasicGeographicMap geographicMapInterface #^ PathFindingInfo pathFindingInfo #^ (get list (get list int)) mapArray]
        (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
        (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
        (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
        (__class__._init_fields self)
        (setv self.pathFindingInfoFactory pathFindingInfoFactory)
        (setv self.geographicMapInterface geographicMapInterface)
        (setv self.pathFindingInfo pathFindingInfo)
        (setv self.mapArray mapArray)
        (setv raceTrackGeographicMapCellTypeFactory (geographicMapInterface.getGeographicMapCellTypeFactory))
        (setv self.startLineId (raceTrackGeographicMapCellTypeFactory.getStartType))
        (setv self.finishLineId (raceTrackGeographicMapCellTypeFactory.getEndType))
        None)
      (defn visit [self #^ AllBinaryTiledLayer tiledLayer #^ GeographicMapCellPosition cellPosition]
        (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory [RaceTrackRoadsGeographicMapCellHistoryFactory])
        (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
        (import org.allbinary.logic.string.StringMaker [StringMaker])
        (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
        (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
        (import org.allbinary.string.CommonSeps [CommonSeps])
        (setv row (cellPosition.getRow))
        (setv column (cellPosition.getColumn))
        (try
          (setv cellTypeId (get (get self.mapArray row) column))
          (setv geographicCellType (self.geographicMapInterface.getCellTypeFromMapCellTypeInt cellTypeId))
          (when (= geographicCellType self.startLineId)
            (self.pathFindingInfoFactory.addStartPathFindingNode self.pathFindingInfo cellPosition))
          (when (= geographicCellType self.finishLineId)
            (if (= geographicCellType self.startLineId)
              (self.pathFindingInfoFactory.addEndPathFindingNode self.pathFindingInfo (. (self.geographicMapInterface.getGeographicMapCellPositionFactoryInterface) (getInstance self.geographicMapInterface (cellPosition.getColumn) (cellPosition.getRow) (tiledLayer.getColumns) (tiledLayer.getRows) (tiledLayer.getCellWidth) (tiledLayer.getCellHeight))))
              (self.pathFindingInfoFactory.addEndPathFindingNode self.pathFindingInfo cellPosition)))
          (setv raceTrackGeographicMapCellTypeFactory (self.geographicMapInterface.getGeographicMapCellTypeFactory))
          (setv geographicMapCellTypeFactory (GeographicMapCellTypeFactory.getInstance))
          (if (raceTrackGeographicMapCellTypeFactory.isPath (geographicMapCellTypeFactory.get geographicCellType))
            (. (RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance) (track cellPosition))
            None)
          (except [e Exception]
            (setv commonSeps (CommonSeps.getInstance))
            (self.pathFindingInfoFactory.logUtil.put (str (. (StringMaker) (append commonSeps.BRACKET_OPEN) (appendint row) (append commonSeps.BRACKET_CLOSE) (append commonSeps.BRACKET_OPEN) (appendint column) (append "] in [") (appendint (len self.mapArray)) (append commonSeps.BRACKET_CLOSE) (append commonSeps.BRACKET_OPEN) (appendint (len (get self.mapArray 0))) (append commonSeps.BRACKET_CLOSE))) self "visit" e)
            (raise e)))
        None))
    (. (geographicMapInterface.getGeographicMapCellPositionFactory) (visit (java_new_inner self RaceTrackGeographicMapCellPositionFactoryInitVisitor self geographicMapInterface pathFindingInfo mapArray)))
    None)
  (defn addStartPathFindingNode [self #^ PathFindingInfo pathFindingInfo #^ GeographicMapCellPosition startGeographicMapCellPosition]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode [PathFindingNode])
    (pathFindingInfo.addStartPathFindingNode (PathFindingNode (. (NullUtil.getInstance) NULL_OBJECT) startGeographicMapCellPosition))
    None)
  (defn addEndPathFindingNode [self #^ PathFindingInfo pathFindingInfo #^ GeographicMapCellPosition endGeographicMapCellPosition]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode [PathFindingNode])
    (pathFindingInfo.addEndPathFindingNode (PathFindingNode (. (NullUtil.getInstance) NULL_OBJECT) endGeographicMapCellPosition))
    None)
  (defn getInstancePathFindingInfo [self #^ BasicGeographicMap geographicMapInterface #^ (get list (get list int)) graphArray]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (raise (RuntimeError))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo import PathFindingInfo
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingNode import PathFindingNode
; from org.allbinary.string.CommonSeps import CommonSeps

