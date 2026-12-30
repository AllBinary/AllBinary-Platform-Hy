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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] ScrollOverAtHalfAI [BasicAI]
  (defn __init__ [self #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ ownerLayerInterface gameInput))
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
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
      (ownerLayerInterface.setPosition (if (and (<= (setx _jw (+ halfWidth 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) y (ownerLayerInterface.getZP)))
    (when (> y (- (displayInfo.getLastHeight) halfHeight))
      (ownerLayerInterface.setPosition x (if (and (<= (setx _jw (+ halfHeight 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (ownerLayerInterface.getZP)))
    (when (< x (if (and (<= (setx _jw (- halfWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (ownerLayerInterface.setPosition (- (displayInfo.getLastWidth) halfWidth) y (ownerLayerInterface.getZP)))
    (when (< y (if (and (<= (setx _jw (- halfHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (ownerLayerInterface.setPosition x (- (displayInfo.getLastHeight) halfHeight) (ownerLayerInterface.getZP)))
    None))

; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

