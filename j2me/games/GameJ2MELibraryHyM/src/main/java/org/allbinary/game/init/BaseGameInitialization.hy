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
; package org.allbinary.game.init
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.init.GameInitializationInterface [GameInitializationInterface])
(defclass BaseGameInitialization [GameInitializationInterface]
  (setv #^ BaseGameInitialization NULL_BASE_GAME_INITIALIZATION None)
  (defn _init_fields [self]
    (when (not-in "resourceInitializationArray" (vars self))
      (setv self.resourceInitializationArray None))
    (when (not-in "portion" (vars self))
      (setv self.portion 0))
    (when (not-in "initialized" (vars self))
      (setv self.initialized False))
    (setv self.EARLY_RESOURCES 0)
    (setv self.GAME_RESOURCES 1)
    (setv self.EARLY_CHANGABLE_RESOURCES 2)
    (setv self.GAME_CHANGABLE_RESOURCES 3)
    (when (not-in "gameInitialized" (vars self))
      (setv self.gameInitialized False))
    (when (not-in "allLoaded" (vars self))
      (setv self.allLoaded False))
    None)
  (defn __init__ [self #^ (get list ResourceInitialization) resourceInitializationArray #^ int portion]
    (import org.allbinary.game.resource.ResourceInitialization [ResourceInitialization])
    (__class__._init_fields self)
    (setv self.resourceInitializationArray resourceInitializationArray)
    (setv self.portion portion)
    None)
  (defn initKey [self #^ int portion]
    None)
  (defn initKeyMapping [self #^ AbeClientInformationInterface abeClientInformation #^ int portion]
    (import org.allbinary.game.configuration.event.ChangedGameFeatureListener [ChangedGameFeatureListener])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.game.input.PlatformInputMappingFactory [PlatformInputMappingFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (when (. (ChangedGameFeatureListener.getInstance) (isChangedFeature (. (InputFeatureFactory.getInstance) INPUT_MAPPING)))
      (. (PlatformInputMappingFactory.getInstance) (getPersistentInputMappingInstance) (init abeClientInformation))
      (. (ProgressCanvasFactory.getInstance) (addNormalPortion 50 "Game Keys"))
      (. (ChangedGameFeatureListener.getInstance) (remove (. (InputFeatureFactory.getInstance) INPUT_MAPPING))))
    None)
  (defn init [self #^ AbeClientInformationInterface abeClientInformation #^ CommandListener commandListener #^ int level]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.input.PlatformInputMappingFactory [PlatformInputMappingFactory])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput [CompleteMotionGestureInputToGameMotionGestureInput])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.button.CancelTouchButtonInputFactory [CancelTouchButtonInputFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (setv resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
    (when (and (not (java_predicate self "isInitialized")) (or (= level (resourceLoadingLevelFactory.LOAD_ALL.getLevel)) (= level (resourceLoadingLevelFactory.LOAD_EARLY.getLevel))))
      (setv localPortion 40)
      (when (= level (resourceLoadingLevelFactory.LOAD_EARLY.getLevel))
        (setv localPortion 8))
      (self.setInitialized True)
      (self.initKey (self.getPortion))
      (self.initKeyMapping abeClientInformation (self.getPortion))
      (. (GameKeyEventFactory.getInstance) (init))
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas.addNormalPortion localPortion "Game Key Events")
      (. (BasicTouchInputFactory.getInstance) (init (. (PlatformInputMappingFactory.getInstance) (getPersistentInputMappingInstance) (getInputMapping))))
      (CancelTouchButtonInputFactory.getInstance)
      (progressCanvas.addNormalPortion localPortion "Touch Input")
      (. (CompleteMotionGestureInputToGameMotionGestureInput.getInstance) (init))
      (progressCanvas.addNormalPortion localPortion "Motion Input")
      (GameFeatureImageCacheFactory.init)
      (progressCanvas.addNormalPortion localPortion "Image Cache")
      (. (get self.resourceInitializationArray self.EARLY_RESOURCES) (init)))
    None)
  (defn resourceInitialization [self #^ int level]
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (setv resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
    (when (and (self.resourceAnimationChange) (= level (resourceLoadingLevelFactory.LOAD_EARLY.getLevel)))
      (self.clearResources)
      (. (get self.resourceInitializationArray self.EARLY_CHANGABLE_RESOURCES) (init)))
    (when (and (self.resourceAnimationChange) (= level (resourceLoadingLevelFactory.LOAD_ALL.getLevel)))
      (when self.allLoaded
        (self.clearResources))
      (when (= (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (getList) (size)) 0)
        (. (get self.resourceInitializationArray self.EARLY_CHANGABLE_RESOURCES) (init)))
      (. (get self.resourceInitializationArray self.GAME_CHANGABLE_RESOURCES) (init))
      (setv self.allLoaded True))
    None)
  (defn resourceAnimationChange [self]
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.game.configuration.event.ChangedGameFeatureListener [ChangedGameFeatureListener])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (setv changedGameFeatureListener (ChangedGameFeatureListener.getInstance))
    (setv gameConfigurationCentral (GameConfigurationCentral.getInstance))
    (when (changedGameFeatureListener.isChangedGameConfiguration gameConfigurationCentral.SCALE)
      (return True))
    (when (. (ChangedGameFeatureListener.getInstance) (isChangedFeature (. (MainFeatureFactory.getInstance) STATIC)))
      (return True))
    (return False))
  (defn clearResources [self]
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory [FeaturedResourceRelativeRelationshipFactory])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (setv self.allLoaded False)
    (GameFeatureImageCacheFactory.releaseAll)
    (setv featuredAnimationInterfaceFactoryInterfaceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance))
    (featuredAnimationInterfaceFactoryInterfaceFactory.clear)
    (. (FeaturedResourceRelativeRelationshipFactory.getInstance) (clear))
    None)
  (defn setGameInitialized [self #^ bool gameInitialized]
    (setv self.gameInitialized gameInitialized)
    None)
  (defn isGameInitialized [self]
    (return self.gameInitialized))
  (defn getPortion [self]
    (return self.portion))
  (defn setInitialized [self #^ bool initialized]
    (setv self.initialized initialized)
    None)
  (defn isInitialized [self]
    (return self.initialized)))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
; from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.game.input.PlatformInputMappingFactory import PlatformInputMappingFactory
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory import FeaturedResourceRelativeRelationshipFactory
; from org.allbinary.game.resource.ResourceInitialization import ResourceInitialization
; from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.image.GameFeatureImageCacheFactory import GameFeatureImageCacheFactory
; from org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput import CompleteMotionGestureInputToGameMotionGestureInput
; from org.allbinary.input.motion.button.BasicTouchInputFactory import BasicTouchInputFactory
; from org.allbinary.input.motion.button.CancelTouchButtonInputFactory import CancelTouchButtonInputFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
(defn _BaseGameInitialization_NULL_BASE_GAME_INITIALIZATION []
  (import org.allbinary.game.resource.ResourceInitialization [ResourceInitialization])
  (return (BaseGameInitialization (* [None] 0) 0)))

(lazy_static BaseGameInitialization "NULL_BASE_GAME_INITIALIZATION" _BaseGameInitialization_NULL_BASE_GAME_INITIALIZATION)

