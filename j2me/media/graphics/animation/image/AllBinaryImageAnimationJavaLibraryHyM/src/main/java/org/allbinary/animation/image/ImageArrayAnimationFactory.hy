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
; package org.allbinary.animation.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass ImageArrayAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (setv self.dx 0)
    (setv self.dy 0)
    (when (not-in "imageArray" (vars self))
      (setv self.imageArray None))
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    None)
  (defn __init__ [self #^ (get list Image) imageArray #^ int dx #^ int dy #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (__class__._init_fields self)
    (setv self.imageArray imageArray)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    (setv self.dx dx)
    (setv self.dy dy)
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.ImageArrayAnimation [ImageArrayAnimation])
    (import org.allbinary.animation.image.AdjustedImageArrayAnimation [AdjustedImageArrayAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (if (or (!= self.dx 0) (!= self.dy 0))
      (return (AdjustedImageArrayAnimation self.imageArray self.dx self.dy (self.animationBehaviorFactory.getOrCreateInstance)))
      (return (ImageArrayAnimation self.imageArray (AnimationBehavior.getInstance))))
    None)
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.media.ScaleProperties import ScaleProperties

