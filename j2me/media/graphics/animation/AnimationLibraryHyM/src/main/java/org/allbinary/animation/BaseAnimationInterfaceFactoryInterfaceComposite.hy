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
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass BaseAnimationInterfaceFactoryInterfaceComposite [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (when (not-in "basicAnimationInterfaceFactoryInterfaceArray" (vars self))
      (setv self.basicAnimationInterfaceFactoryInterfaceArray None))
    None)
  (defn __init__ [self basicAnimationInterfaceFactoryInterfaceArray]
    (__class__._init_fields self)
    (setv self.basicAnimationInterfaceFactoryInterfaceArray basicAnimationInterfaceFactoryInterfaceArray)
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (return (. (NullAnimationFactory.getFactoryInstance) (getInstance 0))))
  (defn getBasicAnimationInterfaceFactoryInterfaceArray [self]
    (return self.basicAnimationInterfaceFactoryInterfaceArray))
  (defn setBasicAnimationInterfaceFactoryInterfaceArray [self basicAnimationInterfaceFactoryInterfaceArray]
    (setv self.basicAnimationInterfaceFactoryInterfaceArray basicAnimationInterfaceFactoryInterfaceArray)
    None)
  (defn setInitialScale [self scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.media.ScaleProperties import ScaleProperties

