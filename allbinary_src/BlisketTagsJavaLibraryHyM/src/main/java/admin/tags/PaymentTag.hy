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
(defclass [java_inherited_overloads] PaymentTag [TableTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "storeName" None))
    (. (vars self) (setdefault "propertiesHashMap_pPaymentTag" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    (when (not-in "propertiesHashMap_pPaymentTag" (vars self))
      (setv self.propertiesHashMap_pPaymentTag None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import admin.taghelpers.PaymentHelperFactory [PaymentHelperFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setTagHelperFactory (PaymentHelperFactory))
    (self.setTagRequestHelperFactory (PaymentHelperFactory))
    None)
  (defn setStoreName [self #^ str value]
    (setv self.storeName value)
    None)
  (defn select [self]
    (import admin.taghelpers.PaymentHelperFactory [PaymentHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (PaymentHelperFactory) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "select" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to select Payment")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "selectPayment()" e))
        (return error)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (java_predicate self "isEnabled")
        (setv self.propertiesHashMap_pPaymentTag (. (StdUtil.getInstance) (createHashMap)))
        (self.propertiesHashMap_pPaymentTag.put (. (StoreFrontData.getInstance) NAME) self.storeName)
        (when (is-not (self.getCommand) None)
          (if (= (java_compare_to (self.getCommand) PaymentData.SELECT) 0)
            (do
              (setv output (self.select))
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />"))))
              (return self.EVAL_BODY_INCLUDE))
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
; from java.util.HashMap import HashMap
; from javax.servlet.jsp.JspTagException import JspTagException
; from admin.taghelpers.PaymentHelperFactory import PaymentHelperFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.user.commerce.money.payment.PaymentData import PaymentData
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

