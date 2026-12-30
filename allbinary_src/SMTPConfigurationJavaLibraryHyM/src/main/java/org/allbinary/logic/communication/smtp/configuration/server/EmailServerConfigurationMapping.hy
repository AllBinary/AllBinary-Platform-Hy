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
; package org.allbinary.logic.communication.smtp.configuration.server
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(defclass EmailServerConfigurationMapping [TableMappingInterface]
  (defn _init_fields [self]
    (when (not-in "emailServerConfigurationInterface" (vars self))
      (setv self.emailServerConfigurationInterface None))
    None)
  (defn __init__ [self #^ EmailServerConfigurationInterface emailServerConfigurationInterface]
    (__class__._init_fields self)
    (setv self.emailServerConfigurationInterface emailServerConfigurationInterface)
    None)
  (defn toHashMap [self]
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put EmailServerConfigurationData.SERVER (self.emailServerConfigurationInterface.getSmtpServer))
    (hashMap.put EmailServerConfigurationData.ACCOUNT (self.emailServerConfigurationInterface.getAccountName))
    (hashMap.put EmailServerConfigurationData.PASSWORD (self.emailServerConfigurationInterface.getPassword))
    (return hashMap))
  (defn getKey [self]
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (return EmailServerConfigurationData.NAME))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (vector.add (self.emailServerConfigurationInterface.getSmtpServer))
    (return vector)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil

