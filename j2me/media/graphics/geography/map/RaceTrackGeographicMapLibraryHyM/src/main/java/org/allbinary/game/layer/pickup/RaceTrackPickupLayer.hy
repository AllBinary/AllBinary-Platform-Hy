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
; package org.allbinary.game.layer.pickup
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.pickup.PickupLayer [PickupLayer])
(defclass [java_inherited_overloads] RaceTrackPickupLayer [PickupLayer]
  (setv #^ str NAME "RaceTrackPickupLayer")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "viewPositionEventHandler" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.view.event.ViewPositionEventHandler [ViewPositionEventHandler])
    (setv self.viewPositionEventHandler (ViewPositionEventHandler.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.game.view.TileLayerPositionIntoViewPosition [TileLayerPositionIntoViewPosition])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (. (super) (__init__ RaceTrackPickupLayer.NAME RemoteInfo.REMOTE_INFO 0 CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)) (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) 0 0) (TileLayerPositionIntoViewPosition)))
    (__class__._init_fields self)
    None)
  (defn setTiledLayer [self #^ AllBinaryTiledLayer tiledLayer]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.game.view.TileLayerPositionIntoViewPosition [TileLayerPositionIntoViewPosition])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv viewPosition (self.getViewPosition))
    (viewPosition.setTiledLayer tiledLayer)
    (self.viewPositionEventHandler.addListener self)
    None)
  (defn setDestroyed [self #^ bool destroyed]
    (java_super_call (super) "setDestroyed" destroyed)
    (when (java_predicate self "isDestroyed")
      (self.viewPositionEventHandler.removeListener self))
    None))

; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.game.identification.BasicGroupFactory import BasicGroupFactory
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.game.view.TileLayerPositionIntoViewPosition import TileLayerPositionIntoViewPosition
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.view.ViewPosition import ViewPosition
; from org.allbinary.view.event.ViewPositionEventHandler import ViewPositionEventHandler

