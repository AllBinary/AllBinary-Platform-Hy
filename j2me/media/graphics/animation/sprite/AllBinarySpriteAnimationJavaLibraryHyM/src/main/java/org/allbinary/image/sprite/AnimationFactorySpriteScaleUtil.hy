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
; package org.allbinary.image.sprite
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AnimationFactorySpriteScaleUtil []
  (setv #^ AnimationFactorySpriteScaleUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.opengles.OpenGLUtil [OpenGLUtil])
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (import org.allbinary.image.opengles.OpenGLESImageExclusionUtil [OpenGLESImageExclusionUtil])
    (import org.allbinary.logic.math.J2SEMath [J2SEMath])
    (import org.allbinary.media.image.ImageScaleUtil [ImageScaleUtil])
    (setv self.imageCache (ImageCacheFactory.getInstance))
    (setv self.imageScaleUtil (ImageScaleUtil.getInstance))
    (setv self.openGLUtil (OpenGLUtil.getInstance))
    (setv self.j2seMath (J2SEMath.getInstance))
    (setv self.openGLESImageExclusionUtil (OpenGLESImageExclusionUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AnimationFactorySpriteScaleUtil.instance))
  (defn createImage [self #^ Image image #^ int width #^ int height #^ int scaleWidth #^ int scaleHeight]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (import org.allbinary.game.layer.SpriteFactory [SpriteFactory])
    (setv spriteFactory (SpriteFactory.getInstance))
    (setv sprite None)
    (setv scaledImage None)
    (if (and (!= scaleWidth 0) (!= scaleHeight 0))
      (do
        (setv scaleX (java_fdiv (float scaleWidth) (float width)))
        (setv scaleY (java_fdiv (float scaleHeight) (float height)))
        (if (or (and (= scaleX 1.0) (= scaleY 1.0)) (or (= scaleX 0.0) (= scaleY 0.0)))
          (do
            (setv scaledImage (self.openGLUtil.addImage image))
            (setv sprite (spriteFactory.createSprite scaledImage width height)))
          (do
            (when (self.openGLESImageExclusionUtil.isCustomScaling image)
              (setv width2 (self.j2seMath.round (- (float scaleWidth) 0.5)))
              (setv height2 (self.j2seMath.round (- (float scaleHeight) 0.5)))
              (setv multiplesOf16Width (java_idiv width2 16))
              (setv by16Width (if (and (<= (setx _jw (* multiplesOf16Width 16)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
              (setv scaleX (if (float width) (/ (float by16Width) (float width)) (java_fdiv (float by16Width) (float width))))
              (setv multiplesOf16Height (java_idiv height2 16))
              (setv by16Height (if (and (<= (setx _jw (* multiplesOf16Height 16)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
              (setv scaleY (if (float height) (/ (float by16Height) (float height)) (java_fdiv (float by16Height) (float height))))
              (when (< scaleWidth width)
                (setv scaleX (* scaleX 2.35)))
              (when (< scaleHeight height)
                (setv scaleY (* scaleY 2.35))))
            (setv scaledImage (self.imageScaleUtil.createImage2 self.imageCache image scaleX 1.0 scaleY 1.0 True))
            (setv sprite (spriteFactory.createSprite scaledImage (java_d2i (* (float width) scaleX)) (java_d2i (* (float height) scaleY)))))))
      (do
        (setv scaledImage (self.openGLUtil.addImage image))
        (setv sprite (spriteFactory.createSprite scaledImage width height))))
    (return sprite)))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from org.allbinary.game.layer.SpriteFactory import SpriteFactory
; from org.allbinary.graphics.opengles.OpenGLUtil import OpenGLUtil
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
; from org.allbinary.image.opengles.OpenGLESImageExclusionUtil import OpenGLESImageExclusionUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.J2SEMath import J2SEMath
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.image.ImageScaleUtil import ImageScaleUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _AnimationFactorySpriteScaleUtil_instance []
  (return (AnimationFactorySpriteScaleUtil)))

(lazy_static AnimationFactorySpriteScaleUtil "instance" _AnimationFactorySpriteScaleUtil_instance)

