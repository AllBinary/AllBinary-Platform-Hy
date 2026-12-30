; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.GeographicMapCellPositionAreaBase [GeographicMapCellPositionAreaBase])
(defclass [java_inherited_overloads] GeographicMapCellPositionArea [GeographicMapCellPositionAreaBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "cellPositionsUtil" None))
    (. (vars self) (setdefault "layerCoveringCellPositionsUtil" None))
    (. (vars self) (setdefault "reusableOccupyingGeographicMapCellPositionList" None))
    (. (vars self) (setdefault "reusableSurroundingGeographicMapCellPositionList" None))
    (. (vars self) (setdefault "surroundingCircularIndexUtil" None))
    (. (vars self) (setdefault "layerInterface" None))
    (. (vars self) (setdefault "LIST" None))
    (. (vars self) (setdefault "occupyingGeographicMapCellPositionList" None))
    (. (vars self) (setdefault "surroundingGeographicMapCellPositionList" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (import org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil [LayerCoveringCellPositionsUtil])
    (import org.allbinary.media.graphics.geography.map.CellPositionsUtil [CellPositionsUtil])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.cellPositionsUtil (CellPositionsUtil.getInstance))
    (setv self.layerCoveringCellPositionsUtil (LayerCoveringCellPositionsUtil.getInstance))
    (setv self.reusableOccupyingGeographicMapCellPositionList (BasicArrayListS 4))
    (setv self.reusableSurroundingGeographicMapCellPositionList (BasicArrayListS 12))
    (setv self.surroundingCircularIndexUtil (CircularIndexUtil.createInstance 0))
    (when (not-in "layerInterface" (vars self))
      (setv self.layerInterface None))
    (setv self.LIST (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    (setv self.occupyingGeographicMapCellPositionList self.LIST)
    (setv self.surroundingGeographicMapCellPositionList self.LIST)
    None)
  (defn __init__ [self #^ AllBinaryLayer layerInterface]
    (__class__._java_defaults self)
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.layerInterface layerInterface)
    None)
  (defn update [self #^ BasicGeographicMap geographicMapInterface]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (setv self.occupyingGeographicMapCellPositionList (self.layerCoveringCellPositionsUtil.getAllXY geographicMapInterface self.layerInterface (self.layerInterface.getXP) (self.layerInterface.getYP) self.reusableOccupyingGeographicMapCellPositionList))
    (setv self.surroundingGeographicMapCellPositionList (self.cellPositionsUtil.getAllSurrounding geographicMapInterface self.occupyingGeographicMapCellPositionList self.reusableSurroundingGeographicMapCellPositionList))
    (self.surroundingCircularIndexUtil.setSize (self.surroundingGeographicMapCellPositionList.size))
    None)
  (defn getOccupyingGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.occupyingGeographicMapCellPositionList))
  (defn getSurroundingGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.surroundingGeographicMapCellPositionList))
  (defn getNextSurroundingGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv geographicMapCellPosition (self.surroundingGeographicMapCellPositionList.get (self.surroundingCircularIndexUtil.getIndex)))
    (self.surroundingCircularIndexUtil.next)
    (return geographicMapCellPosition)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil
; from org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil import LayerCoveringCellPositionsUtil
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.CellPositionsUtil import CellPositionsUtil
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayListS import BasicArrayListS
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil

