; 
; To change this license header, choose License Headers in Project Properties. 
; To change this template file, choose Tools | Templates 
; and open the template in the editor.  
; Generated Code Do Not Modify
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(defclass TouchButtonResource []
  (defn _init_fields [self]
    (when (not-in "RESOURCE" (vars self))
      (setv self.RESOURCE None))
    (when (not-in "HINT" (vars self))
      (setv self.HINT None))
    None)
  (defn __init__ [self resource hint]
    (__class__._init_fields self)
    (setv self.RESOURCE resource)
    (setv self.HINT hint)
    None))


