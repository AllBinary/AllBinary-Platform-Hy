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
; package org.allbinary.data.tables.user.commerce.money.payment.gateway
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import datetime)
(import java.util.Calendar [Calendar])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityInterface [PaymentGatewayEntityInterface])
(defclass [java_inherited_overloads] PaymentGatewayEntity [#* (java_bases AbSqlBean PaymentGatewayEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName_pPaymentGatewayEntity" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName_pPaymentGatewayEntity "paymentgateways")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName_pPaymentGatewayEntity)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
      (self.logUtil.putF self.commonStrings.CONSTRUCTOR self self.commonStrings.CONSTRUCTOR))
    None)
  (defn add [self #^ PaymentGatewayInterface paymentGatewayInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping [PaymentGatewayEncryptedMapping])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (import org.allbinary.data.generator.PaymentGatewayIdGenerator [PaymentGatewayIdGenerator])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.START self "add"))
      (setv vector (BasicArrayListD))
      (vector.add (. (PaymentGatewayIdGenerator) (getNext)))
      (vector.addAllList (. (PaymentGatewayEncryptedMapping paymentGatewayInterface) (toVector)))
      (setv calendar (Calendar.getInstance))
      (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
      (vector.add time)
      (vector.add time)
      (java_super_call (super) "insert" vector)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.END self "add"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "add" e))))
    None)
  (defn update [self #^ PaymentGatewayInterface paymentGatewayInterface]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping [PaymentGatewayEncryptedMapping])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv calendar (Calendar.getInstance))
      (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
      (paymentGatewayInterface.setLastModified time)
      (setv whereKeyValuePairs (. (StdUtil.getInstance) (createHashMap)))
      (whereKeyValuePairs.put (. (StoreFrontData.getInstance) NAME) (paymentGatewayInterface.getStoreName))
      (whereKeyValuePairs.put (str PaymentGatewayData.NAME) (paymentGatewayInterface.getName))
      (when (is-not (whereKeyValuePairs.get (. (EntryData.getInstance) TIMECREATED)) None)
        (raise (Exception "Don't update TimeCreated for update")))
      (setv updateHashMap (. (PaymentGatewayEncryptedMapping paymentGatewayInterface) (toHashMap)))
      (java_super_call (super) "updateWhere" whereKeyValuePairs updateHashMap)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "update"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "update" e))))
    None)
  (defn getPaymentGatewayInterface [self #^ str storeName #^ BasicPaymentType paymentType]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory [PaymentGatewayInterfaceFactory])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType [BasicPaymentType])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.crypt.SuperCrypt [SuperCrypt])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentGatewayHashMap (. (StdUtil.getInstance) (createHashMap)))
      (setv whereKeyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (whereKeyAndValue.put (. (StoreFrontData.getInstance) NAME) storeName)
      (whereKeyAndValue.put (str PaymentGatewayData.NAME) (paymentType.getName))
      (setv paymentGatewayHashMap (java_super_call (super) "getRow" whereKeyAndValue))
      (if (is-not paymentGatewayHashMap None)
        (do
          (setv userName (paymentGatewayHashMap.get UserData.USERNAME))
          (setv password (paymentGatewayHashMap.get UserData.PASSWORD))
          (setv special1 (paymentGatewayHashMap.get (str PaymentGatewayData.SPECIAL1)))
          (setv special2 (paymentGatewayHashMap.get (str PaymentGatewayData.SPECIAL2)))
          (setv special3 (paymentGatewayHashMap.get (str PaymentGatewayData.SPECIAL3)))
          (setv special4 (paymentGatewayHashMap.get (str PaymentGatewayData.SPECIAL4)))
          (setv special5 (paymentGatewayHashMap.get (str PaymentGatewayData.SPECIAL5)))
          (setv special6 (paymentGatewayHashMap.get (str PaymentGatewayData.SPECIAL6)))
          (setv special7 (paymentGatewayHashMap.get (str PaymentGatewayData.SPECIAL7)))
          (setv special8 (paymentGatewayHashMap.get (str PaymentGatewayData.SPECIAL8)))
          (setv special9 (paymentGatewayHashMap.get (str PaymentGatewayData.SPECIAL9)))
          (setv superCrypt (SuperCrypt PaymentGatewayData.CRYPTNUM))
          (paymentGatewayHashMap.put UserData.USERNAME (superCrypt.decrypt userName))
          (paymentGatewayHashMap.put UserData.PASSWORD (superCrypt.decrypt password))
          (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL1) (superCrypt.decrypt special1))
          (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL2) (superCrypt.decrypt special2))
          (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL3) (superCrypt.decrypt special3))
          (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL4) (superCrypt.decrypt special4))
          (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL5) (superCrypt.decrypt special5))
          (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL6) (superCrypt.decrypt special6))
          (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL7) (superCrypt.decrypt special7))
          (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL8) (superCrypt.decrypt special8))
          (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL9) (superCrypt.decrypt special9))
          (setv paymentGatewayInterface (. (PaymentGatewayInterfaceFactory) (getInstance paymentGatewayHashMap)))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
            (self.logUtil.putF self.commonStrings.SUCCESS self "getPaymentGatewayInterface()"))
          (return paymentGatewayInterface))
        (return (. (PaymentGatewayInterfaceFactory) (getInstance paymentType))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put (+ "Command Failed for paymentType: " (if (is-not (setx _js (paymentType.getName)) None) _js "null")) self "getPaymentGatewayInterface" e))
        (return None)))
    None)
  (defn findPaymentTypeVectorByStore [self #^ str storeName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType [BasicPaymentType])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil [BasicPaymentTypeUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentGatewayNameVector (BasicArrayListD))
      (setv paymentGatewayNameVector (java_super_call (super) "getColumnWhere" (str PaymentGatewayData.NAME) (. (StoreFrontData.getInstance) NAME) storeName))
      (if (is-not paymentGatewayNameVector None)
        (do
          (setv paymentGatewayVector (BasicArrayListD))
          (setv size (paymentGatewayNameVector.size))
          (for [i (range 0 size)]
            (setv paymentTypeString (paymentGatewayNameVector.get i))
            (setv paymentType (. (BasicPaymentTypeUtil.getInstance) (get paymentTypeString)))
            (paymentGatewayVector.add paymentType))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
            (self.logUtil.putF self.commonStrings.SUCCESS self "findPaymentTypeVectorByStore()"))
          (return paymentGatewayVector))
        (return (BasicArrayListD)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "findPaymentTypeVectorByStore" e))
        (return None)))
    None)
  (defn remove [self #^ str storeName #^ BasicPaymentType paymentType]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType [BasicPaymentType])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv whereHashMap (. (StdUtil.getInstance) (createHashMap)))
      (whereHashMap.put (. (StoreFrontData.getInstance) NAME) storeName)
      (whereHashMap.put (str PaymentGatewayData.NAME) (paymentType.getName))
      (java_super_call (super) "deleteWhere" whereHashMap)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "remove"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "remove" e))))
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.CREATE_TABLE)
    (stringBuffer.append self.tableName_pPaymentGatewayEntity)
    (stringBuffer.append self.sqlStrings.START)
    (stringBuffer.append (str PaymentGatewayData.ID))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
    (stringBuffer.append (. (EntryData.getInstance) ENABLE))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (. (StoreFrontData.getInstance) NAME))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.NAME))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append PaymentData.METHOD)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.MODE))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.TESTPROTOCOL))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.TESTSERVER))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.TESTPORT))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.TESTPATH))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SERVERPROTOCOL))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SERVER))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SERVERPORT))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SERVERPATH))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append UserData.USERNAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append UserData.PASSWORD)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.TIMEOUT))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.PROXYPROTOCOL))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.PROXYSERVER))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.PROXYPORT))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.PROXYPATH))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.PROXYUSERNAME))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.PROXYPASSWORD))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.PROXYTIMEOUT))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SPECIAL1))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SPECIAL2))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SPECIAL3))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SPECIAL4))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SPECIAL5))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SPECIAL6))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SPECIAL7))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SPECIAL8))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (str PaymentGatewayData.SPECIAL9))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (. (EntryData.getInstance) LASTMODIFIED))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append (. (EntryData.getInstance) TIMECREATED))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.sqlStrings.PRIMARY_KEY)
    (stringBuffer.append (str PaymentGatewayData.ID))
    (stringBuffer.append self.sqlStrings.END)
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable"))))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.commerce.money.payment.PaymentData import PaymentData
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData import PaymentGatewayData
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping import PaymentGatewayEncryptedMapping
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface import PaymentGatewayInterface
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory import PaymentGatewayInterfaceFactory
; from org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType import BasicPaymentType
; from org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil import BasicPaymentTypeUtil
; from org.allbinary.data.generator.PaymentGatewayIdGenerator import PaymentGatewayIdGenerator
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.SuperCrypt import SuperCrypt
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

