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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface [EmailServerConfigurationInterface])
(defclass EmailServerConfiguration [EmailServerConfigurationInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "accountName" (vars self))
      (setv self.accountName None))
    (when (not-in "password" (vars self))
      (setv self.password None))
    (when (not-in "smtpServer" (vars self))
      (setv self.smtpServer None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.START self commonStrings.CONSTRUCTOR))
    (self.setSmtpServer (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.START self "EmailServerConfiguration(HashMap)"))
    (self.setAccountName (hashMap.get EmailServerConfigurationData.ACCOUNT))
    (self.setPassword (hashMap.get EmailServerConfigurationData.PASSWORD))
    (self.setSmtpServer (hashMap.get EmailServerConfigurationData.SERVER))
    (self.log)
    None)
  (defn _constructor3 [self #^ str account #^ str password #^ str server]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.START self "EmailServerConfiguration(HashMap)"))
    (self.setAccountName account)
    (self.setPassword password)
    (self.setSmtpServer server)
    (self.log)
    None)
  (defn setSmtpServer [self #^ str value]
    (setv self.smtpServer value)
    None)
  (defn getSmtpServer [self]
    (return self.smtpServer))
  (defn getAccountName [self]
    (return self.accountName))
  (defn setAccountName [self #^ str accountName]
    (setv self.accountName accountName)
    None)
  (defn getPassword [self]
    (return self.password))
  (defn setPassword [self #^ str password]
    (setv self.password password)
    None)
  (defn log [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF (str self) self "EmailServerConfiguration"))
    None)
  (defn toString [self]
    (return (+ "Email Server Configuration:\n" "Smtp Server: \n" (if (is-not (setx _js (self.getSmtpServer)) None) _js "null") "\nAccount Name: " (if (is-not (setx _js (self.getAccountName)) None) _js "null") "\nPassword: " (if (is-not (setx _js (self.getPassword)) None) _js "null"))))
  (defn __str__ [self]
    (return (self.toString))))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

