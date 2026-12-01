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
; package org.allbinary.logic.system
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PlatformAssetManager []
  (setv #^ PlatformAssetManager instance None)
  (defn [staticmethod] getInstance []
    (return PlatformAssetManager.instance))
  (defn getResourceAsStream [self resource]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (setv resourceUtil (ResourceUtil.getInstance))
    (setv inputStream (resourceUtil.getResourceAsStream resource))
    (return inputStream)))

; from java.io.InputStream import InputStream
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
(defn _PlatformAssetManager_instance []
  (return (PlatformAssetManager)))

(lazy_static PlatformAssetManager "instance" _PlatformAssetManager_instance)

