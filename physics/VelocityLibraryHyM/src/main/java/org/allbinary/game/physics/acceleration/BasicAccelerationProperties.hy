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
; package org.allbinary.game.physics.acceleration
(import __future__ [annotations])
(defclass BasicAccelerationProperties []
  (defn _init_fields [self]
    (when (not-in "forward" (vars self))
      (setv self.forward 0))
    (when (not-in "reverse" (vars self))
      (setv self.reverse 0))
    None)
  (defn __init__ [self forward reverse]
    (__class__._init_fields self)
    (self.setForward forward)
    (self.setReverse reverse)
    None)
  (defn setReverse [self reverse]
    (setv self.reverse reverse)
    None)
  (defn getReverse [self]
    (return self.reverse))
  (defn setForward [self forward]
    (setv self.forward forward)
    None)
  (defn getForward [self]
    (return self.forward)))


