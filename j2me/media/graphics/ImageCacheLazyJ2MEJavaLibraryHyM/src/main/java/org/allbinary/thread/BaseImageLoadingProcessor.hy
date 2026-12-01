; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.thread
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BaseImageLoadingProcessor []
  (setv #^ BaseImageLoadingProcessor instance None)
  (defn [staticmethod] getInstance []
    (return BaseImageLoadingProcessor.instance))
  (defn runTask [self]
    None))

(defn _BaseImageLoadingProcessor_instance []
  (return (BaseImageLoadingProcessor)))

(lazy_static BaseImageLoadingProcessor "instance" _BaseImageLoadingProcessor_instance)

