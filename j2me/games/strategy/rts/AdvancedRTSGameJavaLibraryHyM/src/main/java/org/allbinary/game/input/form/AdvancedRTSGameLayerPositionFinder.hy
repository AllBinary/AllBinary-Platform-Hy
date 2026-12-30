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
; package org.allbinary.game.input.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.LayerPositionFinderInterface [LayerPositionFinderInterface])
(defclass AdvancedRTSGameLayerPositionFinder [LayerPositionFinderInterface]
  (setv #^ AdvancedRTSGameLayerPositionFinder instance None)
  (defn [staticmethod] getInstance []
    (return AdvancedRTSGameLayerPositionFinder.instance))
  (defn __init__ [self]
    None)
  (defn getLayerInterface [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.game.layer.waypoint.WaypointCellPositionHistory [WaypointCellPositionHistory])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory [DropCellPositionHistory])
    (setv layerInterface (. (DropCellPositionHistory.getInstance) (getLayerInterface geographicMapCellPosition)))
    (when (is layerInterface AllBinaryLayer.NULL_ALLBINARY_LAYER)
      (setv layerInterface (. (WaypointCellPositionHistory.getInstance) (getLayerInterface geographicMapCellPosition))))
    (return layerInterface)))

; from org.allbinary.game.layer.waypoint.WaypointCellPositionHistory import WaypointCellPositionHistory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory import DropCellPositionHistory
(defn _AdvancedRTSGameLayerPositionFinder_instance []
  (return (AdvancedRTSGameLayerPositionFinder)))

(lazy_static AdvancedRTSGameLayerPositionFinder "instance" _AdvancedRTSGameLayerPositionFinder_instance)

