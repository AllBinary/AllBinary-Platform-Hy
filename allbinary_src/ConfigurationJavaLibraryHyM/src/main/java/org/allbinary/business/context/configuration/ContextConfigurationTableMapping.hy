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
; package org.allbinary.business.context.configuration
(import __future__ [annotations])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(defclass ContextConfigurationTableMapping [TableMappingInterface]
  (defn _init_fields [self]
    (when (not-in "contextConfigurationInterface" (vars self))
      (setv self.contextConfigurationInterface None))
    None)
  (defn __init__ [self contextConfigurationInterface]
    (__class__._init_fields self)
    (setv self.contextConfigurationInterface contextConfigurationInterface)
    None)
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (return hashMap))
  (defn getKey [self]
    (import org.allbinary.business.context.configuration.ContextConfigurationData [ContextConfigurationData])
    (return (. (ContextConfigurationData.getInstance) NAME)))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (return vector)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil

