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
; package org.allbinary.game.resource
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass FeaturedResourceFactory []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.list_ (BasicArrayListD))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.ANIMATION_FEATURES "Animation Features: Vector: ")
    (setv self.IMAGE_LABEL " Image: ")
    (setv self.IMAGE_GRAPHICS_ARRAY "Image Array: ")
    (setv self.IMAGE_GRAPHICS_ROTATION "Image Rotate: ")
    (setv self.SPRITE_QUARTER " Sprite Quarter: ")
    (setv self.SPRITE_FULL " Sprite Full: ")
    (setv self.IS_LOADING_LEVEL_LABEL " isLoadingLevel ")
    (setv self.IS_FEATURE " isFeature: ")
    (setv self.GAME_FEATURE_CONTROLLED "GameFeatureControlledInterface: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self #^ int level]
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureControlledInterface [GameFeatureControlledInterface])
    (import org.allbinary.game.configuration.feature.GraphicsFeatureFactory [GraphicsFeatureFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv size (self.list_.size))
    (for [index (range 0 size)]
      (setv featureInterface (get self.list_.objectArray index))
      (setv isLoadingLevel (featureInterface.isLoadingLevel level))
      (setv isFeature (java_predicate featureInterface "isFeature"))
      (self.logUtil.putF (str (. (StringMaker) (append self.GAME_FEATURE_CONTROLLED) (append (str featureInterface)) (append self.IS_LOADING_LEVEL_LABEL) (append (. (ResourceLoadingLevelFactory.getInstance) (getLevelString level))) (append (. (CommonSeps.getInstance) COLON_SEP)) (appendboolean isLoadingLevel) (append self.IS_FEATURE) (appendboolean isFeature))) self self.commonStrings.INIT)
      (when (and isLoadingLevel isFeature)
        (featureInterface.init level)))
    (setv features (Features.getInstance))
    (setv graphicsFeatureFactory (GraphicsFeatureFactory.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.ANIMATION_FEATURES)
    (stringBuffer.appendboolean (features.isFeature graphicsFeatureFactory.VECTOR_GRAPHICS))
    (stringBuffer.append self.IMAGE_LABEL)
    (stringBuffer.appendboolean (features.isFeature graphicsFeatureFactory.IMAGE_GRAPHICS))
    (self.logUtil.putF (str stringBuffer) self self.commonStrings.INIT)
    (when (features.isFeature graphicsFeatureFactory.IMAGE_GRAPHICS)
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append self.IMAGE_GRAPHICS_ARRAY)
      (stringBuffer.appendboolean (features.isFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
      (stringBuffer.append self.IMAGE_GRAPHICS_ROTATION)
      (stringBuffer.appendboolean (features.isFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
      (stringBuffer.append self.SPRITE_QUARTER)
      (stringBuffer.appendboolean (features.isFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS))
      (stringBuffer.append self.SPRITE_FULL)
      (stringBuffer.appendboolean (features.isFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS))
      (self.logUtil.putF (str stringBuffer) self self.commonStrings.INIT))
    None)
  (defn clear [self]
    (self.list_.clear)
    None)
  (defn add [self #^ GameFeatureControlledInterface featureInterface]
    (import org.allbinary.game.configuration.feature.GameFeatureControlledInterface [GameFeatureControlledInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (append (. (StringUtil.getInstance) (toString featureInterface))))) self self.commonStrings.ADD)
    (self.list_.add featureInterface)
    None)
  (defn getList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_)))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureControlledInterface import GameFeatureControlledInterface
; from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

