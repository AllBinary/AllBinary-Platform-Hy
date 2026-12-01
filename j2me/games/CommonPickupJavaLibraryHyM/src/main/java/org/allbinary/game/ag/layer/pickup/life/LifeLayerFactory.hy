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
; package org.allbinary.game.ag.layer.pickup.life
(import __future__ [annotations])
(import org.allbinary.layer.AllBinaryLayerFactoryInterface [AllBinaryLayerFactoryInterface])
(defclass LifeLayerFactory [AllBinaryLayerFactoryInterface]
  (defn getInstance [self]
    (import org.allbinary.game.ag.layer.pickup.life.LifeLayer [LifeLayer])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (LifeLayer))))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

