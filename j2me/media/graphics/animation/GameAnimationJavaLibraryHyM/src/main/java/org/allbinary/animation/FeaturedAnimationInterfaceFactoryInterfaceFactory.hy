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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.resource.FeaturedResourceFactory [FeaturedResourceFactory])
(defclass [java_inherited_overloads] FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedResourceFactory]
  (setv #^ FeaturedAnimationInterfaceFactoryInterfaceFactory INSTANCE None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE))
  (defn getRectangle [self #^ str resource]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (return (self.getRectangleXY resource 0 0)))
  (defn getRectangleXY [self #^ str resource #^ int x #^ int y]
    (import org.allbinary.animation.resource.FeatureResourceAnimationInterfaceFactoryInterface [FeatureResourceAnimationInterfaceFactoryInterface])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv pointFactory (PointFactory.getInstance))
    (setv list_ (self.getList))
    (setv scale (int (. (GameConfigurationCentral.getInstance) SCALE (getValue))))
    (setv size (. (self.getList) (size)))
    (for [index (range 0 size)]
      (setv featureInterface (get list_.objectArray index))
      (when (java_predicate featureInterface "isFeature")
        (setv rectangle (featureInterface.getRectangle resource))
        (when (is-not rectangle RectangleFactory.SINGLETON)
          (return (Rectangle (pointFactory.createXY x y) (>> (* (rectangle.getWidth) scale) 1) (>> (* (rectangle.getHeight) scale) 1))))))
    (raise (Exception (str (. (StringMaker) (append "No rectangle available for current feature selection or Resource: ") (append resource))))))
  (defn getProcedural [self #^ str resource]
    (return (self.getBasicAnimationInterfaceFactoryInstance resource)))
  (defn get [self #^ str resource]
    (return (self.getBasicAnimationInterfaceFactoryInstance resource)))
  (defn getBasicAnimationInterfaceFactoryInstance [self #^ str resource]
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.animation.resource.FeatureResourceAnimationInterfaceFactoryInterface [FeatureResourceAnimationInterfaceFactoryInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv list_ (self.getList))
    (setv resourceTypeAvailableList (BasicArrayListD))
    (setv size (. (self.getList) (size)))
    (setv featureInterface None)
    (setv animationInterfaceFactoryInterface None)
    (for [index (range 0 size)]
      (setv featureInterface (get list_.objectArray index))
      (when (java_predicate featureInterface "isFeature")
        (resourceTypeAvailableList.add featureInterface)
        (setv animationInterfaceFactoryInterface (featureInterface.getBasicAnimationInterfaceFactoryInstance resource))
        (when (is-not animationInterfaceFactoryInterface NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY)
          (return animationInterfaceFactoryInterface))))
    (if (> (resourceTypeAvailableList.size) 0)
      (do
        (setv NO_ANIMATION_AVAILABLE_FROM "No animation available from: ")
        (setv FOR_FACTORIES " factories: ")
        (setv FOR_RESOURCE " for Resource: ")
        (setv HAS_KEY " has: ")
        (setv RESOURCES_LABEL " resources ")
        (setv stringBuffer (StringMaker))
        (stringBuffer.append NO_ANIMATION_AVAILABLE_FROM)
        (stringBuffer.appendint (resourceTypeAvailableList.size))
        (stringBuffer.append (. (CommonSeps.getInstance) FORWARD_SLASH))
        (stringBuffer.appendint size)
        (stringBuffer.append FOR_FACTORIES)
        (setv size2 (resourceTypeAvailableList.size))
        (for [index (range 0 size2)]
          (stringBuffer.append (str (resourceTypeAvailableList.get index)))
          (stringBuffer.append (. (CommonSeps.getInstance) COMMA_SEP)))
        (stringBuffer.append FOR_RESOURCE)
        (stringBuffer.append resource)
        (for [index (range 0 size)]
          (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
          (setv featureInterface (get list_.objectArray index))
          (when (java_predicate featureInterface "isFeature")
            (stringBuffer.append (. (StringUtil.getInstance) (toString featureInterface)))
            (stringBuffer.append HAS_KEY)
            (stringBuffer.appendint (. (featureInterface.getHashtable) (size)))
            (stringBuffer.append RESOURCES_LABEL)))
        (raise (Exception (str stringBuffer))))
      (do
        (setv stringBuffer (StringMaker))
        (for [index (range 0 size)]
          (setv featureInterface (get list_.objectArray index))
          (stringBuffer.append (str featureInterface))
          (stringBuffer.append (. (CommonSeps.getInstance) SPACE)))
        (setv result (str stringBuffer))
        (stringBuffer.delete 0 (stringBuffer.length))
        (raise (Exception (str (. (stringBuffer.append "No feature resource type available for Resource: ") (append resource) (append " Resource Factories Available: ") (append result)))))))
    None))

; from org.allbinary.animation.resource.FeatureResourceAnimationInterfaceFactoryInterface import FeatureResourceAnimationInterfaceFactoryInterface
; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _FeaturedAnimationInterfaceFactoryInterfaceFactory_INSTANCE []
  (return (FeaturedAnimationInterfaceFactoryInterfaceFactory)))

(lazy_static FeaturedAnimationInterfaceFactoryInterfaceFactory "INSTANCE" _FeaturedAnimationInterfaceFactoryInterfaceFactory_INSTANCE)

