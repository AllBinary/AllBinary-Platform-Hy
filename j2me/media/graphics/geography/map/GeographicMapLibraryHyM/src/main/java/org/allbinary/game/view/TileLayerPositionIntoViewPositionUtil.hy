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
; package org.allbinary.game.view
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass TileLayerPositionIntoViewPositionUtil []
  (defn [staticmethod] init [#^ AllBinaryGameCanvas gameCanvasInterface #^ TileLayerPositionIntoViewPosition viewPosition]
    (import org.allbinary.game.view.TileLayerPositionIntoViewPosition [TileLayerPositionIntoViewPosition])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (setv geographicMapCompositeInterface (gameCanvasInterface.getLayerManager))
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (viewPosition.setTiledLayer tiledLayer)
    None))

; from org.allbinary.game.view.TileLayerPositionIntoViewPosition import TileLayerPositionIntoViewPosition
; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface

