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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] BasePatrolAI [BasicAI]
  (setv #^ int MAX_DISTANCE None)
  (setv #^ int DIRECTION_ARRAY None)
  (setv #^ int FIRING_DISTANCE None)
  (setv #^ int SPEED None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "maxDistance" None))
    (. (vars self) (setdefault "currentDistance" 0))
    (. (vars self) (setdefault "xTotalDistance" 0))
    (. (vars self) (setdefault "lastKeyDirection" 0))
    (. (vars self) (setdefault "keyDirection" 0))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (when (not-in "maxDistance" (vars self))
      (setv self.maxDistance None))
    (when (not-in "currentDistance" (vars self))
      (setv self.currentDistance 0))
    (when (not-in "xTotalDistance" (vars self))
      (setv self.xTotalDistance 0))
    (setv self.lastKeyDirection Canvas.RIGHT)
    (setv self.keyDirection Canvas.RIGHT)
    None)
  (defn __init__ [self #^ (get ABHashtable #(object object)) hashtable #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv self.maxDistance (hashtable.get BasePatrolAI.MAX_DISTANCE))
    (setv self.currentDistance (int self.maxDistance))
    None)
  (defn update [self]
    (self.updateTotalDistance)
    (self.changeDirectionIfReachedPacingAreaMax)
    None)
  (defn updateTotalDistance [self]
    (import org.allbinary.game.physics.velocity.BasicVelocityProperties [BasicVelocityProperties])
    (import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface [VelocityInterfaceCompositeInterface])
    (setv velocityInterfaceCompositeInterface (self.getOwnerLayerInterface))
    (setv velocityProperties (velocityInterfaceCompositeInterface.getVelocityProperties))
    (+= self.xTotalDistance (. (velocityProperties.getVelocityXBasicDecimalP) (getScaled)))
    None)
  (defn changeDirectionIfReachedPacingAreaMax [self]
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (setv mathUtil (MathUtil.getInstance))
    (setv totalDistance (mathUtil.abs self.xTotalDistance))
    (when (> totalDistance self.currentDistance)
      (self.nextDirection))
    None)
  (defn nextDirection [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (cond
      (= self.lastKeyDirection Canvas.LEFT)
        (do
          (setv self.keyDirection Canvas.RIGHT)
          (setv self.lastKeyDirection self.keyDirection)
          (setv self.xTotalDistance 0))
      (= self.lastKeyDirection Canvas.RIGHT)
        (do
          (setv self.keyDirection Canvas.LEFT)
          (setv self.lastKeyDirection self.keyDirection)
          (setv self.xTotalDistance 0)))
    None)
  (defn disable [self]
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.physics.velocity.BasicVelocityProperties import BasicVelocityProperties
; from org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface import VelocityInterfaceCompositeInterface
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.math.MathUtil import MathUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _BasePatrolAI_MAX_DISTANCE []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 2))))

(lazy_static BasePatrolAI "MAX_DISTANCE" _BasePatrolAI_MAX_DISTANCE)
(defn _BasePatrolAI_DIRECTION_ARRAY []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 3))))

(lazy_static BasePatrolAI "DIRECTION_ARRAY" _BasePatrolAI_DIRECTION_ARRAY)
(defn _BasePatrolAI_FIRING_DISTANCE []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 4))))

(lazy_static BasePatrolAI "FIRING_DISTANCE" _BasePatrolAI_FIRING_DISTANCE)
(defn _BasePatrolAI_SPEED []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 5))))

(lazy_static BasePatrolAI "SPEED" _BasePatrolAI_SPEED)

