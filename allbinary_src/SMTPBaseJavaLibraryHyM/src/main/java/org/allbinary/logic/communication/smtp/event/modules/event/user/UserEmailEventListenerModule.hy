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
; package org.allbinary.logic.communication.smtp.event.modules.event.user
(import __future__ [annotations])
(import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface [UserEmailEventListenerInterface])
(defclass UserEmailEventListenerModule [UserEmailEventListenerInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "userInterface" (vars self))
      (setv self.userInterface None))
    None)
  (defn __init__ [self userInterface]
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (__class__._init_fields self)
    (setv self.userInterface userInterface)
    None)
  (defn onEmailSendFailure [self emailEvent]
    (import org.allbinary.logic.communication.smtp.BasicEmail [BasicEmail])
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (import org.allbinary.logic.communication.smtp.event.EmailEvent [EmailEvent])
    (import org.allbinary.logic.communication.smtp.queue.EmailQueueFactory [EmailQueueFactory])
    (setv to (self.userInterface.getSecondaryEmail))
    (setv email (BasicEmail (emailEvent.getEmailInfo) to))
    (. (EmailQueueFactory.getInstance) (offer (email.getEmail)))
    None)
  (defn onEmailSendRequest [self emailEvent]
    (import org.allbinary.logic.communication.smtp.BasicEmail [BasicEmail])
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (import org.allbinary.logic.communication.smtp.event.EmailEvent [EmailEvent])
    (import org.allbinary.logic.communication.smtp.queue.EmailQueueFactory [EmailQueueFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF (+ "Add Email To Que For Sending: " (str emailEvent)) self "onEmailSendRequest"))
    (setv to (self.userInterface.getMainEmail))
    (setv email (BasicEmail (emailEvent.getEmailInfo) to))
    (. (EmailQueueFactory.getInstance) (offer (email.getEmail)))
    None))

; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.BasicEmail import BasicEmail
; from org.allbinary.logic.communication.smtp.EmailInterface import EmailInterface
; from org.allbinary.logic.communication.smtp.event.EmailEvent import EmailEvent
; from org.allbinary.logic.communication.smtp.queue.EmailQueueFactory import EmailQueueFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

