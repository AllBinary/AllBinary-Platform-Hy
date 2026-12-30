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
(import math)
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.tracking.TrackingEventListenerInterface [TrackingEventListenerInterface])
(import org.allbinary.game.ag.ai.scroller.BasePatrolAI [BasePatrolAI])
(defclass [java_inherited_overloads] PacePatrolAI [#* (java_bases BasePatrolAI TrackingEventListenerInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "trackingList" None))
    (. (vars self) (setdefault "firingDistance" 0))
    (. (vars self) (setdefault "isFollowLimitedByTerrain" False))
    None)
  (defn _init_fields [self]
    (when (not-in "trackingList" (vars self))
      (setv self.trackingList None))
    (when (not-in "firingDistance" (vars self))
      (setv self.firingDistance 0))
    (setv self.isFollowLimitedByTerrain False)
    None)
  (defn __init__ [self #^ (get ABHashtable #(object object)) hashtable #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__ hashtable ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (. (TrackingEventHandler.getInstance) (addListenerInterface self))
    (setv self.trackingList (BasicArrayListD))
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (self.update)
    (setv direction (self.setFiringDirectionForTargetIfInRange))
    (setv directionFactory (DirectionFactory.getInstance))
    (cond
      (is direction directionFactory.LEFT)
        (do
          (when (or (!= self.lastKeyDirection self.keyDirection) (not self.isFollowLimitedByTerrain))
            (java_super_call (super) "processKeyAI" Canvas.LEFT))
          (setv self.keyDirection Canvas.LEFT)
          (setv self.lastKeyDirection self.keyDirection)
          (setv self.xTotalDistance 0)
          (java_super_call (super) "processKeyAI" Canvas.KEY_NUM1))
      (is direction directionFactory.RIGHT)
        (do
          (when (or (!= self.lastKeyDirection self.keyDirection) (not self.isFollowLimitedByTerrain))
            (java_super_call (super) "processKeyAI" Canvas.RIGHT))
          (setv self.keyDirection Canvas.RIGHT)
          (setv self.lastKeyDirection self.keyDirection)
          (setv self.xTotalDistance 0)
          (java_super_call (super) "processKeyAI" Canvas.KEY_NUM1))
      True
        (java_super_call (super) "processKeyAI" self.keyDirection))
    None)
  (defn setFiringDirectionForTargetIfInRange [self]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionCompositeInterface [DirectionCompositeInterface])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.LayerInterface [LayerInterface])
    (setv directionFactory (DirectionFactory.getInstance))
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (setv direction directionFactory.NOT_BORDERED_WITH)
    (setv lastTrackingEvent None)
    (setv lastTrackingLayerInterface None)
    (setv directionCompositeInterface None)
    (setv size (self.trackingList.size))
    (for [index (range 0 size)]
      (setv lastTrackingEvent (self.trackingList.get 0))
      (setv lastTrackingLayerInterface (lastTrackingEvent.getLayerInterface))
      (setv x (lastTrackingLayerInterface.getXP))
      (setv y (lastTrackingLayerInterface.getYP))
      (setv yDistance (- (ownerLayerInterface.getYP) y (ownerLayerInterface.getHeight)))
      (setv xDistance (- (ownerLayerInterface.getXP) x (ownerLayerInterface.getWidth)))
      (setv absXDistance (if (= xDistance (- 2147483648)) xDistance (abs xDistance)))
      (setv absYDistance (if (= yDistance (- 2147483648)) yDistance (abs yDistance)))
      (when (<= absYDistance 100)
        (when (< absXDistance (java_idiv (self.getFiringDistance) 2))
          (setv directionCompositeInterface (self.getOwnerLayerInterface))
          (cond
            (and (< xDistance 0) (is (directionCompositeInterface.getDirection) directionFactory.RIGHT))
              (setv direction directionFactory.RIGHT)
            (and (> xDistance 0) (is (directionCompositeInterface.getDirection) directionFactory.LEFT))
              (setv direction directionFactory.LEFT)))))
    (return direction))
  (defn disable [self]
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onMovement [self #^ TrackingEvent trackingEvent]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (self.trackingList.clear)
    (self.trackingList.add trackingEvent)
    None)
  (defn getFiringDistance [self]
    (return self.firingDistance))
  (defn setFiringDistance [self #^ int firingDistance]
    (setv self.firingDistance firingDistance)
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionCompositeInterface import DirectionCompositeInterface
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.tracking.TrackingEvent import TrackingEvent
; from org.allbinary.game.tracking.TrackingEventHandler import TrackingEventHandler
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.layer.LayerInterface import LayerInterface
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

