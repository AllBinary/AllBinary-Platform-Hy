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
; package org.allbinary.game.layer.resources
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(defclass OnDemandLoader []
  (defn _init_fields [self]
    (when (not-in "onDemandResourcesFactory" (vars self))
      (setv self.onDemandResourcesFactory None))
    (when (not-in "gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory" (vars self))
      (setv self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory None))
    (when (not-in "resourceAnimationInterfaceFactoryInterfaceFactory" (vars self))
      (setv self.resourceAnimationInterfaceFactoryInterfaceFactory None))
    None)
  (defn __init__ [self onDemandResourcesFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory]
    (import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory [BaseResourceAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.game.layer.GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory [GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory])
    (__class__._init_fields self)
    (setv self.onDemandResourcesFactory onDemandResourcesFactory)
    (setv self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory)
    (setv self.resourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory)
    None)
  (defn init [self imageCache level loadingString]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.game.layer.LayerPlacementInterfaceBasicArrayListFactoryInterface [LayerPlacementInterfaceBasicArrayListFactoryInterface])
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (import org.allbinary.image.ImageCache [ImageCache])
    (setv resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
    (cond
      (. (Features.getInstance) (isFeature (. (MainFeatureFactory.getInstance) LOAD_ALL)))
        (do
          (when (java_predicate self.resourceAnimationInterfaceFactoryInterfaceFactory "isInitialized")
            (return))
          (self.initAll imageCache loadingString))
      (!= level (resourceLoadingLevelFactory.LOAD_ALL.getLevel))
        (do
          (setv layerPlacementInterfaceBasicArrayListFactoryInterface (self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.getInstance level))
          (self.initLevel layerPlacementInterfaceBasicArrayListFactoryInterface imageCache level loadingString)))
    None)
  (defn initAll [self imageCache loadingString]
    (import org.allbinary.game.layer.resources.OnDemandResources [OnDemandResources])
    (import org.allbinary.image.ImageCache [ImageCache])
    (setv index 0)
    (setv portion 120)
    (setv onDemandResources None)
    (setv onDemandIndex (self.onDemandResourcesFactory.size))
    (while (>= (setx onDemandIndex (- onDemandIndex 1)) 0)
      (setv onDemandResources (self.onDemandResourcesFactory.remove onDemandIndex))
      (when (!= onDemandResources OnDemandResources.NULL_ON_DEMAND_RESOURCES)
        (setv index (onDemandResources.initAt imageCache self.resourceAnimationInterfaceFactoryInterfaceFactory portion loadingString index))))
    None)
  (defn initLevel [self layerPlacementInterfaceBasicArrayListFactoryInterface imageCache level loadingString]
    (import org.allbinary.game.layer.resources.OnDemandResources [OnDemandResources])
    (import org.allbinary.game.layer.LayerPlacementInterfaceBasicArrayListFactoryInterface [LayerPlacementInterfaceBasicArrayListFactoryInterface])
    (import org.allbinary.image.ImageCache [ImageCache])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv portion 120)
    (setv index 0)
    (setv onDemandArray (layerPlacementInterfaceBasicArrayListFactoryInterface.getOnDemandResources))
    (PreLogUtil.put (str (. (StringMaker) (append commonStrings.START) (appendint (len onDemandArray)))) self "initLevel")
    (setv onDemandResources None)
    (setv onDemandIndex (len onDemandArray))
    (while (>= (setx onDemandIndex (- onDemandIndex 1)) 0)
      (setv onDemandResources (self.onDemandResourcesFactory.remove (get onDemandArray onDemandIndex)))
      (when (!= onDemandResources OnDemandResources.NULL_ON_DEMAND_RESOURCES)
        (setv index (onDemandResources.initAt imageCache self.resourceAnimationInterfaceFactoryInterfaceFactory portion loadingString index))))
    None))

; from org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory import BaseResourceAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.game.layer.GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory import GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
; from org.allbinary.game.layer.LayerPlacementInterfaceBasicArrayListFactoryInterface import LayerPlacementInterfaceBasicArrayListFactoryInterface
; from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings

