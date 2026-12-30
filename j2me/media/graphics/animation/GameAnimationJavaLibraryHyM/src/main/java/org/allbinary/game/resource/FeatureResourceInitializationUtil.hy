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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FeatureResourceInitializationUtil []
  (setv #^ FeatureResourceInitializationUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return FeatureResourceInitializationUtil.instance))
  (defn init [self #^ int level]
    (import org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory [FeaturedResourceRelativeRelationshipFactory])
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF commonStrings.START self commonStrings.INIT)
    (setv featuredResourceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance))
    (featuredResourceFactory.init level)
    (. (FeaturedResourceRelativeRelationshipFactory.getInstance) (init level))
    None))

; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _FeatureResourceInitializationUtil_instance []
  (return (FeatureResourceInitializationUtil)))

(lazy_static FeatureResourceInitializationUtil "instance" _FeatureResourceInitializationUtil_instance)

