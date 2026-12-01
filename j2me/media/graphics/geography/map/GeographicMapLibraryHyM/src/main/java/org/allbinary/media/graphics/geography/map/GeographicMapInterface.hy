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
; Java interface
(import __future__ [annotations])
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
  (defn getCellPositionsAt [self layer currentCellPositionArray cellPositionArray]
    (import org.allbinary.layer.Layer [Layer])
    (raise (NotImplementedError)))
  (defn getCellPositionAtXY [self x y]
    (raise (NotImplementedError)))
  (defn getCellPositionAtXYNoThrow [self x y]
    (raise (NotImplementedError)))
  (defn getCellTypeFromMapCellTypeInt [self cellTypeId]
    (raise (NotImplementedError)))
  (defn getCellTypeAtXY [self x y]
    (raise (NotImplementedError)))
  (defn getCellTypeAt [self geographicMapCellPosition]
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

