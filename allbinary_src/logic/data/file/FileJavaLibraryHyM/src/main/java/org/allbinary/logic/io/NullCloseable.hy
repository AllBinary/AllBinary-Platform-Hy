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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.io.Closeable [Closeable])
(defclass NullCloseable [Closeable]
  (setv #^ NullCloseable NULL_CLOSEABLE None)
  (defn close [self]
    None))

; from java.io.IOException import IOException
(defn _NullCloseable_NULL_CLOSEABLE []
  (return (NullCloseable)))

(lazy_static NullCloseable "NULL_CLOSEABLE" _NullCloseable_NULL_CLOSEABLE)

