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
; package org.allbinary.logic.util.cache
(import __future__ [annotations])
(defclass CachePolicy []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "maxTime" (vars self))
      (setv self.maxTime 0))
    (when (not-in "maxSize" (vars self))
      (setv self.maxSize 0))
    None)
  (defn __init__ [self name maxTime maxSize]
    (__class__._init_fields self)
    (setv self.name name)
    (self.setMaxTime maxTime)
    (self.setMaxSize maxSize)
    None)
  (defn getMaxTime [self]
    (return self.maxTime))
  (defn setMaxTime [self maxTime]
    (setv self.maxTime maxTime)
    None)
  (defn getMaxSize [self]
    (return self.maxSize))
  (defn setMaxSize [self maxSize]
    (setv self.maxSize maxSize)
    None)
  (defn getName [self]
    (return self.name)))


