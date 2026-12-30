; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.layer.waypoint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass WaypointLayerInterface []
  (defn init [self #^ GeographicMapCellHistory geographicMapCellHistory #^ BasicArrayList geographicMapCellPositionBasicArrayList]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getMoveOutOfBuildAreaPath [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn setClosestGeographicMapCellHistory [self #^ BasicArrayList pathsList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn teleportTo [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (NotImplementedError)))
  (defn setLoad [self #^ int resource]
    (raise (NotImplementedError)))
  (defn getSurroundingGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn isSelected [self]
    (raise (NotImplementedError)))
  (defn shouldAddWaypointFromBuilding [self]
    (raise (NotImplementedError)))
  (defn isShowMoreCaptionStates [self]
    (raise (NotImplementedError)))
  (defn trackTo [self #^ str reason]
    (raise (NotImplementedError)))
  (defn trackToDXY [self #^ int dx #^ int dy]
    (raise (NotImplementedError)))
  (defn buildingChase [self #^ AllBinaryLayer allbinaryLayer #^ GeographicMapCellPosition cellPosition]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (NotImplementedError)))
  (defn getTrackingEvent [self]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (raise (NotImplementedError)))
  (defn allStop [self]
    (raise (NotImplementedError)))
  (defn isWaypointListEmptyOrOnlyTargets [self]
    (raise (NotImplementedError)))
  (defn getCurrentGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (NotImplementedError)))
  (defn getTopLeftGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (NotImplementedError)))
  (defn getCaptionAnimationHelper [self]
    (import org.allbinary.animation.caption.CaptionAnimationHelperBase [CaptionAnimationHelperBase])
    (raise (NotImplementedError)))
  (defn getWaypointBehavior [self]
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (raise (NotImplementedError)))
  (defn getWaypointLogHelper [self]
    (raise (NotImplementedError)))
  (defn getWaypoint2LogHelper [self]
    (raise (NotImplementedError)))
  (defn getWaypointRunnableLogHelper [self]
    (raise (NotImplementedError))))

; from org.allbinary.animation.caption.CaptionAnimationHelperBase import CaptionAnimationHelperBase
; from org.allbinary.game.layer.WaypointBehaviorBase import WaypointBehaviorBase
; from org.allbinary.game.tracking.TrackingEvent import TrackingEvent
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayList import BasicArrayList

