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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(import org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface [DestroyedEventListenerInterface])
(import org.allbinary.game.tracking.TrackingEventListenerInterface [TrackingEventListenerInterface])
(defclass [java_inherited_overloads] DiveAndDirectionalTrackingAI [#* (java_bases BasicAI TrackingEventListenerInterface DestroyedEventListenerInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "mathUtil" None))
    (. (vars self) (setdefault "directionFactory" None))
    (. (vars self) (setdefault "gameTickTimeDelayHelper" None))
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "list_" None))
    (. (vars self) (setdefault "directionalInterface" None))
    (. (vars self) (setdefault "velocityInterface" None))
    (. (vars self) (setdefault "directionToKeyMap" None))
    (. (vars self) (setdefault "initialDropped" False))
    (. (vars self) (setdefault "diveP" False))
    (. (vars self) (setdefault "directionOfTarget" None))
    (. (vars self) (setdefault "MIN_DISTANCE" 0))
    (. (vars self) (setdefault "lastTrackingLayerInterface" None))
    (. (vars self) (setdefault "artificialIntelligenceInterface" None))
    (. (vars self) (setdefault "aiVistor" None))
    (. (vars self) (setdefault "lastDirection" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.mathUtil (MathUtil.getInstance))
    (setv self.directionFactory (DirectionFactory.getInstance))
    (setv self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
    (setv self.timeDelayHelper (TimeDelayHelper 500))
    (setv self.list_ (BasicArrayListD))
    (when (not-in "directionalInterface" (vars self))
      (setv self.directionalInterface None))
    (when (not-in "velocityInterface" (vars self))
      (setv self.velocityInterface None))
    (setv self.directionToKeyMap [Canvas.LEFT Canvas.DOWN Canvas.UP Canvas.RIGHT])
    (when (not-in "initialDropped" (vars self))
      (setv self.initialDropped False))
    (when (not-in "diveP" (vars self))
      (setv self.diveP False))
    (setv self.directionOfTarget (Direction.getInstance 0))
    (setv self.MIN_DISTANCE 40)
    (setv self.lastTrackingLayerInterface AllBinaryLayer.NULL_ALLBINARY_LAYER)
    (when (not-in "artificialIntelligenceInterface" (vars self))
      (setv self.artificialIntelligenceInterface None))
    (when (not-in "aiVistor" (vars self))
      (setv self.aiVistor None))
    (setv self.lastDirection (. (DirectionFactory.getInstance) NO_DIRECTION))
    None)
  (defn __init__ [self #^ AllBinaryLayer ownerLayerInterface #^ ArtificialIntelligenceInterface artificialIntelligenceInterface #^ GameInput gameInput #^ Visitor visitor]
    (__class__._java_defaults self)
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.direction.DirectionalCompositeInterface [DirectionalCompositeInterface])
    (import org.allbinary.game.combat.destroy.event.DestroyedEventHandler [DestroyedEventHandler])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface [VelocityInterfaceCompositeInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv self.aiVistor visitor)
    (setv self.artificialIntelligenceInterface artificialIntelligenceInterface)
    (setv directionalCompositeInterface (self.getOwnerLayerInterface))
    (setv self.directionalInterface (directionalCompositeInterface.getDirectionalInterface))
    (setv velocityInterfaceCompositeInterface (self.getOwnerLayerInterface))
    (setv self.velocityInterface (velocityInterfaceCompositeInterface.getVelocityProperties))
    (. (DestroyedEventHandler.getInstance) (addListenerInterface self))
    (self.init)
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (when (java_predicate self "isBeyondTarget")
      (self.init)
      (self.velocityInterface.zero))
    (if (not self.diveP)
      (self.target allBinaryLayerManager)
      (do
        (self.dive)
        (self.attack)))
    (self.list_.clear)
    None)
  (defn init [self]
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (setv self.diveP False)
    (setv self.directionOfTarget (. (DirectionFactory.getInstance) NOT_BORDERED_WITH))
    (. (TrackingEventHandler.getInstance) (addListenerInterface self))
    None)
  (defn target [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (when (= (self.list_.size) 0)
      (return))
    (setv lastTrackingEvent (self.list_.removeAt 0))
    (setv self.lastTrackingLayerInterface (lastTrackingEvent.getLayerInterface))
    (setv layerInterface self.lastTrackingLayerInterface)
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (setv groupArray (layerInterface.getGroupInterface))
    (setv ownerGroupArray (ownerLayerInterface.getGroupInterface))
    (when (is groupArray ownerGroupArray)
      (return))
    (setv x (self.lastTrackingLayerInterface.getXP))
    (setv y (self.lastTrackingLayerInterface.getYP))
    (setv yDistance (- (ownerLayerInterface.getYP) y (ownerLayerInterface.getHeight)))
    (setv xDistance (- (ownerLayerInterface.getXP) x (ownerLayerInterface.getWidth)))
    (setv directionFactory (DirectionFactory.getInstance))
    (if (> (self.mathUtil.abs yDistance) (self.mathUtil.abs xDistance))
      (cond
        (> yDistance self.MIN_DISTANCE)
          (setv self.directionOfTarget directionFactory.UP)
        (< yDistance (if (and (<= (setx _jw (- self.MIN_DISTANCE)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv self.directionOfTarget directionFactory.DOWN))
      (cond
        (> xDistance self.MIN_DISTANCE)
          (setv self.directionOfTarget directionFactory.LEFT)
        (< xDistance (if (and (<= (setx _jw (- self.MIN_DISTANCE)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv self.directionOfTarget directionFactory.RIGHT)))
    (when (and (not self.initialDropped) (is-not self.directionOfTarget directionFactory.NOT_BORDERED_WITH))
      (self.drop))
    (when self.initialDropped
      (cond
        (or (is self.directionOfTarget directionFactory.UP) (is self.directionOfTarget directionFactory.DOWN))
          (self.verticalTargeting x)
        (or (is self.directionOfTarget directionFactory.LEFT) (is self.directionOfTarget directionFactory.RIGHT))
          (self.horizontalTargeting y)
        True
          (self.artificialIntelligenceInterface.processAI allBinaryLayerManager)))
    None)
  (defn verticalTargeting [self #^ int x]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (when (< (ownerLayerInterface.getXP) x)
      (self.moveRight))
    (when (> (ownerLayerInterface.getXP) x)
      (self.moveLeft))
    (when (and (> (ownerLayerInterface.getXP) (if (and (<= (setx _jw (- x 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (< (ownerLayerInterface.getXP) (if (and (<= (setx _jw (+ x 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (self.setDive))
    None)
  (defn horizontalTargeting [self #^ int y]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (when (< (ownerLayerInterface.getYP) y)
      (self.moveDown))
    (when (> (ownerLayerInterface.getYP) y)
      (self.moveUp))
    (when (and (> (ownerLayerInterface.getYP) (if (and (<= (setx _jw (- y 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (< (ownerLayerInterface.getYP) (if (and (<= (setx _jw (+ y 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (self.setDive))
    None)
  (defn setDive [self]
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (setv self.diveP True)
    (self.velocityInterface.zero)
    (. (TrackingEventHandler.getInstance) (removeListener self))
    None)
  (defn moveRight [self]
    (self.setLastDirection self.directionFactory.RIGHT)
    (self.directionalInterface.setFrameByDirection self.lastDirection)
    (self.aiVistor.visit self)
    None)
  (defn moveLeft [self]
    (self.setLastDirection self.directionFactory.LEFT)
    (self.directionalInterface.setFrameByDirection self.lastDirection)
    (self.aiVistor.visit self)
    None)
  (defn moveDown [self]
    (self.setLastDirection self.directionFactory.DOWN)
    (self.directionalInterface.setFrameByDirection self.lastDirection)
    (self.aiVistor.visit self)
    None)
  (defn moveUp [self]
    (self.setLastDirection self.directionFactory.UP)
    (self.directionalInterface.setFrameByDirection self.lastDirection)
    (self.aiVistor.visit self)
    None)
  (defn dive [self]
    (self.directionalInterface.setFrameByDirection self.directionOfTarget)
    (self.aiVistor.visit self)
    None)
  (defn attack [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (java_super_call (super) "processKeyAI" Canvas.KEY_NUM1)
    None)
  (defn drop [self]
    (when (self.timeDelayHelper.isTime self.gameTickTimeDelayHelper.startTime)
      (setv self.initialDropped True)
      (self.aiVistor.visit self))
    None)
  (defn isBeyondTarget [self]
    (cond
      (is self.directionOfTarget self.directionFactory.DOWN)
        (if (> (. (self.getOwnerLayerInterface) (getYP)) (+ (self.lastTrackingLayerInterface.getYP) self.MIN_DISTANCE))
          (return True)
          (return False))
      (is self.directionOfTarget self.directionFactory.UP)
        (if (< (. (self.getOwnerLayerInterface) (getYP)) (+ (self.lastTrackingLayerInterface.getYP) self.MIN_DISTANCE))
          (return True)
          (return False))
      (is self.directionOfTarget self.directionFactory.RIGHT)
        (if (> (. (self.getOwnerLayerInterface) (getXP)) (+ (self.lastTrackingLayerInterface.getXP) self.MIN_DISTANCE))
          (return True)
          (return False))
      (is self.directionOfTarget self.directionFactory.LEFT)
        (if (< (. (self.getOwnerLayerInterface) (getXP)) (+ (self.lastTrackingLayerInterface.getXP) self.MIN_DISTANCE))
          (return True)
          (return False))
      True
        (return False))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onMovement [self #^ TrackingEvent trackingEvent]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (self.list_.add trackingEvent)
    None)
  (defn onDestroyed [self #^ DestroyedEvent destroyedEvent]
    (import org.allbinary.game.combat.destroy.event.DestroyedEvent [DestroyedEvent])
    (import org.allbinary.game.combat.destroy.event.DestroyedEventHandler [DestroyedEventHandler])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (when (is (self.getOwnerLayerInterface) (destroyedEvent.getLayerInterface))
      (. (TrackingEventHandler.getInstance) (removeListener self))
      (. (DestroyedEventHandler.getInstance) (removeListener self))
      (self.list_.clear))
    None)
  (defn setLastDirection [self #^ Direction lastDirection]
    (import org.allbinary.direction.Direction [Direction])
    (setv self.lastDirection lastDirection)
    (setv value (. (self.getLastDirection) (getValue)))
    (when (< value 4)
      (java_super_call (super) "setLastKey" (get self.directionToKeyMap value)))
    None)
  (defn setLastKey [self #^ int lastKey]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (java_super_call (super) "setLastKey" lastKey)
    (cond
      (= (self.getLastKey) Canvas.LEFT)
        (setv self.lastDirection (. (DirectionFactory.getInstance) LEFT))
      (= (self.getLastKey) Canvas.DOWN)
        (setv self.lastDirection (. (DirectionFactory.getInstance) DOWN))
      (= (self.getLastKey) Canvas.UP)
        (setv self.lastDirection (. (DirectionFactory.getInstance) UP))
      (= (self.getLastKey) Canvas.RIGHT)
        (setv self.lastDirection (. (DirectionFactory.getInstance) RIGHT)))
    None)
  (defn getLastDirection [self]
    (import org.allbinary.direction.Direction [Direction])
    (return self.lastDirection))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (java_super_call (super) "toString"))
    (stringBuffer.append " LastDirection: ")
    (stringBuffer.append (. (StringUtil.getInstance) (toString (self.getLastDirection))))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.direction.DirectionalCompositeInterface import DirectionalCompositeInterface
; from org.allbinary.direction.DirectionalInterface import DirectionalInterface
; from org.allbinary.game.combat.destroy.event.DestroyedEvent import DestroyedEvent
; from org.allbinary.game.combat.destroy.event.DestroyedEventHandler import DestroyedEventHandler
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.physics.velocity.BasicVelocityProperties import BasicVelocityProperties
; from org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface import VelocityInterfaceCompositeInterface
; from org.allbinary.game.tracking.TrackingEvent import TrackingEvent
; from org.allbinary.game.tracking.TrackingEventHandler import TrackingEventHandler
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.math.MathUtil import MathUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.logic.util.visitor.Visitor import Visitor
; from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

