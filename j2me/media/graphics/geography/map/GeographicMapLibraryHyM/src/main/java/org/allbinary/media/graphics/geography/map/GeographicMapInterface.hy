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
; Java interface
(defclass GeographicMapInterface []
  (defn getId [self]
    (raise (NotImplementedError)))
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn reset [self]
    (raise (NotImplementedError)))
  (defn getAllBinaryTiledLayer [self]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (raise (NotImplementedError)))
  (defn getCellPositionsAt [self #^ Layer layer #^ (get list (get list GeographicMapCellPosition)) currentCellPositionArray #^ (get list (get list GeographicMapCellPosition)) cellPositionArray]
    (import org.allbinary.layer.Layer [Layer])
    (raise (NotImplementedError)))
  (defn getCellPositionAtXY [self #^ int x #^ int y]
    (raise (NotImplementedError)))
  (defn getCellPositionAtXYNoThrow [self #^ int x #^ int y]
    (raise (NotImplementedError)))
  (defn getCellTypeFromMapCellTypeInt [self #^ int cellTypeId]
    (raise (NotImplementedError)))
  (defn getCellTypeAtXY [self #^ int x #^ int y]
    (raise (NotImplementedError)))
  (defn getCellTypeAt [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (raise (NotImplementedError)))
  (defn getGeographicMapCellPositionFactory [self]
    (raise (NotImplementedError)))
  (defn getGeographicMapCellPositionFactoryInterface [self]
    (raise (NotImplementedError)))
  (defn getForegroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (raise (NotImplementedError)))
  (defn getBackgroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (raise (NotImplementedError))))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.layer.Layer import Layer

