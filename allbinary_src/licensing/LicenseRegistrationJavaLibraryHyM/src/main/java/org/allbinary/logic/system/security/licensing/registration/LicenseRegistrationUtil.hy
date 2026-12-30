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
; package org.allbinary.logic.system.security.licensing.registration
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LicenseRegistrationUtil []
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] process [#^ AbeClientInformationInterface abeClientInformation #^ str registrationId]
    (import org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration [RegistrationConfiguration])
    (import org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration [RegistrationConfiguration])
    (import org.allbinary.logic.system.security.licensing.registration.XmlRpcRemoteLicenseRegistrationClient [XmlRpcRemoteLicenseRegistrationClient])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.canvas.SpecialMessageUtil [SpecialMessageUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (with [(java_monitor LicenseRegistrationUtil.CLASS_LOCK_OBJECT)]
      (try
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.put (+ (if (is-not (setx _js (. (CommonLabels.getInstance) START_LABEL)) None) _js "null") "License Registration") "LicenseRegistrationUtil" commonStrings.PROCESS)
        (setv registrationConfiguration (RegistrationConfiguration.getInstance))
        (registrationConfiguration.setRegistrationCode registrationId)
        (registrationConfiguration.write)
        (setv hashtable (abeClientInformation.toHashtable))
        (hashtable.put (. (RegistrationConfiguration.getInstance) NAME) registrationId)
        (hashtable.put "message" (. (SpecialMessageUtil.getInstance) (get)))
        (. (XmlRpcRemoteLicenseRegistrationClient abeClientInformation) (get hashtable))
        (except [e Exception]
          (PreLogUtil.putOE "License Registration Exception" "LicenseRegistrationUtil" "License Registration" e))))
    None))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.canvas.SpecialMessageUtil import SpecialMessageUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _LicenseRegistrationUtil_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static LicenseRegistrationUtil "CLASS_LOCK_OBJECT" _LicenseRegistrationUtil_CLASS_LOCK_OBJECT)

