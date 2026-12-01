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
; package org.allbinary.animation.text
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TextChangeListener []
  (setv #^ TextChangeListener instance None)
  (defn [staticmethod] getInstance []
    (return TextChangeListener.instance))
  (defn onMeasure [self]
    None))

(defn _TextChangeListener_instance []
  (return (TextChangeListener)))

(lazy_static TextChangeListener "instance" _TextChangeListener_instance)

