; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer.geological.resources
(import __future__ [annotations])
(defclass GeologicalResource []
  (defn _init_fields [self]
    (when (not-in "total" (vars self))
      (setv self.total 0))
    (when (not-in "initTotal" (vars self))
      (setv self.initTotal 0))
    None)
  (defn __init__ [self initTotal]
    (__class__._init_fields self)
    (setv self.initTotal initTotal)
    (self.init)
    None)
  (defn init [self]
    (self.setTotal self.initTotal)
    None)
  (defn add [self value]
    (setv max 2147483647)
    (if (> (+ (self.getTotal) value) max)
      (self.setTotal max)
      (self.setTotal (+ (self.getTotal) value)))
    None)
  (defn remove [self value]
    (if (< (- (self.getTotal) value) 0)
      (self.setTotal 0)
      (self.setTotal (- (self.getTotal) value)))
    None)
  (defn getTotal [self]
    (return self.total))
  (defn setTotal [self total]
    (setv self.total total)
    None))


