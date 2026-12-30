; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AnimationFactoryImageScaleUtil []
  (setv #^ AnimationFactoryImageScaleUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.media.image.ImageJ2MEScaleUtil [ImageJ2MEScaleUtil])
    (setv self.imageScaleUtil (ImageJ2MEScaleUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AnimationFactoryImageScaleUtil.instance))
  (defn createImage [self #^ Image image #^ int width #^ int height #^ int scaleWidth #^ int scaleHeight]
    (import javax.microedition.lcdui.Image [Image])
    (setv scaledImage None)
    (if (and (!= scaleWidth 0) (!= scaleHeight 0))
      (do
        (setv scaleX (java_fdiv (float scaleWidth) (float width)))
        (setv scaleY (java_fdiv (float scaleHeight) (float height)))
        (if (or (and (= scaleX 1.0) (= scaleY 1.0)) (or (= scaleX 0.0) (= scaleY 0.0)))
          (setv scaledImage image)
          (do
            (setv scaledWidth (java_d2i (* scaleX (float width))))
            (setv scaledHeight (java_d2i (* scaleY (float height))))
            (setv scaledImage (self.imageScaleUtil.scale image scaledWidth scaledHeight)))))
      (setv scaledImage image))
    (return scaledImage))
  (defn processAdjust [self #^ BaseImageAnimationFactory baseImageAnimationFactory]
    (import org.allbinary.animation.image.AnimationFactoryInitializationVisitor [AnimationFactoryInitializationVisitor])
    (import org.allbinary.animation.image.BaseImageAnimationFactory [BaseImageAnimationFactory])
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (setv scaleProperties (baseImageAnimationFactory.getScalePropertiesP))
    (if (and (!= scaleProperties.scaleWidth 0) (!= scaleProperties.scaleHeight 0))
      (do
        (setv animationFactoryInitializationVisitor (baseImageAnimationFactory.getAnimationFactoryInitializationVisitorP))
        (setv scaleX (java_fdiv (float scaleProperties.scaleWidth) (float animationFactoryInitializationVisitor.width)))
        (setv scaleY (java_fdiv (float scaleProperties.scaleHeight) (float animationFactoryInitializationVisitor.height)))
        (if (or (and (= scaleX 1.0) (= scaleY 1.0)) (or (= scaleX 0.0) (= scaleY 0.0)))
          None
          (do
            (setv animationFactoryInitializationVisitor.dx (java_d2i (* (float animationFactoryInitializationVisitor.originalDx) scaleX)))
            (setv animationFactoryInitializationVisitor.dy (java_d2i (* (float animationFactoryInitializationVisitor.originalDy) scaleY))))))
      None)
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.image.AnimationFactoryInitializationVisitor import AnimationFactoryInitializationVisitor
; from org.allbinary.animation.image.BaseImageAnimationFactory import BaseImageAnimationFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.ScaleProperties import ScaleProperties
; from org.allbinary.media.image.ImageJ2MEScaleUtil import ImageJ2MEScaleUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _AnimationFactoryImageScaleUtil_instance []
  (return (AnimationFactoryImageScaleUtil)))

(lazy_static AnimationFactoryImageScaleUtil "instance" _AnimationFactoryImageScaleUtil_instance)

