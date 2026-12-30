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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LayerCoveringCellPositionsUtil []
  (setv #^ LayerCoveringCellPositionsUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.media.graphics.geography.map.CellPositionsUtil [CellPositionsUtil])
    (setv self.cellPositionsUtil (CellPositionsUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return LayerCoveringCellPositionsUtil.instance))
  (defn getAllXY [self #^ BasicGeographicMap geographicMapInterface #^ AllBinaryLayer layerInterface #^ int x #^ int y #^ BasicArrayList reusableList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv topLeftGeographicMapCellPosition (geographicMapInterface.getCellPositionAtXY x y))
    (return (self.getAll geographicMapInterface topLeftGeographicMapCellPosition layerInterface reusableList)))
  (defn getAll [self #^ BasicGeographicMap geographicMapInterface #^ GeographicMapCellPosition topLeftGeographicMapCellPosition #^ AllBinaryLayer layerInterface #^ BasicArrayList reusableList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (reusableList.clear)
    (setv columns (java_divide (layerInterface.getWidth) (. (geographicMapInterface.getAllBinaryTiledLayer) (getCellWidth))))
    (setv rows (java_divide (layerInterface.getHeight) (. (geographicMapInterface.getAllBinaryTiledLayer) (getCellHeight))))
    (when (= columns 0)
      (setv columns 1))
    (when (= rows 0)
      (setv rows 1))
    (return (self.cellPositionsUtil.getAll geographicMapInterface topLeftGeographicMapCellPosition columns rows reusableList))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.CellPositionsUtil import CellPositionsUtil
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
(defn _LayerCoveringCellPositionsUtil_instance []
  (return (LayerCoveringCellPositionsUtil)))

(lazy_static LayerCoveringCellPositionsUtil "instance" _LayerCoveringCellPositionsUtil_instance)

