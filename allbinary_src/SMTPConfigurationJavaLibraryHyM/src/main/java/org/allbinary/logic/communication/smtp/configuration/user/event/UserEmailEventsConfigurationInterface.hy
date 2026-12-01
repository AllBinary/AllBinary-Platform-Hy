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
; Java interface
(import __future__ [annotations])
(defclass UserEmailEventsConfigurationInterface []
  (defn getEventConfigurationHashMap [self]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError)))
  (defn addUserEmailEventConfiguration [self userEmailEventConfigurationInterface]
    (raise (NotImplementedError)))
  (defn getEventListener [self abeClientInformation userEmailEventNameData userInterface]
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface [UserEmailEventListenerInterface])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface import UserEmailEventListenerInterface
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface

