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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.system.security.licensing.AbeClientInformation [AbeClientInformation])
(defclass [java_inherited_overloads] MobileClientInformation [AbeClientInformation]
  (setv #^ str DESC "Mobile")
  (setv #^ str ANDROID_DESC None)
  (defn __init__ [self name version specialName shortName]
    (import org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil [PartnerIdentifierFileUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (. (super) (__init__ name version (str (. (StringMaker) (append specialName) (append (. (CommonSeps.getInstance) SPACE)) (append (. (PartnerIdentifierFileUtil.getInstance) (get))))) shortName))
    (setv string (self.getSpecialName))
    (setv number (cut string (- (len string) 1) None None))
    (when (is (Integer.getInteger number) None)
      (self.setHardSale False))
    (setv commonStrings (CommonStrings.getInstance))
    (if (java_predicate self "isHardSale")
      (self.logUtil.putF "Use Hard Coded Selling" self commonStrings.CONSTRUCTOR)
      (self.logUtil.putF "Don't Use Hard Coded Selling" self commonStrings.CONSTRUCTOR))
    None)
  (defn toHashtable [self]
    (import org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration [RegistrationConfiguration])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv hashtable (java_super_call (super) "toHashtable"))
    (setv registrationConfiguration (RegistrationConfiguration.getInstance))
    (hashtable.put registrationConfiguration.NAME (registrationConfiguration.getRegistrationCode))
    (return hashtable)))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration import RegistrationConfiguration
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _MobileClientInformation_ANDROID_DESC []
  (return (+ "Android" (str MobileClientInformation.DESC))))

(lazy_static MobileClientInformation "ANDROID_DESC" _MobileClientInformation_ANDROID_DESC)

