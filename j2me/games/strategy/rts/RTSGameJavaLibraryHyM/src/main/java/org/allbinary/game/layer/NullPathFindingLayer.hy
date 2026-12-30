; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
(defclass NullPathFindingLayer [PathFindingLayerInterface]
  (setv #^ NullPathFindingLayer NULL_PATH_FINDING_LAYER None)
  (defn getName [self]
    (raise (RuntimeError)))
  (defn getEndGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn shouldHandleStartSameAsEnd [self]
    (raise (RuntimeError)))
  (defn getGeographicMapCellPositionArea [self]
    (raise (RuntimeError)))
  (defn getHudPaintable [self]
    (raise (RuntimeError)))
  (defn handleCost [self #^ PathFindingLayerInterface ownerLayer]
    (raise (RuntimeError)))
  (defn getParentLayer [self]
    (raise (RuntimeError)))
  (defn getRTSLayer2LogHelper [self]
    (raise (RuntimeError)))
  (defn setTarget [self #^ PathFindingLayerInterface targetGameLayer]
    (raise (RuntimeError)))
  (defn init [self #^ GeographicMapCellHistory geographicMapCellHistory #^ BasicArrayList geographicMapCellPositionBasicArrayList]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn getMoveOutOfBuildAreaPath [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn setClosestGeographicMapCellHistory [self #^ BasicArrayList pathsList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn teleportTo [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn setLoad [self #^ int resource]
    (raise (RuntimeError)))
  (defn getSurroundingGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn isSelected [self]
    (raise (RuntimeError)))
  (defn shouldAddWaypointFromBuilding [self]
    (raise (RuntimeError)))
  (defn isShowMoreCaptionStates [self]
    (raise (RuntimeError)))
  (defn trackTo [self #^ str reason]
    (raise (RuntimeError)))
  (defn trackToDXY [self #^ int dx #^ int dy]
    (raise (RuntimeError)))
  (defn buildingChase [self #^ AllBinaryLayer allbinaryLayer #^ GeographicMapCellPosition cellPosition]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getTrackingEvent [self]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (raise (RuntimeError)))
  (defn allStop [self]
    (raise (RuntimeError)))
  (defn isWaypointListEmptyOrOnlyTargets [self]
    (raise (RuntimeError)))
  (defn getCurrentGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getTopLeftGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getCaptionAnimationHelper [self]
    (import org.allbinary.animation.caption.CaptionAnimationHelperBase [CaptionAnimationHelperBase])
    (raise (RuntimeError)))
  (defn getWaypointBehavior [self]
    (raise (RuntimeError)))
  (defn getWaypointLogHelper [self]
    (import org.allbinary.game.layer.waypoint.WaypointLogHelper [WaypointLogHelper])
    (raise (RuntimeError)))
  (defn getWaypoint2LogHelper [self]
    (import org.allbinary.game.layer.waypoint.Waypoint2LogHelper [Waypoint2LogHelper])
    (raise (RuntimeError)))
  (defn getWaypointRunnableLogHelper [self]
    (import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper [WaypointRunnableLogHelper])
    (raise (RuntimeError)))
  (defn getGroupInterface [self]
    (import org.allbinary.game.identification.Group [Group])
    (raise (RuntimeError)))
  (defn isDestroyed [self]
    (raise (RuntimeError)))
  (defn getSourceId [self]
    (raise (RuntimeError))))

; from org.allbinary.animation.caption.CaptionAnimationHelperBase import CaptionAnimationHelperBase
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.layer.waypoint.Waypoint2LogHelper import Waypoint2LogHelper
; from org.allbinary.game.layer.waypoint.WaypointLogHelper import WaypointLogHelper
; from org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper import WaypointRunnableLogHelper
; from org.allbinary.game.tracking.TrackingEvent import TrackingEvent
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _NullPathFindingLayer_NULL_PATH_FINDING_LAYER []
  (return (NullPathFindingLayer)))

(lazy_static NullPathFindingLayer "NULL_PATH_FINDING_LAYER" _NullPathFindingLayer_NULL_PATH_FINDING_LAYER)

