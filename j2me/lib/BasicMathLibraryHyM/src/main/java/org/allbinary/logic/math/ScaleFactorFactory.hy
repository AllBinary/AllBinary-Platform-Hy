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
; package org.allbinary.logic.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ScaleFactorFactory []
  (setv #^ ScaleFactorFactory instance None)
  (defn _init_fields [self]
    (setv self.DEFAULT_SCALE_FACTOR 10)
    (setv self.DEFAULT_SCALE_VALUE 1024)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ScaleFactorFactory.instance)))

(defn _ScaleFactorFactory_instance []
  (return (ScaleFactorFactory)))

(lazy_static ScaleFactorFactory "instance" _ScaleFactorFactory_instance)

