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
; package org.allbinary.business.installer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.communication.sql.AbDatabaseManagement [AbDatabaseManagement])
;Warning you must have sql root access
(defclass [java_inherited_overloads] InitDbCrypted [AbDatabaseManagement]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "userDbInitInfo" None))
    (. (vars self) (setdefault "inventoryDbInitInfo" None))
    (. (vars self) (setdefault "historyDbInitInfo" None))
    (. (vars self) (setdefault "staticpagesDbInitInfo" None))
    (. (vars self) (setdefault "logDbInitInfo" None))
    (. (vars self) (setdefault "SQL_FILE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "userDbInitInfo" (vars self))
      (setv self.userDbInitInfo None))
    (when (not-in "inventoryDbInitInfo" (vars self))
      (setv self.inventoryDbInitInfo None))
    (when (not-in "historyDbInitInfo" (vars self))
      (setv self.historyDbInitInfo None))
    (when (not-in "staticpagesDbInitInfo" (vars self))
      (setv self.staticpagesDbInitInfo None))
    (when (not-in "logDbInitInfo" (vars self))
      (setv self.logDbInitInfo None))
    (setv self.SQL_FILE "initWeblisket.sql")
    None)
  (defn __init__ [self #^ DatabaseConnectionInfoInterface databaseConnectionInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.DatabaseConnectionInfoInterface [DatabaseConnectionInfoInterface])
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (. (super) (__init__ databaseConnectionInfoInterface))
    (__class__._init_fields self)
    None)
  (defn addUsers [self]
    (import org.allbinary.business.init.db.HistoryDbInitInfo [HistoryDbInitInfo])
    (import org.allbinary.business.init.db.InventoryDbInitInfo [InventoryDbInitInfo])
    (import org.allbinary.business.init.db.LogDbInitInfo [LogDbInitInfo])
    (import org.allbinary.business.init.db.StaticPagesDbInitInfo [StaticPagesDbInitInfo])
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (try
      (self.logUtil.putF self.commonStrings.START self self.METHOD_ADD_USERS)
      (setv self.userDbInitInfo (UserDbInitInfo))
      (setv self.inventoryDbInitInfo (InventoryDbInitInfo))
      (setv self.historyDbInitInfo (HistoryDbInitInfo))
      (setv self.staticpagesDbInitInfo (StaticPagesDbInitInfo))
      (setv self.logDbInitInfo (LogDbInitInfo))
      (setv CUSTOMERDB (self.userDbInitInfo.getName))
      (setv CUSTOMERDBUSER (self.userDbInitInfo.getUserName))
      (setv CUSTOMERDBPASSWORD (self.userDbInitInfo.getPassword))
      (when (not (self.addDbUser CUSTOMERDB CUSTOMERDBUSER CUSTOMERDBPASSWORD))
        (self.logUtil.putF (+ (if (is-not self.UNABLE_TO_CREATE_USER None) self.UNABLE_TO_CREATE_USER "null") (if (is-not CUSTOMERDBUSER None) CUSTOMERDBUSER "null")) self self.METHOD_ADD_USERS)
        (return False))
      (setv INVENTORYDB (self.inventoryDbInitInfo.getName))
      (setv INVENTORYDBUSER (self.inventoryDbInitInfo.getUserName))
      (setv INVENTORYDBPASSWORD (self.inventoryDbInitInfo.getPassword))
      (when (not (self.addDbUser INVENTORYDB INVENTORYDBUSER INVENTORYDBPASSWORD))
        (self.logUtil.putF (+ (if (is-not self.UNABLE_TO_CREATE_USER None) self.UNABLE_TO_CREATE_USER "null") (if (is-not INVENTORYDBUSER None) INVENTORYDBUSER "null")) self self.METHOD_ADD_USERS)
        (return False))
      (setv HISTORYDB (self.historyDbInitInfo.getName))
      (setv HISTORYDBUSER (self.historyDbInitInfo.getUserName))
      (setv HISTORYDBPASSWORD (self.historyDbInitInfo.getPassword))
      (when (not (self.addDbUser HISTORYDB HISTORYDBUSER HISTORYDBPASSWORD))
        (self.logUtil.putF (+ (if (is-not self.UNABLE_TO_CREATE_USER None) self.UNABLE_TO_CREATE_USER "null") (if (is-not HISTORYDBUSER None) HISTORYDBUSER "null")) self self.METHOD_ADD_USERS)
        (return False))
      (setv STATICPAGESDB (self.staticpagesDbInitInfo.getName))
      (setv STATICPAGESDBUSER (self.staticpagesDbInitInfo.getUserName))
      (setv STATICPAGESDBPASSWORD (self.staticpagesDbInitInfo.getPassword))
      (when (not (self.addDbUser STATICPAGESDB STATICPAGESDBUSER STATICPAGESDBPASSWORD))
        (self.logUtil.putF (+ (if (is-not self.UNABLE_TO_CREATE_USER None) self.UNABLE_TO_CREATE_USER "null") (if (is-not STATICPAGESDBUSER None) STATICPAGESDBUSER "null")) self self.METHOD_ADD_USERS)
        (return False))
      (setv LOGDB (self.logDbInitInfo.getName))
      (setv LOGDBUSER (self.logDbInitInfo.getUserName))
      (setv LOGDBPASSWORD (self.logDbInitInfo.getPassword))
      (when (not (self.addDbUser LOGDB LOGDBUSER LOGDBPASSWORD))
        (self.logUtil.putF (+ (if (is-not self.UNABLE_TO_CREATE_USER None) self.UNABLE_TO_CREATE_USER "null") (if (is-not LOGDBUSER None) LOGDBUSER "null")) self self.METHOD_ADD_USERS)
        (return False))
      (self.logUtil.putF self.commonStrings.END self self.METHOD_ADD_USERS)
      (return True)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.METHOD_ADD_USERS e)
        (return True)))
    None)
  (defn addDatabases [self]
    (import org.allbinary.business.init.db.HistoryDbInitInfo [HistoryDbInitInfo])
    (import org.allbinary.business.init.db.InventoryDbInitInfo [InventoryDbInitInfo])
    (import org.allbinary.business.init.db.LogDbInitInfo [LogDbInitInfo])
    (import org.allbinary.business.init.db.StaticPagesDbInitInfo [StaticPagesDbInitInfo])
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileFactory [FileFactory])
    (try
      (self.logUtil.putF self.commonStrings.START self self.METHOD_ADD_DATABASES)
      (setv self.userDbInitInfo (UserDbInitInfo))
      (setv self.inventoryDbInitInfo (InventoryDbInitInfo))
      (setv self.historyDbInitInfo (HistoryDbInitInfo))
      (setv self.staticpagesDbInitInfo (StaticPagesDbInitInfo))
      (setv self.logDbInitInfo (LogDbInitInfo))
      (setv CUSTOMERDB (self.userDbInitInfo.getName))
      (when (not (self.addDb CUSTOMERDB))
        (self.logUtil.putF (+ (if (is-not self.UNABLE_TO_CREATE_DATABASE None) self.UNABLE_TO_CREATE_DATABASE "null") (if (is-not CUSTOMERDB None) CUSTOMERDB "null")) self self.METHOD_ADD_DATABASES)
        (return False))
      (setv INVENTORYDB (self.inventoryDbInitInfo.getName))
      (when (not (self.addDb INVENTORYDB))
        (self.logUtil.putF (+ (if (is-not self.UNABLE_TO_CREATE_DATABASE None) self.UNABLE_TO_CREATE_DATABASE "null") (if (is-not INVENTORYDB None) INVENTORYDB "null")) self self.METHOD_ADD_DATABASES)
        (return False))
      (setv HISTORYDB (self.historyDbInitInfo.getName))
      (when (not (self.addDb HISTORYDB))
        (self.logUtil.putF (+ (if (is-not self.UNABLE_TO_CREATE_DATABASE None) self.UNABLE_TO_CREATE_DATABASE "null") (if (is-not HISTORYDB None) HISTORYDB "null")) self self.METHOD_ADD_DATABASES)
        (return False))
      (setv STATICPAGESDB (self.staticpagesDbInitInfo.getName))
      (when (not (self.addDb STATICPAGESDB))
        (self.logUtil.putF (+ (if (is-not self.UNABLE_TO_CREATE_DATABASE None) self.UNABLE_TO_CREATE_DATABASE "null") (if (is-not STATICPAGESDB None) STATICPAGESDB "null")) self self.METHOD_ADD_DATABASES)
        (return False))
      (setv LOGDB (self.logDbInitInfo.getName))
      (when (not (self.addDb LOGDB))
        (self.logUtil.putF (+ (if (is-not self.UNABLE_TO_CREATE_DATABASE None) self.UNABLE_TO_CREATE_DATABASE "null") (if (is-not LOGDB None) LOGDB "null")) self self.METHOD_ADD_DATABASES)
        (return False))
      (setv file (. (FileFactory.getInstance) (getInstance self.SQL_FILE)))
      (file.createNewFile)
      (setv idOutData (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile file)))
      (idOutData.writeBytes (str self.sqlCommandLog))
      (return True)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.METHOD_ADD_DATABASES e)
        (return True)))
    None)
  (defn addTables [self]
    (import org.allbinary.business.init.InitInfoEntity [InitInfoEntity])
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory [StoreFrontsEntityFactory])
    (import org.allbinary.data.tables.log.LogTableEntityFactory [LogTableEntityFactory])
    (import org.allbinary.data.tables.staticpages.StaticPagesEntityFactory [StaticPagesEntityFactory])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory [BillingAddressesEntityFactory])
    (import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory [ShippingAddressesEntityFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory [OrderHistoryEntityFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory [OrderItemsEntityFactory])
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory [PaymentEntityFactory])
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory [PaymentGatewayEntityFactory])
    (import org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityFactory [TransactionEntityFactory])
    (import org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityFactory [TransactionResultEntityFactory])
    (import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory [QuoteRequestEntityFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv stringBuffer (StringMaker))
      (self.logUtil.putF self.commonStrings.START self self.METHOD_ADD_TABLES)
      (stringBuffer.append (. (UserEntityFactory.getInstance) (createTable)))
      (stringBuffer.append (. (StoreFrontsEntityFactory.getInstance) (getStoreFrontsEntityInstance) (createTable)))
      (stringBuffer.append (. (BillingAddressesEntityFactory.getInstance) (getInstance self.stringUtil.EMPTY_STRING) (createTable)))
      (stringBuffer.append (. (ShippingAddressesEntityFactory.getInstance) (getInstance self.stringUtil.EMPTY_STRING) (createTable)))
      (stringBuffer.append (. (PaymentEntityFactory.getInstance) (getPaymentEntityInstance) (createTable)))
      (stringBuffer.append (. (QuoteRequestEntityFactory.getInstance) (getQuoteRequestEntityInstance) (createTable)))
      (stringBuffer.append (. (OrderHistoryEntityFactory.getInstance) (createTable)))
      (stringBuffer.append (. (OrderItemsEntityFactory.getInstance) (createTable)))
      (stringBuffer.append (. (TransactionEntityFactory.getInstance) (getTransactionEntityInstance) (createTable)))
      (stringBuffer.append (. (TransactionResultEntityFactory.getInstance) (getTransactionResultEntityInstance) (createTable)))
      (stringBuffer.append (. (PaymentGatewayEntityFactory.getInstance) (createTable)))
      (stringBuffer.append (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance) (createTable)))
      (stringBuffer.append (. (InitInfoEntity) (createTable)))
      (stringBuffer.append (. (LogTableEntityFactory.getInstance) (getLogTableEntityInstance) (createTable)))
      (stringBuffer.append (. (StaticPagesEntityFactory.getInstance) (getStaticPagesEntityInstance) (createTable)))
      (stringBuffer.append (. (TransformInfoEntityBuilder.getInstance) (createTable)))
      (self.logUtil.putF (+ (if (is-not self.ADD_TABLES_RESULTS_LABEL None) self.ADD_TABLES_RESULTS_LABEL "null") (if (is-not (setx _js (str stringBuffer)) None) _js "null")) self self.METHOD_ADD_TABLES)
      (return True)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.METHOD_ADD_TABLES e)
        (return False)))
    None))

