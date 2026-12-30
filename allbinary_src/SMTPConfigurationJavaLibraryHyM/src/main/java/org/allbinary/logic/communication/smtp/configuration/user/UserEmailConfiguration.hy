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
; package org.allbinary.logic.communication.smtp.configuration.user
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface [UserEmailConfigurationInterface])
(defclass UserEmailConfiguration [UserEmailConfigurationInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "userEmailEventsConfigurationInterface" (vars self))
      (setv self.userEmailEventsConfigurationInterface None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration [UserEmailEventsConfiguration])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF self.commonStrings.CONSTRUCTOR self self.commonStrings.CONSTRUCTOR))
    (self.setUserEmailEventsConfigurationInterface (UserEmailEventsConfiguration))
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration [UserEmailEventsConfiguration])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF self.commonStrings.CONSTRUCTOR self self.commonStrings.CONSTRUCTOR))
    (self.setUserEmailEventsConfigurationInterface (UserEmailEventsConfiguration hashMap))
    None)
  (defn getUserEmailEventsConfigurationInterface [self]
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface [UserEmailEventsConfigurationInterface])
    (return self.userEmailEventsConfigurationInterface))
  (defn setUserEmailEventsConfigurationInterface [self #^ UserEmailEventsConfigurationInterface userEmailEventsConfigurationInterface]
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface [UserEmailEventsConfigurationInterface])
    (setv self.userEmailEventsConfigurationInterface userEmailEventsConfigurationInterface)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration import UserEmailEventsConfiguration
; from org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface import UserEmailEventsConfigurationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

