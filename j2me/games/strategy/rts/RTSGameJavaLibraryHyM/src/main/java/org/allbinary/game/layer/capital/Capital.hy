; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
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
; package org.allbinary.game.layer.capital
(import __future__ [annotations])
(defclass Capital []
  (defn _init_fields [self]
    (when (not-in "value" (vars self))
      (setv self.value 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getTotalMoney [self]
    (return self.value))
  (defn removeMoney [self points]
    (-= self.value points)
    None)
  (defn addMoney [self points]
    (+= self.value points)
    None))


