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
; package org.allbinary.animation.vector
(import __future__ [annotations])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass LineAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (when (not-in "basicColor" (vars self))
      (setv self.basicColor None))
    None)
  (defn __init__ [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (__class__._init_fields self)
    (setv self.basicColor basicColor)
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.vector.LineAnimation [LineAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (return (LineAnimation self.basicColor)))
  (defn setInitialScale [self scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.media.ScaleProperties import ScaleProperties

