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
; package org.allbinary.media.graphics.geography.map.racetrack
(import __future__ [annotations])
(defclass TiledLayerFactory []
  (defn getInstance [self raceTrackData]
    (import javax.microedition.lcdui.game.TiledLayer [TiledLayer])
    (setv mapArray (raceTrackData.getMapArray))
    (return (TiledLayer (len (get mapArray 0)) (len mapArray) (raceTrackData.getTileSetImage) (raceTrackData.getCellWidth) (raceTrackData.getCellHeight))))
  (defn getMiniInstance [self raceTrackData]
    (import javax.microedition.lcdui.game.TiledLayer [TiledLayer])
    (setv mapArray (raceTrackData.getMapArray))
    (return (TiledLayer (len (get mapArray 0)) (len mapArray) (raceTrackData.getMiniTileSetImage) (raceTrackData.getMiniCellWidth) (raceTrackData.getMiniCellHeight)))))

; from javax.microedition.lcdui.game.TiledLayer import TiledLayer

