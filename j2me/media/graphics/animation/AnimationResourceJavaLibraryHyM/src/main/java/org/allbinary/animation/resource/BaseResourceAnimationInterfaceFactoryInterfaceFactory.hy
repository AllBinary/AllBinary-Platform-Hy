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
; package org.allbinary.animation.resource
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.animation.resource.FeatureResourceAnimationInterfaceFactoryInterface [FeatureResourceAnimationInterfaceFactoryInterface])
(defclass BaseResourceAnimationInterfaceFactoryInterfaceFactory [FeatureResourceAnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "hashtable" (vars self))
      (setv self.hashtable None))
    (when (not-in "rectangleHashtable" (vars self))
      (setv self.rectangleHashtable None))
    (when (not-in "rectangleArrayOfArraysHashtable" (vars self))
      (setv self.rectangleArrayOfArraysHashtable None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "initialized" (vars self))
      (setv self.initialized False))
    None)
  (defn __init__ [self #^ str name #^ (get ABHashtable #(object object)) hashtable #^ (get ABHashtable #(object object)) rectangleHashtable #^ (get ABHashtable #(object object)) rectangleArrayHashtable]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (__class__._init_fields self)
    (setv self.hashtable hashtable)
    (setv self.rectangleHashtable rectangleHashtable)
    (setv self.rectangleArrayOfArraysHashtable rectangleArrayHashtable)
    (setv self.name name)
    None)
  (defn getName [self]
    (return self.name))
  (defn init [self #^ int level]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF (str (. (StringMaker) (append "Available List of Animations: ") (append (str self.hashtable)))) self commonStrings.INIT)
    (self.setInitialized True)
    None)
  (defn initImageCache [self #^ ImageCache imageCache #^ int level]
    (import org.allbinary.image.ImageCache [ImageCache])
    None)
  (defn add [self #^ str resource #^ BasicAnimationInterfaceFactoryInterface animationInterfaceFactoryInterface]
    (import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface [BasicAnimationInterfaceFactoryInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (when (self.hashtable.containsKey resource)
      (raise (Exception (str (. (StringMaker) (append "Resource Already Created: ") (append resource))))))
    (self.hashtable.put resource animationInterfaceFactoryInterface)
    None)
  (defn getBasicAnimationInterfaceFactoryInstance [self #^ str resource]
    (import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface [BasicAnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (setv basicAnimationInterfaceFactoryInterfaceCanBeNull (self.hashtable.get resource))
    (when (is basicAnimationInterfaceFactoryInterfaceCanBeNull None)
      (return NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY))
    (return basicAnimationInterfaceFactoryInterfaceCanBeNull))
  (defn getRectangle [self #^ str resource]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (setv rectangleCanBeNull (self.rectangleHashtable.get resource))
    (when (is rectangleCanBeNull None)
      (return RectangleFactory.SINGLETON))
    (return rectangleCanBeNull))
  (defn addRectangle [self #^ str resource #^ Rectangle rectangle]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (self.rectangleHashtable.put resource rectangle)
    None)
  (defn getRectangleArrayOfArrays [self #^ str resource]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (setv valueCanBeNull (self.rectangleArrayOfArraysHashtable.get resource))
    (if (is-not valueCanBeNull None)
      (do
        (setv rectangleArrayOfArrays valueCanBeNull)
        (return rectangleArrayOfArrays))
      (return RectangleFactory.ARRAY_OF_ARRAYS))
    None)
  (defn addRectangleArrayOfArrays [self #^ str resource #^ (get list (get list Rectangle)) rectangleArrayOfArrays]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (self.rectangleArrayOfArraysHashtable.put resource rectangleArrayOfArrays)
    None)
  (defn isFeature [self]
    (return False))
  (defn isLoadingLevel [self #^ int level]
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (setv resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
    (if (= level (resourceLoadingLevelFactory.LOAD_ALL.getLevel))
      (return True)
      (return False))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (return (str (. (StringMaker) (append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self)))) (append (. (CommonSeps.getInstance) SEMICOLON)) (append (. (CommonSeps.getInstance) SPACE)) (append self.name)))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return self.hashtable))
  (defn getRectangleHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return self.rectangleHashtable))
  (defn getRectangleArrayOfArraysHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return self.rectangleArrayOfArraysHashtable))
  (defn setInitialized [self #^ bool initialized]
    (setv self.initialized initialized)
    None)
  (defn isInitialized [self]
    (return self.initialized)))

; from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable

