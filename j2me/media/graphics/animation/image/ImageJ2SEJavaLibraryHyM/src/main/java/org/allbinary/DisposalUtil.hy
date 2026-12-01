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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DisposalUtil []
  (setv #^ DisposalUtil instance None)
  (defn [staticmethod] getInstance []
    (return DisposalUtil.instance))
  (defn disposeImage [self image]
    (import javax.microedition.lcdui.Image [Image])
    None)
  (defn disposeResource [self resource]
    (import org.eclipse.swt.graphics.Resource [Resource])
    (when (not (java_predicate resource "isDisposed"))
      (resource.dispose))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.eclipse.swt.graphics.Resource import Resource
(defn _DisposalUtil_instance []
  (return (DisposalUtil)))

(lazy_static DisposalUtil "instance" _DisposalUtil_instance)

