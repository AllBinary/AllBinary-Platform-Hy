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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.context.configuration.ContextConfigurationInterface [ContextConfigurationInterface])
(defclass ContextConfiguration [ContextConfigurationInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "emailServerConfigurationInterface" (vars self))
      (setv self.emailServerConfigurationInterface None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration [EmailServerConfiguration])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface [EmailServerConfigurationInterface])
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self "ContextConfiguration")
    (self.setEmailServerConfigurationInterface (EmailServerConfiguration))
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration [EmailServerConfiguration])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface [EmailServerConfigurationInterface])
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self "ContextConfiguration(HashMap)")
    (self.setEmailServerConfigurationInterface (EmailServerConfiguration hashMap))
    None)
  (defn getEmailServerConfigurationInterface [self]
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface [EmailServerConfigurationInterface])
    (return self.emailServerConfigurationInterface))
  (defn setEmailServerConfigurationInterface [self #^ EmailServerConfigurationInterface emailServerConfigurationInterface]
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface [EmailServerConfigurationInterface])
    (setv self.emailServerConfigurationInterface emailServerConfigurationInterface)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration import EmailServerConfiguration
; from org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface import EmailServerConfigurationInterface
; from org.allbinary.string.CommonStrings import CommonStrings

