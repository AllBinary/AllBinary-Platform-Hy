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
; package org.allbinary.business.user.password
(import __future__ [annotations])
(import random)
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass Password []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "password" (vars self))
      (setv self.password None))
    None)
  (defn __init__ [self #^ str password]
    (__class__._init_fields self)
    (setv self.password password)
    None)
  (defn set [self #^ str value]
    (setv self.password value)
    None)
  (defn get [self]
    (return self.password))
  (defn isValid [self]
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (setv valid True)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VALIDATION))
        (self.logUtil.putF (+ "Password: " (if (is-not self.password None) self.password "null")) self commonStrings.IS_VALID))
      (when (not (. (StringValidationUtil.getInstance) (isValidRequired self.password 6 UserData.MAXLEN)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VALIDATION))
          (self.logUtil.putF "Password is invalid" self commonStrings.IS_VALID))
        (setv valid False))
      (return valid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VALIDATIONERROR))
          (self.logUtil.put "Failed to validate form" "Password" commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn getValidationInfo [self]
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (when (not (. (StringValidationUtil.getInstance) (isValidRequired self.password 6 UserData.MAXLEN)))
      (return "Please enter a Password with more than 6 characters.<br />"))
    (setv stringUtil (StringUtil.getInstance))
    (return stringUtil.EMPTY_STRING))
  (defn toVector [self #^ str secret]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.control.crypt.SuperCrypt [SuperCrypt])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.password (. (StringUtil.getInstance) (getNonNull self.password)))
    (setv random (. (random.Random) (randrange SuperCrypt.KEYMAX)))
    (setv vector (BasicArrayListD))
    (vector.add (str (int random)))
    (vector.add secret)
    (vector.add (. (SuperCrypt random) (encrypt self.password)))
    (return vector))
  (defn toHashMap [self #^ str secret]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.crypt.SuperCrypt [SuperCrypt])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.password (. (StringUtil.getInstance) (getNonNull self.password)))
    (setv values (. (StdUtil.getInstance) (createHashMap)))
    (setv random (. (random.Random) (randrange SuperCrypt.KEYMAX)))
    (values.put (. (EntryData.getInstance) ENCRYPTION) (str (int random)))
    (values.put UserData.SECRET secret)
    (values.put UserData.PASSWORD (. (SuperCrypt random) (encrypt self.password)))
    (return values)))

; from java.util.HashMap import HashMap
; from java.util.Random import Random
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.SuperCrypt import SuperCrypt
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

