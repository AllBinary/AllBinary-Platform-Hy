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
; package org.allbinary.image
(import __future__ [annotations])
(defclass IndexedAnimationToImageArrayUtil []
  (defn [staticmethod] getInstance [width height sequentialAnimationInterface]
    (import org.allbinary.image.AnimationFrameToImageUtil [AnimationFrameToImageUtil])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (setv size (sequentialAnimationInterface.getAnimationSize))
    (setv imageArray (* [None] size))
    (for [index (range 0 size)]
      (sequentialAnimationInterface.setFrame index)
      (setv (get imageArray index) (. (AnimationFrameToImageUtil.getInstance) (getInstanceWH width height sequentialAnimationInterface))))
    (return imageArray)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation

