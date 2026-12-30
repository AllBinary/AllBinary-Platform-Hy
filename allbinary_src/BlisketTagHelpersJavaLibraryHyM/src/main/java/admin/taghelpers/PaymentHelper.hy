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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import admin.taghelpers.Table [Table])
(defclass [java_inherited_overloads] PaymentHelper [Table]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "value" None))
    (. (vars self) (setdefault "portion" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "weblisketSession" (vars self))
      (setv self.weblisketSession None))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "value" (vars self))
      (setv self.value None))
    (when (not-in "portion" (vars self))
      (setv self.portion None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.installer.Portion [Portion])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.request (pageContext.getRequest))
    (setv self.weblisketSession (WeblisketSession hashMap pageContext))
    (setv self.portion (Portion hashMap))
    (self.getFormData)
    None)
  (defn getFormData [self]
    (setv self.value (self.request.getParameter "VALUE"))
    None)
  (defn insert [self]
    (import org.allbinary.business.user.commerce.money.payment.PaymentFactory [PaymentFactory])
    (import org.allbinary.business.user.commerce.money.payment.PaymentInterface [PaymentInterface])
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity [PaymentEntity])
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory [PaymentEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Successfully Added Payment")
      (setv paymentEntity (. (PaymentEntityFactory.getInstance) (getPaymentEntityInstance)))
      (setv paymentInterface (PaymentFactory.getInstance self.request))
      (paymentEntity.add (self.weblisketSession.getUserName) paymentInterface)
      (paymentEntity.setDefault (self.weblisketSession.getUserName) (int (paymentEntity.getLastId (self.weblisketSession.getUserName))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "addPayment()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to add Payment")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "addPayment()" e))
        (return error)))
    None)
  (defn select [self]
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity [PaymentEntity])
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory [PaymentEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Successfully Selected Payment")
      (setv paymentEntity (. (PaymentEntityFactory.getInstance) (getPaymentEntityInstance)))
      (paymentEntity.setDefault (self.weblisketSession.getUserName) (int self.value))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "selectPayment()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to select Payment")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "selectPayment()" e))
        (return error)))
    None)
  (defn delete [self]
    (import org.allbinary.business.user.commerce.money.payment.PaymentInterface [PaymentInterface])
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity [PaymentEntity])
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory [PaymentEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Successfully Removed Payment")
      (setv paymentEntity (. (PaymentEntityFactory.getInstance) (getPaymentEntityInstance)))
      (paymentEntity.remove (self.weblisketSession.getUserName) (int self.value))
      (setv paymentInterface (paymentEntity.getDefault (self.weblisketSession.getUserName)))
      (when (is paymentInterface None)
        (paymentEntity.setDefault (self.weblisketSession.getUserName) (int (paymentEntity.getLastId (self.weblisketSession.getUserName)))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "removePayment()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to remove Payment")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "removePayment()" e))
        (return error)))
    None)
  (defn drop [self]
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity [PaymentEntity])
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory [PaymentEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentEntity (. (PaymentEntityFactory.getInstance) (getPaymentEntityInstance)))
      (setv success (paymentEntity.dropTable))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self self.commonStrings.DROP))
      (return success)
      (except [e Exception]
        (setv error "Failed to drop Admin table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.DROP e))
        (return error)))
    None)
  (defn create [self]
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity [PaymentEntity])
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory [PaymentEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentEntity (. (PaymentEntityFactory.getInstance) (getPaymentEntityInstance)))
      (setv success (paymentEntity.createTable))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "create()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to create user table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "create()" e))
        (return error)))
    None)
  (defn restore [self]
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory [PaymentEntityFactory])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Restore Successful")
      (setv result (. (AbSqlTableUtil.getInstance) (restoreTable (. (PaymentEntityFactory.getInstance) (getPaymentEntityInstance)) self.portion)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "restore()"))
      (return result)
      (except [e Exception]
        (setv error "Failed to restore backup")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "restore()" e))
        (return error)))
    None)
  (defn backup [self]
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory [PaymentEntityFactory])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Backup Successful")
      (setv result (. (AbSqlTableUtil.getInstance) (backupTable (. (PaymentEntityFactory.getInstance) (getPaymentEntityInstance)))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "backup()"))
      (return result)
      (except [e Exception]
        (setv error "Failed to make backup")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "backup()" e))
        (return error)))
    None)
  (defn update [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (return self.commonStrings.NOT_IMPLEMENTED)))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.installer.Portion import Portion
; from org.allbinary.business.user.commerce.money.payment.PaymentFactory import PaymentFactory
; from org.allbinary.business.user.commerce.money.payment.PaymentInterface import PaymentInterface
; from org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity import PaymentEntity
; from org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory import PaymentEntityFactory
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlTableUtil import AbSqlTableUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

