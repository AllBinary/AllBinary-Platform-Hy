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
; package org.allbinary.media.graphics.geography.map.drop
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DropCellPositionHistory []
  (setv #^ DropCellPositionHistory SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.graphics.CellPositionFactory [CellPositionFactory])
    (setv self.cellPositionFactory (CellPositionFactory.getInstance))
    (setv self.positionList (BasicArrayListD))
    (setv self.layerList (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return DropCellPositionHistory.SINGLETON))
  (defn add [self #^ CellPosition cellPosition #^ AllBinaryLayer layerInterface]
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (self.positionList.add cellPosition)
    (self.layerList.add layerInterface)
    None)
  (defn addAll [self #^ BasicArrayList list_ #^ AllBinaryLayer layerInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (self.add (list_.get index) layerInterface))
    None)
  (defn remove [self #^ CellPosition cellPosition]
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (setv index (self.positionList.indexOf cellPosition))
    (when (>= index 0)
      (self.positionList.removeAt index)
      (self.layerList.removeAt index))
    None)
  (defn removeAll [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv index 0)
    (while (!= index (- 1))
      (setv index (self.layerList.indexOf layerInterface))
      (when (>= index 0)
        (self.positionList.removeAt index)
        (self.layerList.removeAt index)))
    None)
  (defn clear [self]
    (self.positionList.clear)
    (self.layerList.clear)
    None)
  (defn isCellPositionWithDrop [self #^ CellPosition cellPosition]
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (return (self.positionList.contains cellPosition)))
  (defn anyCellPositionWithDrop [self #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (when (self.isCellPositionWithDrop (list_.get index))
        (return True)))
    (return False))
  (defn getCellPositionWithDrop [self #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (setv cellPosition None)
    (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv cellPosition (list_.get index))
      (when (self.isCellPositionWithDrop cellPosition)
        (return cellPosition)))
    (return self.cellPositionFactory.NONE))
  (defn getLayerInterface [self #^ CellPosition cellPosition]
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv index (self.positionList.indexOf cellPosition))
    (if (>= index 0)
      (return (self.layerList.get index))
      (return AllBinaryLayer.NULL_ALLBINARY_LAYER))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.graphics.CellPositionFactory import CellPositionFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
(defn _DropCellPositionHistory_SINGLETON []
  (return (DropCellPositionHistory)))

(lazy_static DropCellPositionHistory "SINGLETON" _DropCellPositionHistory_SINGLETON)

