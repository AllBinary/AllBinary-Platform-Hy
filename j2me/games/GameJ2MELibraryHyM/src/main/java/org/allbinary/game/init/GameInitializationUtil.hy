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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameInitializationUtil []
  (setv #^ GameInitializationUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.event.GameInitializedEvent [GameInitializedEvent])
    (setv self.EVENT (GameInitializedEvent self))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn initDemo [self #^ AbeClientInformationInterface abeClientInformation #^ MyCanvas canvas #^ BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface]
    (import org.allbinary.game.configuration.event.ChangedGameFeatureListener [ChangedGameFeatureListener])
    (import org.allbinary.game.configuration.event.GameInitializedEventHandler [GameInitializedEventHandler])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (setv mainFeatureFactory (MainFeatureFactory.getInstance))
    (when (. (ChangedGameFeatureListener.getInstance) (isChangedFeature mainFeatureFactory.STATIC))
      (setv gameInitializationInterface (gameInitializationInterfaceFactoryInterface.getInstance))
      (setv features (Features.getInstance))
      (cond
        (features.isFeature mainFeatureFactory.LOAD_ALL)
          (self.initGame abeClientInformation canvas gameInitializationInterfaceFactoryInterface)
        (features.isFeature mainFeatureFactory.LOAD_ONDEMAND)
          (do
            (setv resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
            (gameInitializationInterface.init abeClientInformation (canvas.getCustomCommandListener) (resourceLoadingLevelFactory.LOAD_EARLY.getLevel))
            (self.EVENT.setResourceLoadingLevel resourceLoadingLevelFactory.LOAD_EARLY))
        True
          (raise (Exception "No Loading Feature Available")))
      (. (GameInitializedEventHandler.getInstance) (fireEvent self.EVENT)))
    None)
  (defn initGame [self #^ AbeClientInformationInterface abeClientInformation #^ MyCanvas canvas #^ BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface]
    (import org.allbinary.game.configuration.event.ChangedGameFeatureListener [ChangedGameFeatureListener])
    (import org.allbinary.game.configuration.event.GameInitializedEventHandler [GameInitializedEventHandler])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (when (. (ChangedGameFeatureListener.getInstance) (isChangedFeature (. (MainFeatureFactory.getInstance) STATIC)))
      (setv gameInitializationInterface (gameInitializationInterfaceFactoryInterface.getInstance))
      (setv resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
      (gameInitializationInterface.init abeClientInformation (canvas.getCustomCommandListener) (resourceLoadingLevelFactory.LOAD_ALL.getLevel))
      (self.EVENT.setResourceLoadingLevel resourceLoadingLevelFactory.LOAD_ALL)
      (. (GameInitializedEventHandler.getInstance) (fireEvent self.EVENT))
      (. (ChangedGameFeatureListener.getInstance) (remove (. (MainFeatureFactory.getInstance) STATIC))))
    None)
  (defn [staticmethod] getInstance []
    (return GameInitializationUtil.instance)))

; from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
; from org.allbinary.game.configuration.event.GameInitializedEvent import GameInitializedEvent
; from org.allbinary.game.configuration.event.GameInitializedEventHandler import GameInitializedEventHandler
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
(defn _GameInitializationUtil_instance []
  (return (GameInitializationUtil)))

(lazy_static GameInitializationUtil "instance" _GameInitializationUtil_instance)

