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
; package org.allbinary.logic.communication.smtp.event.handler
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass EmailEventHandlerUtil []
  (setv #^ EmailEventHandlerUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return EmailEventHandlerUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getEventHandler [self abeClientInformation userEmailEventNameData userVector]
    (import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler [UserEmailEventHandler])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule [LogUserEmailEventListenerModule])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Returning UserEmailEventHandler for ")
      (stringBuffer.appendint (userVector.size))
      (stringBuffer.append " users.")
      (self.logUtil.putF (str stringBuffer) self "getEventHandler"))
    (setv userEmailEventHandler (UserEmailEventHandler))
    (userEmailEventHandler.addListener (LogUserEmailEventListenerModule))
    (setv size (userVector.size))
    (for [index (range 0 size)]
      (setv userInterface (userVector.get index))
      (setv vector (EmailEventHandlerUtil.getUserEmailEventListenerVector abeClientInformation userEmailEventNameData userInterface))
      (userEmailEventHandler.addListener vector))
    (return userEmailEventHandler))
  (defn [staticmethod] getUserEmailEventListenerVector [abeClientInformation userEmailEventNameData userInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.business.user.modules.configuration.UserConfigurationInterface [UserConfigurationInterface])
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface [UserEmailConfigurationInterface])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface [UserEmailEventsConfigurationInterface])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface [UserEmailEventListenerInterface])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (setv userConfigurationInterface (userInterface.getUserConfigurationInterface))
    (setv userEmailConfigurationInterface (userConfigurationInterface.getUserEmailConfigurationInterface))
    (setv userEmailEventsConfigurationInterface (userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface))
    (setv userEmailEventListenerInterface (userEmailEventsConfigurationInterface.getEventListener abeClientInformation userEmailEventNameData userInterface))
    (setv vector (BasicArrayListD))
    (vector.add userEmailEventListenerInterface)
    (return vector)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.business.user.modules.configuration.UserConfigurationInterface import UserConfigurationInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface import UserEmailConfigurationInterface
; from org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface import UserEmailEventsConfigurationInterface
; from org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface import UserEmailEventListenerInterface
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule import LogUserEmailEventListenerModule
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _EmailEventHandlerUtil_instance []
  (return (EmailEventHandlerUtil)))

(lazy_static EmailEventHandlerUtil "instance" _EmailEventHandlerUtil_instance)

