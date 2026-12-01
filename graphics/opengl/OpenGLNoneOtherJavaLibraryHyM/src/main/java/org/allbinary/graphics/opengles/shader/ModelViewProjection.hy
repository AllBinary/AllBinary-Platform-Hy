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
; package org.allbinary.graphics.opengles.shader
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ModelViewProjection []
  (setv #^ ModelViewProjection instance None)
  (defn [staticmethod] getInstance []
    (return ModelViewProjection.instance))
  (defn get [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (. (NullUtil.getInstance) NULL_FLOAT_ARRAY))))

; from org.allbinary.logic.NullUtil import NullUtil
(defn _ModelViewProjection_instance []
  (return (ModelViewProjection)))

(lazy_static ModelViewProjection "instance" _ModelViewProjection_instance)

