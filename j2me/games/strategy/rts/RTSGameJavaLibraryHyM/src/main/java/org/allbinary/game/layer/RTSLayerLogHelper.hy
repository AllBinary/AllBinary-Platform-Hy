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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RTSLayerLogHelper []
  (setv #^ RTSLayerLogHelper instance None)
  (defn [staticmethod] getInstance []
    (return RTSLayerLogHelper.instance))
  (defn setClosestGeographicMapCellHistory [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ BasicArrayList pathsList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn trackTo [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition #^ int dx #^ int dy #^ str reason]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None)
  (defn turnTo [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ int dx #^ int dy #^ AngleInfo angleInfo #^ int angle #^ NamedAngle movementAngle #^ bool evading #^ int targetAngle]
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.math.NamedAngle [NamedAngle])
    None)
  (defn doneMoving [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn closeEnough [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn movingLeft [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn movingRight [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn movingUp [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn movingDown [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn currentMoveEnded [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn evade [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn rotateLeft [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn rotateRight [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn handle [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ NamedAngle movementAngle]
    (import org.allbinary.math.NamedAngle [NamedAngle])
    None)
  (defn noRotation [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    None)
  (defn notOnPath [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ GeographicMapCellHistory geographicMapCellHistory #^ GeographicMapCellPosition currentGeographicMapCellPosition #^ BasicArrayList pathList]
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

