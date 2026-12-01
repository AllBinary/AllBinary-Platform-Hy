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
; package org.allbinary.business.user.modules.configuration
; Java interface
(import __future__ [annotations])
(defclass UserConfigurationInterface []
  (defn getUserEmailConfigurationInterface [self]
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface [UserEmailConfigurationInterface])
    (raise (NotImplementedError)))
  (defn setUserEmailConfigurationInterface [self userEmailConfigurationInterface]
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface [UserEmailConfigurationInterface])
    (raise (NotImplementedError)))
  (defn getTimeCreated [self]
    (import org.allbinary.business.time.created.TimeCreated [TimeCreated])
    (raise (NotImplementedError)))
  (defn getTimeLastModified [self]
    (import org.allbinary.business.time.modified.TimeLastModified [TimeLastModified])
    (raise (NotImplementedError)))
  (defn setTimeCreated [self timeCreated]
    (import org.allbinary.business.time.created.TimeCreated [TimeCreated])
    (raise (NotImplementedError)))
  (defn setTimeLastModified [self timeLastModified]
    (import org.allbinary.business.time.modified.TimeLastModified [TimeLastModified])
    (raise (NotImplementedError))))

; from org.allbinary.business.time.created.TimeCreated import TimeCreated
; from org.allbinary.business.time.modified.TimeLastModified import TimeLastModified
; from org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface import UserEmailConfigurationInterface

