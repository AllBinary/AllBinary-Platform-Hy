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
; package org.allbinary.game.layer
; Java interface
(import __future__ [annotations])
(defclass LayerPlacementInterface []
  (defn getWidth [self]
    (raise (NotImplementedError)))
  (defn getHeight [self]
    (raise (NotImplementedError)))
  (defn getLayerType [self]
    (raise (NotImplementedError)))
  (defn getInstance [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (raise (NotImplementedError))))

; from org.allbinary.util.ABHashtable import ABHashtable

