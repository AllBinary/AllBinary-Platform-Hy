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
; package org.allbinary.logic.communication.smtp.configuration.user.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(defclass UserEmailEventConfigurationMapping [TableMappingInterface]
  (defn _init_fields [self]
    (when (not-in "userEmailEventConfigurationInterface" (vars self))
      (setv self.userEmailEventConfigurationInterface None))
    None)
  (defn __init__ [self #^ UserEmailEventConfigurationInterface userEmailEventConfigurationInterface]
    (__class__._init_fields self)
    (setv self.userEmailEventConfigurationInterface userEmailEventConfigurationInterface)
    None)
  (defn toHashMap [self]
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put UserEmailEventConfigurationData.NAME (self.userEmailEventConfigurationInterface.getName))
    (hashMap.put UserEmailEventConfigurationData.LISTENER_CLASSPATH (self.userEmailEventConfigurationInterface.getEventListenerClassPath))
    (return hashMap))
  (defn getKey [self]
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (return UserEmailEventConfigurationData.NAME))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (vector.add (self.userEmailEventConfigurationInterface.getName))
    (vector.add (self.userEmailEventConfigurationInterface.getEventListenerClassPath))
    (return vector)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil

