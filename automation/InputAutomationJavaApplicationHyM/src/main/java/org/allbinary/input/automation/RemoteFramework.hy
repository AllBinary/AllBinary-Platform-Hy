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
; package org.allbinary.input.automation
; Java interface
(import __future__ [annotations])
(defclass RemoteFramework []
  (defn connect [self host]
    (import org.osgi.framework.BundleContext [BundleContext])
    (raise (NotImplementedError)))
  (defn disconnect [self bc]
    (import org.osgi.framework.BundleContext [BundleContext])
    (raise (NotImplementedError)))
  (defn getSystemProperties [self bc]
    (import java.util.Map [Map])
    (import org.osgi.framework.BundleContext [BundleContext])
    (raise (NotImplementedError))))

; from java.util.Map import Map
; from org.osgi.framework.BundleContext import BundleContext

