; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.behavior.topview
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.behavior.topview.TopViewCharacterBehavior [TopViewCharacterBehavior])
(defclass [java_inherited_overloads] PlayerTopViewCharacterBehavior [TopViewCharacterBehavior]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn terrainEvent [self #^ AllBinaryLayer layer #^ Direction direction #^ int x #^ int y #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.game.tracking.TrackingEventCircularStaticPool [TrackingEventCircularStaticPool])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (. (TrackingEventHandler.getInstance) (fireEvent (. (TrackingEventCircularStaticPool.getInstance) (getNextInstance layer))))
    None)
  (defn terrainMove [self #^ AllBinaryLayer layer #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ int x #^ int y]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil [BasicGeographicMapUtil])
    (setv basicGeographicMapUtil (BasicGeographicMapUtil.getInstance))
    (basicGeographicMapUtil.setPosition geographicMapInterfaceArray x y)
    None)
  (defn moveIfOnScreen [self #^ AllBinaryLayer layer #^ int ax #^ int ay]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    None)
  (defn isTiledLayerMoveable [self #^ AllBinaryTiledLayer terrainTiledLayer #^ int x #^ int y]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (return (and (or (< (+ (terrainTiledLayer.getXP) (. (DisplayInfoSingleton.getInstance) (getLastWidth))) (terrainTiledLayer.getWidth)) (< x 0)) (or (> (terrainTiledLayer.getXP) 0) (> x 0))))))

; from org.allbinary.direction.Direction import Direction
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.tracking.TrackingEventCircularStaticPool import TrackingEventCircularStaticPool
; from org.allbinary.game.tracking.TrackingEventHandler import TrackingEventHandler
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil import BasicGeographicMapUtil
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition

