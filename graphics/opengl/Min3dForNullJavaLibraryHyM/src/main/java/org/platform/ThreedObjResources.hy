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
; package org.platform
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ThreedObjResources []
  (setv #^ ThreedObjResources instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ThreedObjResources.instance))
  (defn get [self resourceName]
    (setv resourceName2 (self.hashtable.get resourceName))
    (when (is-not resourceName2 None)
      (return resourceName2))
    (return resourceName)))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _ThreedObjResources_instance []
  (return (ThreedObjResources)))

(lazy_static ThreedObjResources "instance" _ThreedObjResources_instance)

