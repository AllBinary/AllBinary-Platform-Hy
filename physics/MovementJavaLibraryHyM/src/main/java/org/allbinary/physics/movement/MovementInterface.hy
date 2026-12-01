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
; package org.allbinary.physics.movement
; Java interface
(import __future__ [annotations])
(defclass MovementInterface []
  (defn init [self speedBasicDecimal angle otherAngle]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (raise (NotImplementedError)))
  (defn process [self layer]
    (import org.allbinary.game.layer.AllBinaryGameLayer [AllBinaryGameLayer])
    (raise (NotImplementedError)))
  (defn stop [self]
    (raise (NotImplementedError))))

; from org.allbinary.game.layer.AllBinaryGameLayer import AllBinaryGameLayer
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal

