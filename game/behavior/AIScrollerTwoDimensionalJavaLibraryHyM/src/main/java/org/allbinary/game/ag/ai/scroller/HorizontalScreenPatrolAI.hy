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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] HorizontalScreenPatrolAI [BasicAI]
  (setv #^ int SOUND None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "keyDirection" 0))
    (. (vars self) (setdefault "displayInfoSingleton" None))
    (. (vars self) (setdefault "firingX" 0))
    (. (vars self) (setdefault "firedIndex" 0))
    (. (vars self) (setdefault "MAX_FIRE" 0))
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "secondaryPlayerQueue" None))
    (. (vars self) (setdefault "sound" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.keyDirection Canvas.LEFT)
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv self.firingX (self.displayInfoSingleton.getLastHalfWidth))
    (setv self.firedIndex 0)
    (setv self.MAX_FIRE 28)
    (setv self.timeDelayHelper (TimeDelayHelper 240))
    (setv self.secondaryPlayerQueue (SecondaryPlayerQueueFactory.getInstance))
    (when (not-in "sound" (vars self))
      (setv self.sound None))
    None)
  (defn __init__ [self #^ (get ABHashtable #(object object)) hashtable #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.audio.Sound [Sound])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv self.sound (hashtable.get HorizontalScreenPatrolAI.SOUND))
    (when (is self.sound None)
      (raise (Exception "No Sound Provided!!")))
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (java_super_call (super) "processKeyAI" self.keyDirection)
    (when (java_predicate self.timeDelayHelper "isTimeTNT")
      (setv layerInterface (self.getOwnerLayerInterface))
      (setv currentOwnerLayerX (layerInterface.getXP))
      (when (< currentOwnerLayerX (- (layerInterface.getWidth)))
        (setv y (. (MyRandomFactory.getInstance) (getAbsoluteNextIntAllowZero 50)))
        (layerInterface.setPosition (+ (self.displayInfoSingleton.getLastWidth) (layerInterface.getWidth) 50) y (layerInterface.getZP))
        (setv self.firedIndex 0)
        (setv self.firingX (+ (self.displayInfoSingleton.getLastHalfWidth) (. (MyRandomFactory.getInstance) (getNextInt (self.displayInfoSingleton.getLastHalfWidth)))))
        (self.secondaryPlayerQueue.add self.sound))
      (when (and (< currentOwnerLayerX self.firingX) (> currentOwnerLayerX (- (layerInterface.getWidth))))
        (java_super_call (super) "processKeyAI" Canvas.KEY_NUM1)
        (setv gameLayerManager allBinaryLayerManager)
        (setv FIRE (>> (+ (. (gameLayerManager.getGameInfo) (getCurrentLevel)) 12) 2))
        (when (> FIRE self.MAX_FIRE)
          (setv FIRE self.MAX_FIRE))
        (when (> self.firedIndex FIRE)
          (setv self.firedIndex 0)
          (setv self.firingX (- 2147483648)))
        (setv self.firedIndex (if (!= self.firedIndex 2147483647) (+ self.firedIndex 1) (- 2147483648)))))
    None)
  (defn nextDirection [self]
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.media.audio.PlayerQueue import PlayerQueue
; from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
; from org.allbinary.media.audio.Sound import Sound
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _HorizontalScreenPatrolAI_SOUND []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 433))))

(lazy_static HorizontalScreenPatrolAI "SOUND" _HorizontalScreenPatrolAI_SOUND)

