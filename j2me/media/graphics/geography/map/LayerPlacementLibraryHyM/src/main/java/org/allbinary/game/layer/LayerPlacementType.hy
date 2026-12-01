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
(import __future__ [annotations])
(defclass LayerPlacementType []
  (defn _init_fields [self]
    (when (not-in "type_" (vars self))
      (setv self.type_ 0))
    None)
  (defn __init__ [self type_]
    (__class__._init_fields self)
    (setv self.type_ type_)
    None)
  (defn getType [self]
    (return self.type_))
  (defn setType [self type_]
    (setv self.type_ type_)
    None))


