; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer.waypoint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
(defclass [java_inherited_overloads] WaypointLayer [AdvancedRTSGameLayer]
  (defn __init__ [self remoteInfo parentLayer groupInterface rootName name animationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y]
    (import org.allbinary.game.layer.waypoint.CollidableWaypointBehavior [CollidableWaypointBehavior])
    (import org.allbinary.game.layer.waypoint.Waypoint [Waypoint])
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.input.form.NullRTSFormInputFactory [NullRTSFormInputFactory])
    (import org.allbinary.game.layer.AdvancedRTSProperties [AdvancedRTSProperties])
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.view.TileLayerPositionIntoViewPosition [TileLayerPositionIntoViewPosition])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.media.audio.AttackSound [AttackSound])
    (. (super) (__init__ remoteInfo parentLayer (AdvancedRTSProperties.createProperties) groupInterface rootName name (Health 1000) (NullRTSFormInputFactory.getInstance) animationInterfaceFactoryInterface animationInterfaceFactoryInterface animationInterfaceFactoryInterface animationInterfaceFactoryInterface animationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y (TileLayerPositionIntoViewPosition)))
    (self.setCollidableInferface (CollidableWaypointBehavior True))
    (. (self.getWaypointBehavior) (setWaypoint (Waypoint self (AttackSound.getInstance))))
    (self.setAnimationInterface self.indexedButShouldBeRotationAnimationInterface)
    None)
  (defn construct [self rtsPlayerLayerInterface]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (setv self.percentCompleteP 100)
    (self.initVisibility rtsPlayerLayerInterface)
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (when (java_predicate self "isVisible")
      (java_super_call (super) "paint" graphics))
    None)
  (defn processTick [self allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (try
      (self.indexedButShouldBeRotationAnimationInterface.nextFrame)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "processTick" e)))
    None)
  (defn damage [self damage damageType]
    None)
  (defn getDamage [self damageType]
    (return 0))
  (defn setDestroyed [self destroyed]
    (import org.allbinary.game.layer.waypoint.WaypointCellPositionHistory [WaypointCellPositionHistory])
    (java_super_call (super) "setDestroyed" destroyed)
    (when (java_predicate self "isDestroyed")
      (. (WaypointCellPositionHistory.getInstance) (removeLayer self)))
    None)
  (defn getType [self]
    (return (WaypointLayer.getStaticType)))
  (defn [staticmethod] getStaticType []
    (return 4))
  (defn isSelfUpgradeable [self]
    (return False)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
; from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
; from org.allbinary.game.health.Health import Health
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.input.form.NullRTSFormInputFactory import NullRTSFormInputFactory
; from org.allbinary.game.layer.AdvancedRTSProperties import AdvancedRTSProperties
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.view.TileLayerPositionIntoViewPosition import TileLayerPositionIntoViewPosition
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.media.audio.AttackSound import AttackSound

