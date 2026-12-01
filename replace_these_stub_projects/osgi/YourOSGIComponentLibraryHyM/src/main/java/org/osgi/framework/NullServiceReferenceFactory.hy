; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.osgi.framework
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NullServiceReferenceFactory []
  (setv #^ NullServiceReferenceFactory instance None)
  (defn _init_fields [self]
    (setv self.NULL_SERVICE_REFERENCE (NullServiceReference))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return NullServiceReferenceFactory.instance)))

(import org.osgi.framework.NullServiceReference [NullServiceReference])
(defn _NullServiceReferenceFactory_instance []
  (return (NullServiceReferenceFactory)))

(lazy_static NullServiceReferenceFactory "instance" _NullServiceReferenceFactory_instance)

