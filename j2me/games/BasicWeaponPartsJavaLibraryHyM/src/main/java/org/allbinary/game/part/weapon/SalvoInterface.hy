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
; package org.allbinary.game.part.weapon
; Java interface
(import __future__ [annotations])
(defclass SalvoInterface []
  (defn process [self allbinaryLayerManager angle otherAngle]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (raise (NotImplementedError)))
  (defn processScore [self allbinaryLayerManager angle otherAngle weaponProperties scoreableInterface]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (raise (NotImplementedError))))

; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

