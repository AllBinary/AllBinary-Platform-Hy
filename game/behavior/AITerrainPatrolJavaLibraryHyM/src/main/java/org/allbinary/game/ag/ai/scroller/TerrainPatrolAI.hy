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
; package org.allbinary.game.ag.ai.scroller
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.ag.ai.scroller.PacePatrolAI [PacePatrolAI])
(defclass [java_inherited_overloads] TerrainPatrolAI [PacePatrolAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "terrainEventListener" None))
    (. (vars self) (setdefault "DOWN" None))
    (. (vars self) (setdefault "CLIFF" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.terrain.BasicTerrainInfo [BasicTerrainInfo])
    (import org.allbinary.game.terrain.TerrainEventListener [TerrainEventListener])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv self.terrainEventListener (TerrainEventListener))
    (setv self.DOWN (. (AngleFactory.getInstance) DOWN))
    (setv self.CLIFF (BasicTerrainInfo self.DOWN))
    None)
  (defn __init__ [self hashtable ownerLayerInterface gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.game.terrain.TerrainEventCircularStaticPool [TerrainEventCircularStaticPool])
    (import org.allbinary.game.terrain.TerrainEventHandler [TerrainEventHandler])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (. (super) (__init__ hashtable ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (. (TerrainEventHandler.getInstance ownerLayerInterface) (addListener self.terrainEventListener))
    (self.terrainEventListener.onTerrainEvent (. (TerrainEventCircularStaticPool.getInstance) (getNext self.CLIFF)))
    None)
  (defn update [self]
    (java_super_call (super) "update")
    (self.changeDirectionIfCliffReached)
    None)
  (defn changeDirectionIfCliffReached [self]
    (import org.allbinary.game.terrain.BasicTerrainInfo [BasicTerrainInfo])
    (import org.allbinary.game.terrain.TerrainEvent [TerrainEvent])
    (import org.allbinary.math.Angle [Angle])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (self.terrainEventListener.getList))
    (setv size (list_.size))
    (for [index (range 0 size)]
      (setv terrainEvent (list_.removeAt index))
      (setv basicTerrainInfo (terrainEvent.getBasicTerrainInfo))
      (setv angle (basicTerrainInfo.getAngle))
      (when (= angle self.DOWN)
        (self.nextDirection)
        (when (not self.isFollowLimitedByTerrain)
          (self.logUtil.putF "Following Limited" self "onTerrainEvent")
          (setv self.isFollowLimitedByTerrain True))))
    None))

; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.terrain.BasicTerrainInfo import BasicTerrainInfo
; from org.allbinary.game.terrain.TerrainEvent import TerrainEvent
; from org.allbinary.game.terrain.TerrainEventCircularStaticPool import TerrainEventCircularStaticPool
; from org.allbinary.game.terrain.TerrainEventHandler import TerrainEventHandler
; from org.allbinary.game.terrain.TerrainEventListener import TerrainEventListener
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.math.Angle import Angle
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList

