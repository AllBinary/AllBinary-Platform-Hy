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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] ScrollOverAtHalfAI [BasicAI]
  (defn __init__ [self ownerLayerInterface gameInput]
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ ownerLayerInterface gameInput))
    None)
  (defn processAI [self allBinaryLayerManager]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (setv x (ownerLayerInterface.getXP))
    (setv y (ownerLayerInterface.getYP))
    (setv halfWidth (ownerLayerInterface.getHalfWidth))
    (setv halfHeight (ownerLayerInterface.getHalfHeight))
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (when (> x (- (displayInfo.getLastWidth) halfWidth))
      (ownerLayerInterface.setPosition (+ halfWidth 1) y (ownerLayerInterface.getZP)))
    (when (> y (- (displayInfo.getLastHeight) halfHeight))
      (ownerLayerInterface.setPosition x (+ halfHeight 1) (ownerLayerInterface.getZP)))
    (when (< x (- halfWidth))
      (ownerLayerInterface.setPosition (- (displayInfo.getLastWidth) halfWidth) y (ownerLayerInterface.getZP)))
    (when (< y (- halfHeight))
      (ownerLayerInterface.setPosition x (- (displayInfo.getLastHeight) halfHeight) (ownerLayerInterface.getZP)))
    None))

; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

