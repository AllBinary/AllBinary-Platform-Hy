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
; package org.allbinary.game.combat.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
(import org.allbinary.layer.BasicLayerProcessor [BasicLayerProcessor])
(defclass [java_inherited_overloads] CombatGameCanvas [AllBinaryGameCanvas]
  (setv #^ (get list BasicLayerProcessor) basicLayerProcessor (* [None] 0))
  (defn __init__ [self #^ CommandListener cmdListener #^ AllBinaryGameLayerManager gameLayerManager #^ HighScoresFactoryInterface highScoresFactoryInterface #^ BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface #^ bool buffered]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.init.BasicBuildGameInitializerFactory [BasicBuildGameInitializerFactory])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.score.HighScoresFactoryInterface [HighScoresFactoryInterface])
    (. (super) (__init__ cmdListener gameLayerManager highScoresFactoryInterface gameInitializationInterfaceFactoryInterface buffered))
    None)
  (defn CombatGameCanvas_init [self]
    (import org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool [DestroyEventCircularStaticPool])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (. (DestroyEventCircularStaticPool.getInstance) (init self))
    (. (ProgressCanvasFactory.getInstance) (addNormalPortion 50 "Destroy Events"))
    None)
  (defn initApp [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (self.CombatGameCanvas_init)
    (java_super_call (super) "initApp" abeClientInformation)
    None)
  (defn initConfigurablePortion [self #^ int portion]
    (import org.allbinary.game.combat.destroy.DestroyedLayerProcessor [DestroyedLayerProcessor])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.game.layer.drop.DropLayerProcessor [DropLayerProcessor])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (DestroyedLayerProcessor.init)
    (. (ProgressCanvasFactory.getInstance) (addNormalPortion portion "Basic Processors"))
    (setv features (Features.getInstance))
    (setv gameFeatureFactory (GameFeatureFactory.getInstance))
    (if (and (features.isFeature gameFeatureFactory.DROPPED_ITEMS) (features.isFeature gameFeatureFactory.DROPPED_ITEMS_FROM_DEATH))
      (do
        (setv CombatGameCanvas.basicLayerProcessor (* [None] 2))
        (CombatGameCanvas.basicLayerProcessor.__setitem__ 0 (DestroyedLayerProcessor.getInstance))
        (CombatGameCanvas.basicLayerProcessor.__setitem__ 1 (DropLayerProcessor.getInstance)))
      (do
        (setv CombatGameCanvas.basicLayerProcessor (* [None] 1))
        (CombatGameCanvas.basicLayerProcessor.__setitem__ 0 (DestroyedLayerProcessor.getInstance))))
    None)
  (defn processPlayingGame [self]
    (java_super_call (super) "processPlayingGame")
    (setv index (len CombatGameCanvas.basicLayerProcessor))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (. (get CombatGameCanvas.basicLayerProcessor index) (process self.gameLayerManager)))
    None)
  (defn cleanupGame [self]
    (import org.allbinary.game.combat.destroy.event.DestroyedEventHandler [DestroyedEventHandler])
    (import org.allbinary.game.layer.identification.GroupLayerManagerListener [GroupLayerManagerListener])
    (java_super_call (super) "cleanupGame")
    (setv index (len CombatGameCanvas.basicLayerProcessor))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (. (get CombatGameCanvas.basicLayerProcessor index) (getList) (clear)))
    (. (GroupLayerManagerListener.getInstance) (clear))
    (. (GroupLayerManagerListener.getInstance) (log))
    (. (DestroyedEventHandler.getInstance) (removeAllListeners))
    (self.cleanupManager)
    None)
  (defn cleanupManager [self]
    (self.gameLayerManager.cleanup)
    None))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.game.combat.destroy.DestroyedLayerProcessor import DestroyedLayerProcessor
; from org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool import DestroyEventCircularStaticPool
; from org.allbinary.game.combat.destroy.event.DestroyedEventHandler import DestroyedEventHandler
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.game.init.BasicBuildGameInitializerFactory import BasicBuildGameInitializerFactory
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.drop.DropLayerProcessor import DropLayerProcessor
; from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
; from org.allbinary.game.score.HighScoresFactoryInterface import HighScoresFactoryInterface
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface

