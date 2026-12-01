; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
; package org.allbinary.logic
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ABSystemWrapper []
  (setv #^ ABSystemWrapper instance None)
  (defn [staticmethod] getInstance []
    (return ABSystemWrapper.instance))
  (defn arraycopy [self src srcPos dest destPos length]
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy src srcPos dest destPos length))
    None)
  (defn currentTimeMillis [self]
    (return (int (* (time.time) 1000)))))

; from jsinterop.annotations.JsType import JsType
(defn _ABSystemWrapper_instance []
  (return (ABSystemWrapper)))

(lazy_static ABSystemWrapper "instance" _ABSystemWrapper_instance)

