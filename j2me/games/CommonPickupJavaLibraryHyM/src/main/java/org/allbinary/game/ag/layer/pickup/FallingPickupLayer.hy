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
; package org.allbinary.game.ag.layer.pickup
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.pickup.PickupLayer [PickupLayer])
(import org.allbinary.game.tick.TickableInterface [TickableInterface])
(defclass [java_inherited_overloads] FallingPickupLayer [#* (java_bases PickupLayer TickableInterface)]
  (setv #^ str NAME "FallingPickupLayer")
  (defn __init__ [self #^ RemoteInfo remoteInfo]
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.view.ViewPosition [ViewPosition])
    (. (super) (__init__ FallingPickupLayer.NAME remoteInfo 0 CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)) (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) 0 0) (ViewPosition.getInstanceD)))
    None)
  (defn processTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (self.setPosition self.x (if (and (<= (setx _jw (+ self.y 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.z)
    None)
  (defn implmentsTickableInterface [self]
    (return True)))

; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory import CountedPickedUpLayerInterfaceFactory
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.view.ViewPosition import ViewPosition

