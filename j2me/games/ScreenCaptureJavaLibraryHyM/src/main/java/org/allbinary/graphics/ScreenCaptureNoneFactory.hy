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
(defclass ScreenCaptureNoneFactory []
  (setv #^ ScreenCapture instance None)
  (defn [staticmethod] getInstance []
    (return ScreenCaptureNoneFactory.instance)))

(defn _ScreenCaptureNoneFactory_instance []
  (import org.allbinary.graphics.ScreenCapture [ScreenCapture])
  (return (ScreenCapture)))

(lazy_static ScreenCaptureNoneFactory "instance" _ScreenCaptureNoneFactory_instance)

