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
; package org.allbinary.media.graphics.geography.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicGeographicMapUtil []
  (setv #^ BasicGeographicMapUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BasicGeographicMapUtil.instance))
  (defn getBorderingRow [self #^ int direction #^ GeographicMapCellPosition oldGeographicMapCellPosition]
    (setv LOCATION_CHANGE 1)
    (setv switch_value direction)
    (cond
      (in switch_value #(0))
        (return (oldGeographicMapCellPosition.getRow))
      (in switch_value #(1))
        (return (oldGeographicMapCellPosition.getRow))
      (in switch_value #(2))
        (return (+ (oldGeographicMapCellPosition.getRow) LOCATION_CHANGE))
      (in switch_value #(3))
        (return (- (oldGeographicMapCellPosition.getRow) LOCATION_CHANGE))
      True
        (raise (Exception "Only Four Directions")))
    None)
  (defn getBorderingColumn [self #^ int direction #^ GeographicMapCellPosition oldGeographicMapCellPosition]
    (setv LOCATION_CHANGE 1)
    (setv switch_value direction)
    (cond
      (in switch_value #(0))
        (return (- (oldGeographicMapCellPosition.getColumn) LOCATION_CHANGE))
      (in switch_value #(1))
        (return (+ (oldGeographicMapCellPosition.getColumn) LOCATION_CHANGE))
      (in switch_value #(2))
        (return (oldGeographicMapCellPosition.getColumn))
      (in switch_value #(3))
        (return (oldGeographicMapCellPosition.getColumn))
      True
        (raise (Exception "Only Four Directions")))
    None)
  (defn isSameCellPosition [self #^ GeographicMapCellPosition fromGeographicMapCellPosition #^ GeographicMapCellPosition toGeographicMapCellPosition]
    (setv fromColumn (fromGeographicMapCellPosition.getColumn))
    (setv fromRow (fromGeographicMapCellPosition.getRow))
    (setv goColumn (toGeographicMapCellPosition.getColumn))
    (setv goRow (toGeographicMapCellPosition.getRow))
    (if (and (= fromColumn goColumn) (= fromRow goRow))
      (return True)
      (return False))
    None)
  (defn createAllBinaryTiledLayerArray [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray]
    (import org.allbinary.layer.Layer [Layer])
    (setv tiledLayerArray (* [None] (len geographicMapInterfaceArray)))
    (return (self.getAllBinaryTiledLayerArray geographicMapInterfaceArray tiledLayerArray 0)))
  (defn getAllBinaryTiledLayerArray [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ (get list Layer) tiledLayerArray #^ int startIndex]
    (import org.allbinary.layer.Layer [Layer])
    (setv geographicMapInterface None)
    (setv size (len geographicMapInterfaceArray))
    (setv count 0)
    (setv index (if (and (<= (setx _jw (+ size startIndex)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) startIndex)
      (setv geographicMapInterface (get geographicMapInterfaceArray index))
      (setv (get tiledLayerArray (if (< count 1073741823) (- (setx count (+ count 1)) 1) (if (!= count 2147483647) (- (setx count (+ count 1)) 1) (+ (setx count (- 2147483648)) 4294967295)))) (geographicMapInterface.getAllBinaryTiledLayer)))
    (return tiledLayerArray))
  (defn move [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ int dx #^ int dy]
    (setv geographicMapInterface None)
    (setv size (len geographicMapInterfaceArray))
    (setv index size)
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv geographicMapInterface (get geographicMapInterfaceArray index))
      (. (geographicMapInterface.getAllBinaryTiledLayer) (moveDXY dx dy)))
    None)
  (defn setPosition [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ int x #^ int y]
    (setv geographicMapInterface None)
    (setv size (len geographicMapInterfaceArray))
    (setv index size)
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv geographicMapInterface (get geographicMapInterfaceArray index))
      (. (geographicMapInterface.getAllBinaryTiledLayer) (setPosition x y (. (geographicMapInterface.getAllBinaryTiledLayer) (getZP)))))
    None))

; from org.allbinary.layer.Layer import Layer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _BasicGeographicMapUtil_instance []
  (return (BasicGeographicMapUtil)))

(lazy_static BasicGeographicMapUtil "instance" _BasicGeographicMapUtil_instance)

