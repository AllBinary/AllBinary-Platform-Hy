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
(defclass [java_inherited_overloads] BillingAddressHelper [Table]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "stringUtil" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "userName" None))
    (. (vars self) (setdefault "streetAddress" None))
    (. (vars self) (setdefault "portion" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.stringUtil (StringUtil.getInstance))
    (when (not-in "weblisketSession" (vars self))
      (setv self.weblisketSession None))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    (when (not-in "streetAddress" (vars self))
      (setv self.streetAddress None))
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
    (self.getAddressForm)
    None)
  (defn getAddressForm [self]
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (setv self.userName (self.request.getParameter UserData.USERNAME))
    (when (is self.userName None)
      (setv self.userName (self.request.getParameter WeblisketSessionData.REMOVABLEUSERNAME)))
    (setv self.streetAddress (StreetAddress self.request))
    None)
  (defn drop [self]
    (import org.allbinary.data.tables.user.address.billing.BillingAddressesEntity [BillingAddressesEntity])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (BillingAddressesEntity self.stringUtil.EMPTY_STRING) (drop)))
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
    (import org.allbinary.data.tables.user.address.billing.BillingAddressesEntity [BillingAddressesEntity])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (BillingAddressesEntity self.stringUtil.EMPTY_STRING) (createTable)))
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
    (import org.allbinary.data.tables.user.address.billing.BillingAddressesEntity [BillingAddressesEntity])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Restore Successful")
      (setv billingAddressesEntity (BillingAddressesEntity (. (StringUtil.getInstance) EMPTY_STRING)))
      (setv result (. (AbSqlTableUtil.getInstance) (restoreTable billingAddressesEntity self.portion)))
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
    (import org.allbinary.data.tables.user.address.billing.BillingAddressesEntity [BillingAddressesEntity])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Backup Successful")
      (setv result (. (AbSqlTableUtil.getInstance) (backupTable (BillingAddressesEntity (. (StringUtil.getInstance) EMPTY_STRING)))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "backup()"))
      (return result)
      (except [e Exception]
        (setv error "Failed to make backup")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "backup()" e))
        (return error)))
    None)
  (defn insert [self]
    (import org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory [BillingAddressesEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Successfully Added Billing Address")
      (. (BillingAddressesEntityFactory.getInstance) (getInstance (self.weblisketSession.getUserName)) (add self.streetAddress))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "add()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to add Billing Address")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "add()" e))
        (return error)))
    None)
  (defn update [self]
    (import org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory [BillingAddressesEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Successfully Updated Billing Address")
      (. (BillingAddressesEntityFactory.getInstance) (getInstance (self.weblisketSession.getUserName)) (update self.streetAddress))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF "Successfull update of a user Billing Address table" self "update()"))
      (return success)
      (except [e Exception]
        (setv error "Failed update of a User Billing Address Table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None)
  (defn setToShippingAddress [self]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory [ShippingAddressesEntityFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv shippingAddressesEntityFactory (ShippingAddressesEntityFactory.getInstance))
      (setv streetAddress (. (shippingAddressesEntityFactory.getInstance (self.weblisketSession.getUserName)) (getDefault)))
      (if (is-not streetAddress None)
        (. (shippingAddressesEntityFactory.getInstance (self.weblisketSession.getUserName)) (add streetAddress))
        (return "No Shipping Address"))
      (return (. (StringUtil.getInstance) EMPTY_STRING))
      (except [e Exception]
        (setv error "Failed to Set Billing address to Shipping Address")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "setToShippingAddress()" e))
        (return error)))
    None)
  (defn delete [self]
    (import org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory [BillingAddressesEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Successfully Removed Billing Address")
      (. (BillingAddressesEntityFactory.getInstance) (getInstance (self.weblisketSession.getUserName)) (remove (int (self.streetAddress.getId))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "delete()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to remove Billing Address")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "delete()" e))
        (return error)))
    None)
  (defn set [self]
    (import org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory [BillingAddressesEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Successfully Set Billing Address")
      (. (BillingAddressesEntityFactory.getInstance) (getInstance (self.weblisketSession.getUserName)) (setDefault (self.streetAddress.getId)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "set()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to set billing Address")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "set()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.installer.Portion import Portion
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.data.tables.user.address.billing.BillingAddressesEntity import BillingAddressesEntity
; from org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory import BillingAddressesEntityFactory
; from org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory import ShippingAddressesEntityFactory
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionData import WeblisketSessionData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlTableUtil import AbSqlTableUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

