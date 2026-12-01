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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass BaseImageAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.image.AnimationFactoryImageScaleUtil [AnimationFactoryImageScaleUtil])
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (setv self.animationFactoryImageScaleUtil (AnimationFactoryImageScaleUtil.getInstance))
    (when (not-in "image" (vars self))
      (setv self.image None))
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    (when (not-in "sequenceArray" (vars self))
      (setv self.sequenceArray None))
    (when (not-in "animationFactoryInitializationVisitor" (vars self))
      (setv self.animationFactoryInitializationVisitor None))
    (setv self.scaleProperties ScaleProperties.instance)
    None)
  (defn [staticmethod] createFactoryBase [image sequenceArray width height animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (return (BaseImageAnimationFactory image sequenceArray width height 0 0 animationBehaviorFactory)))
  (defn __init__ [self image sequenceArray width height dx dy animationBehaviorFactory]
    (import org.allbinary.animation.image.AnimationFactoryInitializationVisitor [AnimationFactoryInitializationVisitor])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (__class__._init_fields self)
    (setv self.animationFactoryInitializationVisitor (AnimationFactoryInitializationVisitor))
    (setv self.image image)
    (setv self.animationFactoryInitializationVisitor.width width)
    (setv self.animationFactoryInitializationVisitor.height height)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    (setv self.sequenceArray sequenceArray)
    (setv self.animationFactoryInitializationVisitor.dx dx)
    (setv self.animationFactoryInitializationVisitor.dy dy)
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (return (. (NullAnimationFactory.getFactoryInstance) (getInstance instanceId))))
  (defn getImage [self]
    (import javax.microedition.lcdui.Image [Image])
    (return self.image))
  (defn getSequenceArray [self]
    (return self.sequenceArray))
  (defn setInitialScale [self scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (setv self.scaleProperties scaleProperties)
    (if self.scaleProperties.shouldScale
      (do
        (setv self.scaleProperties.scaleWidth (int (* self.animationFactoryInitializationVisitor.width self.scaleProperties.scaleX)))
        (setv self.scaleProperties.scaleHeight (int (* self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleY))))
      None)
    None)
  (defn getAnimationFactoryInitializationVisitorP [self]
    (return self.animationFactoryInitializationVisitor))
  (defn getScalePropertiesP [self]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (return self.scaleProperties))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv commonLabels (CommonLabels.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (java_super_call (super) "toString"))
    (stringBuffer.append commonLabels.HEIGHT_LABEL)
    (stringBuffer.appendint (int (self.image.getHeight)))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append (str self.animationFactoryInitializationVisitor))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.image.AnimationFactoryImageScaleUtil import AnimationFactoryImageScaleUtil
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.ScaleProperties import ScaleProperties
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps

