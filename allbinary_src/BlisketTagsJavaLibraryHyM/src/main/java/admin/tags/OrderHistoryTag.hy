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
; package admin.tags
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import admin.tags.TableTag [TableTag])
(defclass [java_inherited_overloads] OrderHistoryTag [TableTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "status" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "status" (vars self))
      (setv self.status None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import admin.taghelpers.OrderHistoryHelperFactory [OrderHistoryHelperFactory])
    (import admin.taghelpers.OrderHistoryRequestHelperFactory [OrderHistoryRequestHelperFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setTagHelperFactory (OrderHistoryHelperFactory))
    (self.setTagRequestHelperFactory (OrderHistoryRequestHelperFactory))
    None)
  (defn setStatus [self #^ str value]
    (setv self.status value)
    None)
  (defn setOrderStatus [self]
    (import admin.taghelpers.OrderHistoryRequestHelperFactory [OrderHistoryRequestHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv request (self.pageContext.getRequest))
      (setv anyType (. (OrderHistoryRequestHelperFactory) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (if (is self.status None)
        (do
          (setv helperClass (type anyType))
          (setv method (helperClass.getMethod "setOrderStatus" None))
          (setv result (method.invoke anyType None))
          (return result))
        (do
          (setv helperClass (type anyType))
          (setv methodParams [(type self.status)])
          (setv method (helperClass.getMethod "setOrderStatus" methodParams))
          (setv methodArgs [self.status])
          (setv result (method.invoke anyType methodArgs))
          (return result)))
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to set Order Status")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "setOrderStatus()" e))
        (return error)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (try
      (when (java_predicate self "isEnabled")
        (when (is-not (self.getCommand) None)
          (. (self.getPropertiesHashMap) (put OrderHistoryData.STATUS self.status))
          (if (= (java_compare_to (self.getCommand) OrderHistoryData.SETSTATUS) 0)
            (self.setOrderStatus)
            (return (java_super_call (super) "doStartTag")))))
      (return self.SKIP_BODY)
      (except [e LicensingException]
        (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
        (return self.SKIP_BODY))
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from java.lang.reflect.Method import Method
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.JspTagException import JspTagException
; from admin.taghelpers.OrderHistoryHelperFactory import OrderHistoryHelperFactory
; from admin.taghelpers.OrderHistoryRequestHelperFactory import OrderHistoryRequestHelperFactory
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryData import OrderHistoryData
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

