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
; package org.allbinary.time
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RendererInitializedStupidTimerFactory []
  (setv #^ StupidTimer instance None)
  (defn [staticmethod] getInstance []
    (return RendererInitializedStupidTimerFactory.instance)))

(defn _RendererInitializedStupidTimerFactory_instance []
  (import org.allbinary.time.StupidTimer [StupidTimer])
  (return (StupidTimer)))

(lazy_static RendererInitializedStupidTimerFactory "instance" _RendererInitializedStupidTimerFactory_instance)

