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
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ScreenCaptureFactory []
  (setv #^ ScreenCapture instance None)
  (defn [staticmethod] getInstance []
    (return ScreenCaptureFactory.instance)))

(defn _ScreenCaptureFactory_instance []
  (import org.allbinary.graphics.ScreenCaptureNoneFactory [ScreenCaptureNoneFactory])
  (return (ScreenCaptureNoneFactory.getInstance)))

(lazy_static ScreenCaptureFactory "instance" _ScreenCaptureFactory_instance)

