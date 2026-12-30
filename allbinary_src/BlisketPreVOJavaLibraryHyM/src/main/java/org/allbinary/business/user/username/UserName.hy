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
; package org.allbinary.business.user.username
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass UserName []
  (setv #^ UserName instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn [staticmethod] getInstance []
    (return UserName.instance))
  (defn _constructor0 [self]
    (__class__._init_fields self)
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (__class__._init_fields self)
    (setv self.userName (hashMap.get UserData.USERNAME))
    None)
  (defn isValid_j0 [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return (self.isValid self.userName))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to validate form" self "isUserNameValid()" e))
        (return False)))
    None)
  (defn get [self]
    (return self.userName))
  (defn isValid_j1 [self #^ str aUserName]
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (setv booleanFactory (BooleanFactory.getInstance))
      (setv valid booleanFactory.TRUE)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VALIDATION))
        (self.logUtil.putF (+ "UserName: " (if (is-not aUserName None) aUserName "null")) self commonStrings.IS_VALID))
      (when (not (. (StringValidationUtil.getInstance) (isValidRequired aUserName 5 UserData.MAXLEN)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VALIDATION))
          (self.logUtil.putF "UserName is invalid" self commonStrings.IS_VALID))
        (setv valid booleanFactory.FALSE))
      (return valid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to validate form" self commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn isValid [self #* args]
    (setv implementation (__class__.__dict__.get (+ "isValid_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (isValid #* args))))
  (defn [staticmethod] getValidationInfo [#^ str aUserName]
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (when (not (. (StringValidationUtil.getInstance) (isValidRequired aUserName 5 UserData.MAXLEN)))
      (return "Please enter a User Name with more than 5 characters.<br/>"))
    (return (. (StringUtil.getInstance) EMPTY_STRING))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _UserName_instance []
  (return (UserName)))

(lazy_static UserName "instance" _UserName_instance)

