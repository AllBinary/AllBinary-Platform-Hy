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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(defclass TouchScreenType []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self name]
    (__class__._init_fields self)
    (setv self.name name)
    None)
  (defn getName [self]
    (return self.name))
  (defn toString [self]
    (return (self.getName)))
  (defn __str__ [self]
    (return (self.toString))))


