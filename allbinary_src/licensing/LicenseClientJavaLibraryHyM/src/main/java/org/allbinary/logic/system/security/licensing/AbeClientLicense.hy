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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.system.security.licensing.AbeLicenseInterface [AbeLicenseInterface])
(defclass AbeClientLicense [AbeLicenseInterface]
  (defn _init_fields [self]
    (when (not-in "hashtable" (vars self))
      (setv self.hashtable None))
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "servers" (vars self))
      (setv self.servers None))
    (when (not-in "special" (vars self))
      (setv self.special None))
    (when (not-in "licenseType" (vars self))
      (setv self.licenseType None))
    None)
  (defn __init__ [self #^ (get ABHashtable #(object object)) hashtable]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationData [AbeClientInformationData])
    (import org.allbinary.logic.system.security.licensing.LicenseTypeFactory [LicenseTypeFactory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    (setv abeClientInformationData (AbeClientInformationData.getInstance))
    (setv keyValue (hashtable.get abeClientInformationData.KEY))
    (when (is-not keyValue None)
      (when (isinstance keyValue str)
        (self.hashtable.put abeClientInformationData.KEY keyValue)))
    (setv self.id (hashtable.get abeClientInformationData.LICENSEID))
    (setv vector (hashtable.get abeClientInformationData.LICENSESERVERS))
    (setv self.servers (BasicArrayListD))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (self.servers.add (vector.get index)))
    (setv stringUtil (StringUtil.getInstance))
    (self.setSpecial (stringUtil.getNonNull (hashtable.get abeClientInformationData.SPECIAL)))
    (setv licenseTypeString (stringUtil.getNonNull (hashtable.get abeClientInformationData.LICENSE_TYPE)))
    (setv self.licenseType (. (LicenseTypeFactory.getInstance) (getInstance licenseTypeString)))
    None)
  (defn [staticmethod] hasRequiredKeys [#^ (get ABHashtable #(object object)) resultHashtable]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationData [AbeClientInformationData])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv abeClientInformationData (AbeClientInformationData.getInstance))
    (if (and (resultHashtable.containsKey abeClientInformationData.LICENSEID) (resultHashtable.containsKey abeClientInformationData.LICENSESERVERS) (resultHashtable.containsKey abeClientInformationData.KEY) (resultHashtable.containsKey abeClientInformationData.LICENSE_TYPE))
      (return True)
      (return False))
    None)
  (defn hasKey [self]
    (return (java_predicate self "isValid")))
  (defn getKey [self #^ str keyName]
    (return (self.hashtable.get keyName)))
  (defn getLicenseId [self]
    (return self.id))
  (defn getServers [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.servers))
  (defn isValid [self]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationData [AbeClientInformationData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (not (stringValidationUtil.isEmpty (self.getKey (. (AbeClientInformationData.getInstance) KEY))))
      (return True))
    (return False))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (setv BREAK "<br/>")
    (stringBuffer.append "License Id: ")
    (stringBuffer.append (self.getLicenseId))
    (stringBuffer.append BREAK)
    (stringBuffer.append "Is Valid: ")
    (stringBuffer.appendboolean (java_predicate self "isValid"))
    (stringBuffer.append BREAK)
    (stringBuffer.append "Keys: ")
    (stringBuffer.append (str self.hashtable))
    (stringBuffer.append BREAK)
    (setv serverVector (self.getServers))
    (setv size (serverVector.size))
    (for [index (range 0 size)]
      (setv nextServerString (serverVector.get index))
      (stringBuffer.append "Server: ")
      (stringBuffer.append nextServerString)
      (stringBuffer.append BREAK))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn setSpecial [self #^ str special]
    (setv self.special special)
    None)
  (defn getSpecial [self]
    (return self.special))
  (defn getLicenseType [self]
    (return self.licenseType)))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

