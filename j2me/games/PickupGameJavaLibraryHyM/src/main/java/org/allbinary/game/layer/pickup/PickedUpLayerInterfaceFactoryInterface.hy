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
; package org.allbinary.game.layer.pickup
; Java interface
(import __future__ [annotations])
(defclass PickedUpLayerInterfaceFactoryInterface []
  (defn getPickedUpLayerType [self]
    (raise (NotImplementedError)))
  (defn getIconLayer [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (raise (NotImplementedError)))
  (defn getAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (raise (NotImplementedError))))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

