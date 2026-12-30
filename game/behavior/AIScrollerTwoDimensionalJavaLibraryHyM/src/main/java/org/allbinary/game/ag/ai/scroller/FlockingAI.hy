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
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] FlockingAI [BasicAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "allowedDistance" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "allowedDistance" (vars self))
      (setv self.allowedDistance 0))
    None)
  (defn __init__ [self #^ (get ABHashtable #(object object)) hashtable #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.ag.ai.scroller.BasePatrolAI [BasePatrolAI])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv allowedDistance (hashtable.get BasePatrolAI.MAX_DISTANCE))
    (setv self.allowedDistance (int allowedDistance))
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.identification.BasicGroupFactory [BasicGroupFactory])
    (import org.allbinary.game.layer.identification.GroupLayerManagerListener [GroupLayerManagerListener])
    (import org.allbinary.game.layer.weapon.WeaponLayer [WeaponLayer])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv maxDistance 0)
    (setv farAllbinaryLayer AllBinaryLayer.NULL_ALLBINARY_LAYER)
    (setv groupLayerManagerListener (GroupLayerManagerListener.getInstance))
    (setv list_ (groupLayerManagerListener.getList (. (BasicGroupFactory.getInstance) ENEMY)))
    (setv size (list_.size))
    (setv allBinaryLayer None)
    (setv ownerLayerInterface None)
    (for [index (range 0 size)]
      (setv allBinaryLayer (list_.get index))
      (when (!= (allBinaryLayer.getType) (WeaponLayer.getStaticType))
        (setv distance (self.getXYDistance allBinaryLayer))
        (when (> distance maxDistance)
          (setv maxDistance distance)
          (setv farAllbinaryLayer allBinaryLayer)
          (when (> distance self.allowedDistance)
            (break)))))
    (when (> maxDistance self.allowedDistance)
      (when (is-not farAllbinaryLayer AllBinaryLayer.NULL_ALLBINARY_LAYER)
        (setv ownerLayerInterface (self.getOwnerLayerInterface))
        (cond
          (< (farAllbinaryLayer.getXP) (ownerLayerInterface.getXP))
            (self.processKeyAI Canvas.LEFT)
          (> (farAllbinaryLayer.getXP) (ownerLayerInterface.getXP))
            (self.processKeyAI Canvas.RIGHT)
          (> (farAllbinaryLayer.getYP) (ownerLayerInterface.getYP))
            (self.processKeyAI Canvas.UP)
          (< (farAllbinaryLayer.getYP) (ownerLayerInterface.getYP))
            (self.processKeyAI Canvas.DOWN))))
    None)
  (defn getXYDistance [self #^ AllBinaryLayer allBinaryLayer]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (setv xTotalDistance (- (+ (allBinaryLayer.getXP) (allBinaryLayer.getHalfWidth)) (+ (ownerLayerInterface.getXP) (ownerLayerInterface.getHalfWidth))))
    (setv yTotalDistance (- (+ (allBinaryLayer.getYP) (allBinaryLayer.getHalfHeight)) (+ (ownerLayerInterface.getYP) (ownerLayerInterface.getHalfHeight))))
    (setv mathUtil (MathUtil.getInstance))
    (setv totalDistance (+ (mathUtil.abs xTotalDistance) (mathUtil.abs yTotalDistance)))
    (return totalDistance)))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.identification.BasicGroupFactory import BasicGroupFactory
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
; from org.allbinary.game.layer.weapon.WeaponLayer import WeaponLayer
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.math.MathUtil import MathUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList

