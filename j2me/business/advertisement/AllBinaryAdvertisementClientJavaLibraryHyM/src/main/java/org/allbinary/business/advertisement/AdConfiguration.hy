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
; package org.allbinary.business.advertisement
(import __future__ [annotations])
(defclass AdConfiguration []
  (defn _init_fields [self]
    (when (not-in "INNERACTIVE" (vars self))
      (setv self.INNERACTIVE None))
    (when (not-in "LEADBOLT" (vars self))
      (setv self.LEADBOLT None))
    (when (not-in "ADMOB" (vars self))
      (setv self.ADMOB None))
    None)
  (defn __init__ [self advertIdArray]
    (__class__._init_fields self)
    (setv self.INNERACTIVE (get advertIdArray 0))
    (setv self.ADMOB (get advertIdArray 1))
    (setv self.LEADBOLT (get advertIdArray 2))
    None)
  (defn getValidAdSpots [self]
    (import org.allbinary.direction.Direction [Direction])
    (return (* [None] 0)))
  (defn process [self gameState]
    (import org.allbinary.game.state.GameState [GameState])
    None)
  (defn processDemo [self state]
    None)
  (defn setShowAds [self]
    None)
  (defn setToggleAds [self showAds]
    None)
  (defn isShowAds [self]
    (return True)))

; from org.allbinary.direction.Direction import Direction
; from org.allbinary.game.state.GameState import GameState

