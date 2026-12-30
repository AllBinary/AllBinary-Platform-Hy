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
; package tags.generic.inventory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import tags.StoreValidationTransformTag [StoreValidationTransformTag])
(defclass [java_inherited_overloads] InventoryTag [StoreValidationTransformTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn search [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import taghelpers.InventoryHelperFactory [InventoryHelperFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (InventoryHelperFactory) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "search" None))
      (setv result (method.invoke anyType None))
      (. (self.pageContext.getOut) (print_ result))
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to search Inventory by keyword")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "search()" e))
        (try
          (. (self.pageContext.getOut) (print_ (+ (if (is-not error None) error "null") "<br>")))
          (. (self.pageContext.getOut) (print_ (+ "Exception: " (java_str e) "<br>")))
          (except [e2 Exception]
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LICENSINGERROR))
              (self.logUtil.put "Exception in Exception Handling" self "search()" e))))))
    None)
  (defn viewSummary [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import taghelpers.InventoryHelperFactory [InventoryHelperFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (InventoryHelperFactory) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (setv helperClass (type anyType))
      (setv method (helperClass.getMethod "viewSummary" None))
      (setv result (method.invoke anyType None))
      (. (self.pageContext.getOut) (print_ result))
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to View Summary")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "viewSummary()" e))
        (try
          (. (self.pageContext.getOut) (print_ (+ (if (is-not error None) error "null") "<br>")))
          (. (self.pageContext.getOut) (print_ (+ "Exception: " (java_str e) "<br>")))
          (except [e2 Exception]
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LICENSINGERROR))
              (self.logUtil.put "Exception in Exception Handling" self "viewSummary())" e))))))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (try
      (when (is-not (self.getCommand) None)
        (cond
          (= (java_compare_to (self.getCommand) GLOBALS2.SEARCH) 0)
            (do
              (self.setName "Basic Search Inventory View")
              (self.setObjectFile "views.generic.inventory.AutoSearchValidationInventoryView")
              (self.search)
              (return self.EVAL_BODY_INCLUDE))
          (= (java_compare_to (self.getCommand) GLOBALS2.VIEWSUMMARY) 0)
            (do
              (self.setName "Basic Inventory View")
              (self.setObjectFile "views.generic.inventory.AutoValidationInventoryView")
              (self.viewSummary)
              (return self.EVAL_BODY_INCLUDE))
          (= (java_compare_to (self.getCommand) GLOBALS2.VIEW) 0)
            (do
              (self.setName "Basic Inventory View")
              (self.setObjectFile "views.generic.inventory.AutoValidationInventoryView")
              (return (java_super_call (super) "doStartTag")))
          True
            (raise (Exception (+ "No Such View Command: " (if (is-not (setx _js (self.getCommand)) None) _js "null"))))))
      (raise (Exception "Command Null"))
      (except [e LicensingException]
        (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
        (return self.SKIP_BODY))
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from java.lang.reflect.Method import Method
; from javax.servlet.jsp.JspTagException import JspTagException
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from taghelpers.InventoryHelperFactory import InventoryHelperFactory
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

