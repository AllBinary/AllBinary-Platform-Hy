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
; package org.allbinary.logic.communication.smtp.email
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass NewPasswordEmail []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    (when (not-in "userInterface" (vars self))
      (setv self.userInterface None))
    (when (not-in "newPassword" (vars self))
      (setv self.newPassword None))
    None)
  (defn __init__ [self #^ AbeClientInformationInterface abeClientInformation #^ UserInterface userInterface #^ str newPassword]
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    (setv self.userInterface userInterface)
    (setv self.newPassword newPassword)
    None)
  (defn process [self]
    (self.notifyStoreAdmin)
    (self.notifyUser)
    None)
  (defn notifyStoreAdmin [self]
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler [UserEmailEventHandler])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons [AdminUserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.info.AdminEmailInfo [AdminEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.BasicEmailInfo [BasicEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
        (self.logUtil.putF "notifyStoreAdmin" self "notifyStoreAdmin"))
      (setv emailSubject (+ "New Password For User: " (if (is-not (setx _js (self.userInterface.getUserName)) None) _js "null")))
      (setv emailBody (+ "New Password: " (if (is-not self.newPassword None) self.newPassword "null")))
      (setv basicEmailInfo (AdminEmailInfo emailSubject emailBody))
      (setv emailInfo (EmailInfo basicEmailInfo))
      (setv adminUserEmailEventHandler (. (AdminUserEmailEventHandlerSingletons.getInstance) (getInstance self.abeClientInformation UserEmailEventNameData.NEWPASSWORD)))
      (adminUserEmailEventHandler.receiveEmailInfo UserEmailEventNameData.NEWPASSWORD emailInfo)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "emailAdmin" e))))
    None)
  (defn notifyUser [self]
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler [UserEmailEventHandler])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons [UserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.info.AdminEmailInfo [AdminEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.BasicEmailInfo [BasicEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
        (self.logUtil.putF "Email User" self "notifyUser()"))
      (setv subject "New Password")
      (setv body (+ "New Password: " (if (is-not self.newPassword None) self.newPassword "null")))
      (setv basicEmailInfo (AdminEmailInfo subject body))
      (setv emailInfo (EmailInfo basicEmailInfo))
      (setv userEmailEventHandler (. (UserEmailEventHandlerSingletons.getInstance) (getInstance self.abeClientInformation UserEmailEventNameData.NEWPASSWORD self.userInterface)))
      (userEmailEventHandler.receiveEmailInfo UserEmailEventNameData.NEWPASSWORD emailInfo)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "notifyUser" e))
        (raise e)))
    None))

; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler import UserEmailEventHandler
; from org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons import AdminUserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons import UserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.info.AdminEmailInfo import AdminEmailInfo
; from org.allbinary.logic.communication.smtp.info.BasicEmailInfo import BasicEmailInfo
; from org.allbinary.logic.communication.smtp.info.EmailInfo import EmailInfo
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

