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
; package org.allbinary.data.tables.user.commerce.money.payment
(import __future__ [annotations])
(import random)
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import datetime)
(import java.util.Calendar [Calendar])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityInterface [PaymentEntityInterface])
(defclass [java_inherited_overloads] PaymentEntity [#* (java_bases AbSqlBean PaymentEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName_pPaymentEntity" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName_pPaymentEntity "payment")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName_pPaymentEntity)
    None)
  (defn getLastId [self #^ str userName]
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (return (java_super_call (super) "getLargestIntegerInColumnWhere" PaymentData.ID UserData.USERNAME userName)))
  (defn setDefault [self #^ str userName #^ int index]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentInterface [PaymentInterface])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv updateKeyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (setv whereKeyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (whereKeyAndValue.put UserData.USERNAME userName)
      (setv paymentInterface (self.getDefault userName))
      (when (is-not paymentInterface None)
        (updateKeyAndValue.put (. (EntryData.getInstance) DEFAULT) (. (StringUtil.getInstance) EMPTY_STRING))
        (whereKeyAndValue.put PaymentData.ID (paymentInterface.getId))
        (java_super_call (super) "updateWhere" whereKeyAndValue updateKeyAndValue))
      (updateKeyAndValue.put (. (EntryData.getInstance) DEFAULT) (. (EntryData.getInstance) DEFAULT))
      (whereKeyAndValue.put PaymentData.ID (str index))
      (java_super_call (super) "updateWhere" whereKeyAndValue updateKeyAndValue)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "setDefault"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "setDefault" e))))
    None)
  (defn get [self #^ str userName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.money.payment.Payment [Payment])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentVector (BasicArrayListD))
      (setv keyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (keyAndValue.put UserData.USERNAME userName)
      (setv paymentList (java_super_call (super) "getRows" keyAndValue))
      (setv size (paymentList.size))
      (for [index (range 0 size)]
        (setv paymentHashMap (paymentList.get index))
        (setv payment (Payment paymentHashMap))
        (when (is-not payment None)
          (paymentVector.add payment)))
      (return paymentVector)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.GET e))
        (return None)))
    None)
  (defn getDefault [self #^ str userName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.money.payment.Payment [Payment])
    (import org.allbinary.business.user.commerce.money.payment.PaymentInterface [PaymentInterface])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentHashMap (. (StdUtil.getInstance) (createHashMap)))
      (setv updateKeyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (updateKeyAndValue.put (. (EntryData.getInstance) DEFAULT) (. (EntryData.getInstance) DEFAULT))
      (updateKeyAndValue.put UserData.USERNAME userName)
      (setv paymentHashMap (java_super_call (super) "getRow" updateKeyAndValue))
      (if (is-not paymentHashMap None)
        (do
          (setv payment (Payment paymentHashMap))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
            (self.logUtil.putF self.commonStrings.SUCCESS self "getDefault"))
          (return payment))
        (return None))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "getDefault" e))
        (return None)))
    None)
  (defn remove [self #^ str userName #^ int index]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv whereHashMap (. (StdUtil.getInstance) (createHashMap)))
      (whereHashMap.put UserData.USERNAME userName)
      (whereHashMap.put PaymentData.ID (str index))
      (java_super_call (super) "deleteWhere" whereHashMap)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "remove"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "remove" e))))
    None)
  (defn add [self #^ str userName #^ PaymentInterface paymentInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.money.payment.PaymentInterface [PaymentInterface])
    (import org.allbinary.data.generator.PaymentIdGenerator [PaymentIdGenerator])
    (import org.allbinary.logic.control.crypt.SuperCrypt [SuperCrypt])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv vector (BasicArrayListD))
      (vector.add (. (PaymentIdGenerator) (getNext)))
      (vector.add userName)
      (vector.add (. (StringUtil.getInstance) EMPTY_STRING))
      (vector.add (paymentInterface.getName))
      (vector.add (paymentInterface.getType))
      (vector.add (paymentInterface.getExpiration))
      (setv random (. (random.Random) (randrange SuperCrypt.KEYMAX)))
      (vector.add (. (SuperCrypt random) (encrypt (paymentInterface.getNumber))))
      (vector.add (str (int random)))
      (setv calendar (Calendar.getInstance))
      (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
      (vector.add time)
      (java_super_call (super) "insert" vector)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "add"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "add" e))))
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv entryData (EntryData.getInstance))
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append self.sqlStrings.CREATE_TABLE) (append self.tableName_pPaymentEntity) (append self.sqlStrings.START) (append PaymentData.ID) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL) (append UserData.USERNAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append entryData.DEFAULT) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append PaymentData.NAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append PaymentData.TYPE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append PaymentData.EXPIRATION) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append PaymentData.NUMBER) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append entryData.ENCRYPTION) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append entryData.TIMECREATED) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append PaymentData.ID) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn drop [self]
    (return (java_super_call (super) "dropTable")))
  (defn insert [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (java_super_call (super) "insert" values)
    None)
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable"))))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from java.util.Random import Random
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.commerce.money.payment.Payment import Payment
; from org.allbinary.business.user.commerce.money.payment.PaymentData import PaymentData
; from org.allbinary.business.user.commerce.money.payment.PaymentInterface import PaymentInterface
; from org.allbinary.data.generator.PaymentIdGenerator import PaymentIdGenerator
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.SuperCrypt import SuperCrypt
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

