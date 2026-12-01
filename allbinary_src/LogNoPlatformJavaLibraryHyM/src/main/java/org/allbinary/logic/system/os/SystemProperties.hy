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
; package org.allbinary.logic.system.os
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
;NoPlatform
(defclass SystemProperties []
  (setv #^ SystemProperties instance None)
  (defn [staticmethod] getInstance []
    (return SystemProperties.instance))
  (defn __init__ [self]
    None)
  (defn getName [self]
    (raise (RuntimeError)))
  (defn getArch [self]
    (raise (RuntimeError)))
  (defn getVersion [self]
    (raise (RuntimeError)))
  (defn getUserHomePath [self]
    (raise (RuntimeError))))

(defn _SystemProperties_instance []
  (return (SystemProperties)))

(lazy_static SystemProperties "instance" _SystemProperties_instance)

