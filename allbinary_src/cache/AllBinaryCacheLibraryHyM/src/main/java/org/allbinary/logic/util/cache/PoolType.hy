; 
; AllBinary Open License Version 1 
; Copyright (c) 2007 AllBinary 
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
(defclass PoolType []
  (defn _init_fields [self]
    (when (not-in "cacheType" (vars self))
      (setv self.cacheType None))
    None)
  (defn __init__ [self cacheType]
    (__class__._init_fields self)
    (setv self.cacheType cacheType)
    None)
  (defn getCacheType [self]
    (return self.cacheType))
  (defn toString [self]
    (setv POOL_TYPE "PoolType: ")
    (return (+ POOL_TYPE (str (self.getCacheType)))))
  (defn __str__ [self]
    (return (self.toString))))


