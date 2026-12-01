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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RTSLayerLogHelper []
  (setv #^ RTSLayerLogHelper instance None)
  (defn [staticmethod] getInstance []
    (return RTSLayerLogHelper.instance))
  (defn setClosestGeographicMapCellHistory [self associatedAdvancedRTSGameLayer pathsList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn trackTo [self associatedAdvancedRTSGameLayer nextUnvisitedPathGeographicMapCellPosition dx dy reason]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None)
  (defn turnTo [self associatedAdvancedRTSGameLayer dx dy angleInfo angle movementAngle evading targetAngle]
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.math.NamedAngle [NamedAngle])
    None)
  (defn doneMoving [self associatedAdvancedRTSGameLayer]
    None)
  (defn closeEnough [self associatedAdvancedRTSGameLayer]
    None)
  (defn movingLeft [self associatedAdvancedRTSGameLayer]
    None)
  (defn movingRight [self associatedAdvancedRTSGameLayer]
    None)
  (defn movingUp [self associatedAdvancedRTSGameLayer]
    None)
  (defn movingDown [self associatedAdvancedRTSGameLayer]
    None)
  (defn currentMoveEnded [self associatedAdvancedRTSGameLayer]
    None)
  (defn evade [self associatedAdvancedRTSGameLayer]
    None)
  (defn rotateLeft [self associatedAdvancedRTSGameLayer]
    None)
  (defn rotateRight [self associatedAdvancedRTSGameLayer]
    None)
  (defn handle [self associatedAdvancedRTSGameLayer movementAngle]
    (import org.allbinary.math.NamedAngle [NamedAngle])
    None)
  (defn noRotation [self associatedAdvancedRTSGameLayer]
    None)
  (defn notOnPath [self associatedAdvancedRTSGameLayer geographicMapCellHistory currentGeographicMapCellPosition pathList]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None))

; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.math.NamedAngle import NamedAngle
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _RTSLayerLogHelper_instance []
  (return (RTSLayerLogHelper)))

(lazy_static RTSLayerLogHelper "instance" _RTSLayerLogHelper_instance)

