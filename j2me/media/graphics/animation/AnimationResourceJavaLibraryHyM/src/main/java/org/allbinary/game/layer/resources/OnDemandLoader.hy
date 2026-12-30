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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass OnDemandLoader []
  (defn _init_fields [self]
    (when (not-in "onDemandResourcesFactory" (vars self))
      (setv self.onDemandResourcesFactory None))
    (when (not-in "gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory" (vars self))
      (setv self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory None))
    (when (not-in "resourceAnimationInterfaceFactoryInterfaceFactory" (vars self))
      (setv self.resourceAnimationInterfaceFactoryInterfaceFactory None))
    None)
  (defn __init__ [self #^ OnDemandResourcesFactory onDemandResourcesFactory #^ GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory #^ BaseResourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory]
    (import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory [BaseResourceAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.game.layer.GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory [GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory])
    (__class__._init_fields self)
    (setv self.onDemandResourcesFactory onDemandResourcesFactory)
    (setv self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory)
    (setv self.resourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory)
    None)
  (defn init [self #^ ImageCache imageCache #^ int level #^ str loadingString]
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
  (defn initAll [self #^ ImageCache imageCache #^ str loadingString]
    (import org.allbinary.game.layer.resources.OnDemandResources [OnDemandResources])
    (import org.allbinary.image.ImageCache [ImageCache])
    (setv index 0)
    (setv portion 120)
    (setv onDemandResources None)
    (setv onDemandIndex (self.onDemandResourcesFactory.size))
    (while (>= (setx onDemandIndex (if (> onDemandIndex (- 1073741823)) (- onDemandIndex 1) (if (!= onDemandIndex (- 2147483648)) (- onDemandIndex 1) 2147483647))) 0)
      (setv onDemandResources (self.onDemandResourcesFactory.remove onDemandIndex))
      (when (is-not onDemandResources OnDemandResources.NULL_ON_DEMAND_RESOURCES)
        (setv index (onDemandResources.initAt imageCache self.resourceAnimationInterfaceFactoryInterfaceFactory portion loadingString index))))
    None)
  (defn initLevel [self #^ LayerPlacementInterfaceBasicArrayListFactoryInterface layerPlacementInterfaceBasicArrayListFactoryInterface #^ ImageCache imageCache #^ int level #^ str loadingString]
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
    (while (>= (setx onDemandIndex (if (> onDemandIndex (- 1073741823)) (- onDemandIndex 1) (if (!= onDemandIndex (- 2147483648)) (- onDemandIndex 1) 2147483647))) 0)
      (setv onDemandResources (self.onDemandResourcesFactory.remove (get onDemandArray onDemandIndex)))
      (when (is-not onDemandResources OnDemandResources.NULL_ON_DEMAND_RESOURCES)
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

