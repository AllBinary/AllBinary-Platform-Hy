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
; package org.allbinary.game.layer.geographic.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LayerPartialCellPositionsUtil []
  (setv #^ LayerPartialCellPositionsUtil instance None)
  (defn getAll [self #^ BasicGeographicMap geographicMapInterface #^ AllBinaryLayer layerInterface #^ BasicArrayList reusableList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (reusableList.clear)
    (setv topLeftGeographicMapCellPosition (geographicMapInterface.getCellPositionAtXYNoThrow (layerInterface.getXP) (layerInterface.getYP)))
    (setv topRightGeographicMapCellPosition (geographicMapInterface.getCellPositionAtXYNoThrow (+ (layerInterface.getXP) (layerInterface.getWidth)) (layerInterface.getYP)))
    (setv bottomLeftGeographicMapCellPosition (geographicMapInterface.getCellPositionAtXYNoThrow (layerInterface.getXP) (+ (layerInterface.getYP) (layerInterface.getHeight))))
    (setv bottomRightGeographicMapCellPosition (geographicMapInterface.getCellPositionAtXYNoThrow (+ (layerInterface.getXP) (layerInterface.getWidth)) (+ (layerInterface.getYP) (layerInterface.getHeight))))
    (when (is-not topLeftGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (reusableList.add topLeftGeographicMapCellPosition))
    (when (and (is-not topRightGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) (is-not topLeftGeographicMapCellPosition topRightGeographicMapCellPosition))
      (reusableList.add topRightGeographicMapCellPosition))
    (when (and (is-not bottomLeftGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) (not (reusableList.contains bottomLeftGeographicMapCellPosition)))
      (reusableList.add bottomLeftGeographicMapCellPosition))
    (when (and (is-not bottomRightGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) (not (reusableList.contains bottomRightGeographicMapCellPosition)))
      (reusableList.add bottomRightGeographicMapCellPosition))
    (return reusableList))
  (defn getAllDXY [self #^ BasicGeographicMap geographicMapInterface #^ AllBinaryLayer layerInterface #^ int dx #^ int dy #^ BasicArrayList reusableList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (reusableList.clear)
    (setv topLeftGeographicMapCellPosition (geographicMapInterface.getCellPositionAtXYNoThrow (+ (layerInterface.getXP) dx) (+ (layerInterface.getYP) dy)))
    (setv topRightGeographicMapCellPosition (geographicMapInterface.getCellPositionAtXYNoThrow (+ (layerInterface.getXP) (layerInterface.getWidth) dx) (+ (layerInterface.getYP) dy)))
    (setv bottomLeftGeographicMapCellPosition (geographicMapInterface.getCellPositionAtXYNoThrow (+ (layerInterface.getXP) dx) (+ (layerInterface.getYP) (layerInterface.getHeight) dy)))
    (setv bottomRightGeographicMapCellPosition (geographicMapInterface.getCellPositionAtXYNoThrow (+ (layerInterface.getXP) (layerInterface.getWidth) dx) (+ (layerInterface.getYP) (layerInterface.getHeight) dy)))
    (when (is-not topLeftGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (reusableList.add topLeftGeographicMapCellPosition))
    (when (and (is-not topRightGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) (is-not topLeftGeographicMapCellPosition topRightGeographicMapCellPosition))
      (reusableList.add topRightGeographicMapCellPosition))
    (when (and (is-not bottomLeftGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) (not (reusableList.contains bottomLeftGeographicMapCellPosition)))
      (reusableList.add bottomLeftGeographicMapCellPosition))
    (when (and (is-not bottomRightGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) (not (reusableList.contains bottomRightGeographicMapCellPosition)))
      (reusableList.add bottomRightGeographicMapCellPosition))
    (return reusableList))
  (defn [staticmethod] getInstance []
    (return LayerPartialCellPositionsUtil.instance)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
(defn _LayerPartialCellPositionsUtil_instance []
  (return (LayerPartialCellPositionsUtil)))

(lazy_static LayerPartialCellPositionsUtil "instance" _LayerPartialCellPositionsUtil_instance)

