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
; package org.allbinary.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass Processor []
  (setv #^ Processor SINGLETON None)
  (defn [staticmethod] getInstance []
    (return Processor.SINGLETON))
  (defn process [self]
    None)
  (defn processt [self timeDelta]
    None))

(defn _Processor_SINGLETON []
  (return (Processor)))

(lazy_static Processor "SINGLETON" _Processor_SINGLETON)

