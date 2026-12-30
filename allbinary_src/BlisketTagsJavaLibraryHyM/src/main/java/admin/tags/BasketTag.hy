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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import tags.CustomTagSupport [CustomTagSupport])
(defclass [java_inherited_overloads] BasketTag [CustomTagSupport]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "command" None))
    (. (vars self) (setdefault "storeName" None))
    (. (vars self) (setdefault "propertiesHashMap" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "command" (vars self))
      (setv self.command None))
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    (when (not-in "propertiesHashMap" (vars self))
      (setv self.propertiesHashMap None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn setCommand [self #^ str command]
    (setv self.command command)
    None)
  (defn setStoreName [self #^ str value]
    (setv self.storeName value)
    None)
  (defn isBasketEmpty [self]
    (import admin.taghelpers.BasketHelperFactory [BasketHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (BasketHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv method (. (type anyType) (getMethod "isBasketEmpty" None)))
      (setv emptyBoolean (method.invoke anyType None))
      (return emptyBoolean)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isBasketEmpty()" e))
        (return True)))
    None)
  (defn addItemToBasket [self]
    (import admin.taghelpers.BasketRequestHelperFactory [BasketRequestHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (BasketRequestHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv method (. (type anyType) (getMethod "addItemToBasket" None)))
      (setv emptyBoolean (method.invoke anyType None))
      (return emptyBoolean)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to add item from Basket")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "addItemToBasket()" e))
        (return False)))
    None)
  (defn removeItemFromBasket [self]
    (import admin.taghelpers.BasketRequestHelperFactory [BasketRequestHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (BasketRequestHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv method (. (type anyType) (getMethod "removeItemFromBasket" None)))
      (setv emptyBoolean (method.invoke anyType None))
      (return emptyBoolean)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to remove item from Basket")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "removeItemFromBasket()" e))
        (return False)))
    None)
  (defn adjustBasket [self]
    (import admin.taghelpers.BasketRequestHelperFactory [BasketRequestHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (BasketRequestHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv method (. (type anyType) (getMethod "adjustBasket" None)))
      (setv emptyBoolean (method.invoke anyType None))
      (return emptyBoolean)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to Adjust Basket")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "adjustBasket()" e))
        (return False)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.user.commerce.inventory.basket.BasketData [BasketData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (try
      (when (is-not self.command None)
        (setv self.propertiesHashMap (. (StdUtil.getInstance) (createHashMap)))
        (self.propertiesHashMap.put (. (StoreFrontData.getInstance) NAME) self.storeName)
        (cond
          (= (java_compare_to self.command BasketData.INSERT) 0)
            (when (not (self.addItemToBasket))
              (. (self.pageContext.getOut) (println "Item is not currently being sold.<p/>")))
          (= (java_compare_to self.command BasketData.DELETE) 0)
            (self.removeItemFromBasket)
          (= (java_compare_to self.command BasketData.ADJUST) 0)
            (self.adjustBasket)
          (= (java_compare_to self.command BasketData.ISEMPTY) 0)
            (if (java_predicate self "isBasketEmpty")
              (return self.EVAL_BODY_INCLUDE)
              (return self.SKIP_BODY))))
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
; from admin.taghelpers.BasketHelperFactory import BasketHelperFactory
; from admin.taghelpers.BasketRequestHelperFactory import BasketRequestHelperFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.user.commerce.inventory.basket.BasketData import BasketData
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

