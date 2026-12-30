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
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.user.modules.configuration.UserConfigurationInterface [UserConfigurationInterface])
(defclass UserConfiguration [UserConfigurationInterface]
  (defn _init_fields [self]
    (when (not-in "userEmailConfigurationInterface" (vars self))
      (setv self.userEmailConfigurationInterface None))
    (when (not-in "timeCreated" (vars self))
      (setv self.timeCreated None))
    (when (not-in "timeLastModified" (vars self))
      (setv self.timeLastModified None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.business.time.created.TimeCreated [TimeCreated])
    (import org.allbinary.business.time.modified.TimeLastModified [TimeLastModified])
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration [UserEmailConfiguration])
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface [UserEmailConfigurationInterface])
    (__class__._init_fields self)
    (setv self.userEmailConfigurationInterface (UserEmailConfiguration))
    (setv self.timeCreated (TimeCreated 0))
    (setv self.timeLastModified (TimeLastModified 0))
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.time.created.TimeCreated [TimeCreated])
    (import org.allbinary.business.time.modified.TimeLastModified [TimeLastModified])
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration [UserEmailConfiguration])
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface [UserEmailConfigurationInterface])
    (__class__._init_fields self)
    (setv self.userEmailConfigurationInterface (UserEmailConfiguration hashMap))
    (setv self.timeCreated (TimeCreated (hashMap.get (. (EntryData.getInstance) TIMECREATED))))
    (setv self.timeLastModified (TimeLastModified (hashMap.get (. (EntryData.getInstance) LASTMODIFIED))))
    None)
  (defn getUserEmailConfigurationInterface [self]
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface [UserEmailConfigurationInterface])
    (return self.userEmailConfigurationInterface))
  (defn setUserEmailConfigurationInterface [self #^ UserEmailConfigurationInterface userEmailConfigurationInterface]
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface [UserEmailConfigurationInterface])
    (setv self.userEmailConfigurationInterface userEmailConfigurationInterface)
    None)
  (defn getTimeCreated [self]
    (import org.allbinary.business.time.created.TimeCreated [TimeCreated])
    (return self.timeCreated))
  (defn getTimeLastModified [self]
    (import org.allbinary.business.time.modified.TimeLastModified [TimeLastModified])
    (return self.timeLastModified))
  (defn setTimeCreated [self #^ TimeCreated timeCreated]
    (import org.allbinary.business.time.created.TimeCreated [TimeCreated])
    (setv self.timeCreated timeCreated)
    None)
  (defn setTimeLastModified [self #^ TimeLastModified timeLastModified]
    (import org.allbinary.business.time.modified.TimeLastModified [TimeLastModified])
    (setv self.timeLastModified timeLastModified)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.time.created.TimeCreated import TimeCreated
; from org.allbinary.business.time.modified.TimeLastModified import TimeLastModified
; from org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration import UserEmailConfiguration
; from org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface import UserEmailConfigurationInterface

