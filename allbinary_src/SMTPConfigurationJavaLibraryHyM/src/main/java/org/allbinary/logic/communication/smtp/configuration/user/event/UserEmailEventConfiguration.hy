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
(import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationInterface [UserEmailEventConfigurationInterface])
(defclass UserEmailEventConfiguration [UserEmailEventConfigurationInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "eventListenerClassPath" (vars self))
      (setv self.eventListenerClassPath None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (self.setName (. (StringUtil.getInstance) EMPTY_STRING))
    (self.setEventListenerClassPath (. (StringUtil.getInstance) EMPTY_STRING))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF "New" self " Constructor"))
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (self.setName (hashMap.get UserEmailEventConfigurationData.NAME))
    (self.setEventListenerClassPath (hashMap.get UserEmailEventConfigurationData.LISTENER_CLASSPATH))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF (+ "Log: " (if (is-not (setx _js (self.log)) None) _js "null")) self " Constructor"))
    None)
  (defn getName [self]
    (return self.name))
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn getEventListenerClassPath [self]
    (return self.eventListenerClassPath))
  (defn setEventListenerClassPath [self #^ str eventListenerClassPath]
    (setv self.eventListenerClassPath eventListenerClassPath)
    None)
  (defn log [self]
    (return (+ "\nUser Email Event Log Info:" "\nName: " (if (is-not (setx _js (self.getName)) None) _js "null") "\nEventListenerClassPath: " (if (is-not (setx _js (self.getEventListenerClassPath)) None) _js "null")))))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

