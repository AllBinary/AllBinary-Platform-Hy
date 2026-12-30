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
; package org.allbinary.animation.image.sprite
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass ImageCaptionIndexedAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.image.AnimationFactoryImageScaleUtil [AnimationFactoryImageScaleUtil])
    (import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil [AnimationFactorySpriteScaleUtil])
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (setv self.animationFactoryImageScaleUtil (AnimationFactoryImageScaleUtil.getInstance))
    (setv self.animationFactorySpriteScaleUtil (AnimationFactorySpriteScaleUtil.getInstance))
    (when (not-in "captionImage" (vars self))
      (setv self.captionImage None))
    (when (not-in "spriteMovieImage" (vars self))
      (setv self.spriteMovieImage None))
    (when (not-in "frameWidth" (vars self))
      (setv self.frameWidth 0))
    (when (not-in "frameHeight" (vars self))
      (setv self.frameHeight 0))
    (when (not-in "captionDx" (vars self))
      (setv self.captionDx 0))
    (when (not-in "captionDy" (vars self))
      (setv self.captionDy 0))
    (when (not-in "dx" (vars self))
      (setv self.dx 0))
    (when (not-in "dy" (vars self))
      (setv self.dy 0))
    (when (not-in "time" (vars self))
      (setv self.time 0))
    (when (not-in "soundInterface" (vars self))
      (setv self.soundInterface None))
    (setv self.scaleProperties ScaleProperties.instance)
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    None)
  (defn __init__ [self #^ Image captionImage #^ Image spriteMovieImage #^ Sound soundInterface #^ int frameWidth #^ int frameHeight #^ int captionDx #^ int captionDy #^ int dx #^ int dy #^ int time #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.media.audio.Sound [Sound])
    (__class__._init_fields self)
    (when (is animationBehaviorFactory (AnimationBehaviorFactory.getInstance))
      (ForcedLogUtil.log "Using default AnimationBehaviorFactory with IndexedAnimationFactory" self))
    (setv self.captionImage captionImage)
    (setv self.spriteMovieImage spriteMovieImage)
    (setv self.frameWidth frameWidth)
    (setv self.frameHeight frameHeight)
    (setv self.captionDx captionDx)
    (setv self.captionDy captionDy)
    (setv self.dx dx)
    (setv self.dy dy)
    (setv self.time time)
    (setv self.soundInterface soundInterface)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.sprite.SpriteIndexedAnimation [SpriteIndexedAnimation])
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (import org.allbinary.animation.caption.CaptionIndexedAnimation [CaptionIndexedAnimation])
    (import org.allbinary.animation.image.ImageAnimation [ImageAnimation])
    (import org.allbinary.graphics.color.BasicColorUtil [BasicColorUtil])
    (setv scaledImage (self.animationFactoryImageScaleUtil.createImage self.captionImage (self.captionImage.getWidth) (self.captionImage.getHeight) self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (setv animationInterface (ImageAnimation scaledImage (self.animationBehaviorFactory.getOrCreateInstance)))
    (setv sprite (self.animationFactorySpriteScaleUtil.createImage self.spriteMovieImage self.frameWidth self.frameHeight self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (setv movieIndexedAnimationInterface (SpriteIndexedAnimation sprite self.spriteMovieImage (. (BasicColorUtil.getInstance) ZERO_ARRAY) (self.animationBehaviorFactory.getOrCreateInstance)))
    (setv player (self.soundInterface.getPlayerP))
    (when (is player None)
      (raise (Exception "Sound Was not Initialized")))
    (return (CaptionIndexedAnimation animationInterface movieIndexedAnimationInterface player self.captionDx self.captionDy self.dx self.dy self.time (self.animationBehaviorFactory.getOrCreateInstance))))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (setv self.scaleProperties scaleProperties)
    None))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from javax.microedition.media.Player import Player
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.animation.caption.CaptionIndexedAnimation import CaptionIndexedAnimation
; from org.allbinary.animation.image.ImageAnimation import ImageAnimation
; from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
; from org.allbinary.image.AnimationFactoryImageScaleUtil import AnimationFactoryImageScaleUtil
; from org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil import AnimationFactorySpriteScaleUtil
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.media.ScaleProperties import ScaleProperties
; from org.allbinary.media.audio.Sound import Sound

