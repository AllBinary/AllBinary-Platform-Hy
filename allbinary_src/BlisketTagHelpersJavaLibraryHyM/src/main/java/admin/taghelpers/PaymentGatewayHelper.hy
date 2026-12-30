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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import admin.taghelpers.BasicTable [BasicTable])
(defclass [java_inherited_overloads] PaymentGatewayHelper [BasicTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "httpServletRequest" None))
    (. (vars self) (setdefault "portion" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "weblisketSession" (vars self))
      (setv self.weblisketSession None))
    (when (not-in "httpServletRequest" (vars self))
      (setv self.httpServletRequest None))
    (when (not-in "portion" (vars self))
      (setv self.portion None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.installer.Portion [Portion])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (try
      (setv self.weblisketSession (WeblisketSession hashMap pageContext))
      (setv self.httpServletRequest (pageContext.getRequest))
      (setv self.portion (Portion hashMap))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENTERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e))
        (raise e)))
    None)
  (defn insert [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory [PaymentGatewayInterfaceFactory])
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory [PaymentGatewayEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentGatewayInterface (. (PaymentGatewayInterfaceFactory) (getInstance self.httpServletRequest)))
      (paymentGatewayInterface.setStoreName (self.weblisketSession.getStoreName))
      (. (PaymentGatewayEntityFactory.getInstance) (add paymentGatewayInterface))
      (setv success "Successfully Added New Payment Gateway")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "insert()"))
      (return (+ (if (is-not success None) success "null") "<br/>"))
      (except [e Exception]
        (setv error "Failed to add")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "add()" e))
        (return (+ (if (is-not error None) error "null") "<br>" "Exception: " (java_str e) "<br>"))))
    None)
  (defn update [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory [PaymentGatewayInterfaceFactory])
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory [PaymentGatewayEntityFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentGatewayInterface (. (PaymentGatewayInterfaceFactory) (getInstance self.httpServletRequest)))
      (paymentGatewayInterface.setStoreName (self.weblisketSession.getStoreName))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Gateway Name: ")
        (stringBuffer.append (paymentGatewayInterface.getName))
        (stringBuffer.append " HashMap=")
        (stringBuffer.append (str (paymentGatewayInterface.toHashMap True)))
        (self.logUtil.putF (str stringBuffer) self "update()"))
      (. (PaymentGatewayEntityFactory.getInstance) (update paymentGatewayInterface))
      (setv success "Successfully Updated Payment Gateway information")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "update()"))
      (return (+ (if (is-not success None) success "null") "<br/>"))
      (except [e Exception]
        (setv error "Failed to update payment gateway information")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return (+ (if (is-not error None) error "null") "<br/>" "Exception: " (java_str e) "<br/>"))))
    None)
  (defn delete [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory [PaymentGatewayInterfaceFactory])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil [BasicPaymentTypeUtil])
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory [PaymentGatewayEntityFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentGatewayInterface (. (PaymentGatewayInterfaceFactory) (getInstance self.httpServletRequest)))
      (paymentGatewayInterface.setStoreName (self.weblisketSession.getStoreName))
      (setv storeName (paymentGatewayInterface.getStoreName))
      (setv gatewayName (paymentGatewayInterface.getName))
      (. (PaymentGatewayEntityFactory.getInstance) (remove storeName (. (BasicPaymentTypeUtil.getInstance) (get gatewayName))))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Successfully Removed payment gateway where store name=")
      (stringBuffer.append storeName)
      (stringBuffer.append " and gateway name=")
      (stringBuffer.append gatewayName)
      (setv success (str stringBuffer))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "delete()"))
      (return (+ (if (is-not success None) success "null") "<br/>"))
      (except [e Exception]
        (setv error "Failed to remove payment gateway from table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "remove()" e))
        (return (+ (if (is-not error None) error "null") "<br/>" "Exception: " (java_str e) "<br>"))))
    None)
  (defn drop [self]
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory [PaymentGatewayEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (PaymentGatewayEntityFactory.getInstance) (dropTable)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self self.commonStrings.DROP))
      (return success)
      (except [e Exception]
        (setv error "Failed to drop payment transaction result table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.DROP e))
        (return error)))
    None)
  (defn create [self]
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory [PaymentGatewayEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (PaymentGatewayEntityFactory.getInstance) (createTable)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "create()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to create payment transaction result table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "create()" e))
        (return error)))
    None)
  (defn restore [self]
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory [PaymentGatewayEntityFactory])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Restore Successful")
      (setv result (. (AbSqlTableUtil.getInstance) (restoreTable (PaymentGatewayEntityFactory.getInstance) self.portion)))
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
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory [PaymentGatewayEntityFactory])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Restore Successful")
      (setv result (. (AbSqlTableUtil.getInstance) (backupTable (PaymentGatewayEntityFactory.getInstance))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "backup()"))
      (return result)
      (except [e Exception]
        (setv error "Failed to make backup")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "backup()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.installer.Portion import Portion
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface import PaymentGatewayInterface
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory import PaymentGatewayInterfaceFactory
; from org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil import BasicPaymentTypeUtil
; from org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory import PaymentGatewayEntityFactory
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlTableUtil import AbSqlTableUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