; from org.allbinary.business.init.InitInfoEntity import InitInfoEntity
; from org.allbinary.business.init.db.DatabaseConnectionInfoInterface import DatabaseConnectionInfoInterface
; from org.allbinary.business.init.db.DbConnectionInfo import DbConnectionInfo
; from org.allbinary.business.init.db.HistoryDbInitInfo import HistoryDbInitInfo
; from org.allbinary.business.init.db.InventoryDbInitInfo import InventoryDbInitInfo
; from org.allbinary.business.init.db.LogDbInitInfo import LogDbInitInfo
; from org.allbinary.business.init.db.StaticPagesDbInitInfo import StaticPagesDbInitInfo
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory import StoreFrontsEntityFactory
; from org.allbinary.data.tables.log.LogTableEntityFactory import LogTableEntityFactory
; from org.allbinary.data.tables.staticpages.StaticPagesEntityFactory import StaticPagesEntityFactory
; from org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder import TransformInfoEntityBuilder
; from org.allbinary.data.tables.user.UserEntityFactory import UserEntityFactory
; from org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory import BillingAddressesEntityFactory
; from org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory import ShippingAddressesEntityFactory
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory import OrderHistoryEntityFactory
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory import OrderItemsEntityFactory
; from org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory import PaymentEntityFactory
; from org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory import PaymentGatewayEntityFactory
; from org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityFactory import TransactionEntityFactory
; from org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityFactory import TransactionResultEntityFactory
; from org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory import QuoteRequestEntityFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.DataOutputStreamFactory import DataOutputStreamFactory
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileFactory import FileFactory
; from org.allbinary.logic.string.StringMaker import StringMaker

