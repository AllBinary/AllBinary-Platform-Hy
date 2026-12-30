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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface [UserEmailEventsConfigurationInterface])
(defclass UserEmailEventsConfiguration [UserEmailEventsConfigurationInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "emailEventHashMap" (vars self))
      (setv self.emailEventHashMap None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    (self.init)
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (self.init)
    None)
  (defn init [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv self.emailEventHashMap (. (StdUtil.getInstance) (createHashMap)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF self.commonStrings.CONSTRUCTOR self " Constructor"))
    None)
  (defn getEventConfigurationHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.emailEventHashMap))
  (defn addUserEmailEventConfiguration [self #^ UserEmailEventConfigurationInterface userEmailEventConfigurationInterface]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF (+ "Adding: " (if (is-not (setx _js (userEmailEventConfigurationInterface.log)) None) _js "null")) self "addUserEmailEventConfiguration"))
    (self.emailEventHashMap.put (userEmailEventConfigurationInterface.getName) userEmailEventConfigurationInterface)
    None)
  (defn getEventListener [self #^ AbeClientInformationInterface abeClientInformation #^ UserEmailEventNameData userEmailEventNameData #^ UserInterface userInterface]
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventListenerFactory [UserEmailEventListenerFactory])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface [UserEmailEventListenerInterface])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (setv userEmailEventConfigurationInterface (self.emailEventHashMap.get (str userEmailEventNameData)))
    (return (UserEmailEventListenerFactory.getInstance abeClientInformation userEmailEventConfigurationInterface userInterface))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface import UserEmailEventListenerInterface
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

