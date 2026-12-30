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
; package org.allbinary.data.tables.user.commerce.money.payment.transaction
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import datetime)
(import java.util.Calendar [Calendar])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityInterface [TransactionResultEntityInterface])
(defclass [java_inherited_overloads] TransactionResultEntity [#* (java_bases AbSqlBean TransactionResultEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName_pTransactionResultEntity" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName_pTransactionResultEntity "vresults")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName_pTransactionResultEntity)
    None)
  (defn remove [self #^ str userName #^ str orderNumber]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv whereHashMap (. (StdUtil.getInstance) (createHashMap)))
      (whereHashMap.put OrderData.ID orderNumber)
      (whereHashMap.put UserData.USERNAME userName)
      (java_super_call (super) "deleteWhere" whereHashMap)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "remove"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "remove" e))))
    None)
  (defn add [self #^ str userName #^ str orderNumber #^ TransactionResultInterface transactionResultInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface [TransactionResultInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv values (BasicArrayListD))
      (values.add orderNumber)
      (values.add userName)
      (values.addAllList (transactionResultInterface.getValues))
      (setv calendar (Calendar.getInstance))
      (setv time (str (int (calendar.getTimeInMillis))))
      (values.add time)
      (values.add time)
      (java_super_call (super) "insert" values)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "add"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "add" e))))
    None)
  (defn getTransactionResultInterface [self #^ str orderNumber]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult [TransactionResult])
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface [TransactionResultInterface])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv resultHashMap (. (StdUtil.getInstance) (createHashMap)))
      (setv updateKeyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (updateKeyAndValue.put OrderData.ID orderNumber)
      (setv resultHashMap (java_super_call (super) "getRow" updateKeyAndValue))
      (if (is-not resultHashMap None)
        (do
          (setv transactionResult (TransactionResult resultHashMap))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
            (self.logUtil.putF self.commonStrings.SUCCESS self "getTransactionResultInterface"))
          (return transactionResult))
        (return None))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "getTransactionResultInterface" e))
        (return None)))
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv paymentTransactionKeysFactory (PaymentTransactionKeysFactory.getInstance))
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append self.sqlStrings.CREATE_TABLE) (append self.tableName_pTransactionResultEntity) (append self.sqlStrings.START) (append OrderData.ID) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append UserData.USERNAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL))
    (. (stringBuffer.append (str paymentTransactionKeysFactory.RESULT)) (append self.sqlTypeStrings.MAX_INT_NOT_NULL) (append (str paymentTransactionKeysFactory.PNREF)) (append self.sqlTypeStrings.TWELVE_CHAR_COLUMN_NOT_NULL))
    (. (stringBuffer.append (str paymentTransactionKeysFactory.RESPMSG)) (append self.sqlTypeStrings.BLOB_NOT_NULL) (append (str paymentTransactionKeysFactory.AUTHCODE)) (append self.sqlTypeStrings.SIX_CHAR_COLUMN_NOT_NULL) (append (str paymentTransactionKeysFactory.AVSADDR)) (append self.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL))
    (. (stringBuffer.append (str paymentTransactionKeysFactory.AVSZIP)) (append self.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL) (append (str paymentTransactionKeysFactory.ORIGRESULT)) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append (str paymentTransactionKeysFactory.STATUS)) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL))
    (. (stringBuffer.append (str paymentTransactionKeysFactory.FRAUDCODE)) (append self.sqlTypeStrings.TWO_INT_NOT_NULL))
    (. (stringBuffer.append (str paymentTransactionKeysFactory.FRAUDMSG)) (append self.sqlTypeStrings.MAX_INT_NOT_NULL))
    (. (stringBuffer.append (str paymentTransactionKeysFactory.ERRCODE)) (append self.sqlTypeStrings.MAX_INT_NOT_NULL))
    (. (stringBuffer.append (str paymentTransactionKeysFactory.SCORE)) (append self.sqlTypeStrings.THREE_INT_NOT_NULL))
    (. (stringBuffer.append (str paymentTransactionKeysFactory.REASON1)) (append self.sqlTypeStrings.FOUR_INT_NOT_NULL) (append (str paymentTransactionKeysFactory.REASON2)) (append self.sqlTypeStrings.FOUR_INT_NOT_NULL) (append (str paymentTransactionKeysFactory.REASON3)))
    (. (stringBuffer.append self.sqlTypeStrings.FOUR_INT_NOT_NULL) (append (str paymentTransactionKeysFactory.EXCEPTION1)) (append self.sqlTypeStrings.FOUR_INT_NOT_NULL) (append (str paymentTransactionKeysFactory.EXCEPTION2)) (append self.sqlTypeStrings.FOUR_INT_NOT_NULL) (append (str paymentTransactionKeysFactory.EXCEPTION3)) (append self.sqlTypeStrings.FOUR_INT_NOT_NULL) (append (str paymentTransactionKeysFactory.EXCEPTION4)) (append self.sqlTypeStrings.FOUR_INT_NOT_NULL) (append (str paymentTransactionKeysFactory.EXCEPTION5)) (append self.sqlTypeStrings.FOUR_INT_NOT_NULL) (append (str paymentTransactionKeysFactory.EXCEPTION6)) (append self.sqlTypeStrings.FOUR_INT_NOT_NULL) (append (str paymentTransactionKeysFactory.EXCEPTION7)) (append self.sqlTypeStrings.FOUR_INT_NOT_NULL) (append (. (EntryData.getInstance) LASTMODIFIED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append (. (EntryData.getInstance) TIMECREATED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append OrderData.ID) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable"))))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.commerce.inventory.order.OrderData import OrderData
; from org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory import PaymentTransactionKeysFactory
; from org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult import TransactionResult
; from org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface import TransactionResultInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

