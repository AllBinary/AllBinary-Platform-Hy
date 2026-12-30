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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import admin.tags.TableTag [TableTag])
(defclass [java_inherited_overloads] QuoteRequestTag [TableTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "storeName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import admin.taghelpers.QuoteHelperFactory [QuoteHelperFactory])
    (import admin.taghelpers.QuoteRequestHelperFactory [QuoteRequestHelperFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setTagHelperFactory (QuoteHelperFactory))
    (self.setTagRequestHelperFactory (QuoteRequestHelperFactory))
    None)
  (defn setStoreName [self #^ str storeName]
    (setv self.storeName storeName)
    None)
  (defn email [self]
    (import admin.taghelpers.QuoteHelperFactory [QuoteHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (QuoteHelperFactory) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (setv helperClass (type anyType))
      (setv method (helperClass.getMethod "email" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to send QuoteRequest emails")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "sendEmail()" e))
        (return error)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (try
      (when (is-not (self.getCommand) None)
        (. (self.getPropertiesHashMap) (put (. (StoreFrontData.getInstance) NAME) self.storeName))
        (if (= (java_compare_to (self.getCommand) "EMAIL") 0)
          (do
            (self.email)
            (return self.EVAL_BODY_INCLUDE))
          (return (java_super_call (super) "doStartTag"))))
      (return self.SKIP_BODY)
      (except [e LicensingException]
        (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
        (return self.SKIP_BODY))
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from java.lang.reflect.Method import Method
; from javax.servlet.jsp.JspTagException import JspTagException
; from admin.taghelpers.QuoteHelperFactory import QuoteHelperFactory
; from admin.taghelpers.QuoteRequestHelperFactory import QuoteRequestHelperFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

