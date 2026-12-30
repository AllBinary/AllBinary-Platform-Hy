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
(defclass [java_inherited_overloads] CategoryTag [TableTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "xsl" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "xsl" (vars self))
      (setv self.xsl None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import admin.taghelpers.CategoryHelperFactory [CategoryHelperFactory])
    (import admin.taghelpers.CategoryRequestHelperFactory [CategoryRequestHelperFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setTagHelperFactory (CategoryHelperFactory))
    (self.setTagRequestHelperFactory (CategoryRequestHelperFactory))
    None)
  (defn setXsl [self #^ str value]
    (setv self.xsl value)
    None)
  (defn viewCategory [self]
    (import admin.taghelpers.CategoryRequestHelperFactory [CategoryRequestHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (CategoryRequestHelperFactory) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (setv helperClass (type anyType))
      (setv method (helperClass.getMethod "viewCategory" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to view a Category")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "viewCategory()" e))
        (return error)))
    None)
  (defn viewCategories [self]
    (import admin.taghelpers.CategoryRequestHelperFactory [CategoryRequestHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (CategoryRequestHelperFactory) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (setv helperClass (type anyType))
      (setv method (helperClass.getMethod "viewCategories" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to view a Categories")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "viewCategories()" e))
        (return error)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (java_predicate self "isEnabled")
        (when (is-not (self.getCommand) None)
          (. (self.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) TEMPLATEFILENAME) self.xsl))
          (cond
            (= (java_compare_to (self.getCommand) (. (CategoryData.getInstance) VIEW)) 0)
              (do
                (setv output (self.viewCategory))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                  (. (self.pageContext.getOut) (print_ output))))
            (= (java_compare_to (self.getCommand) (. (CategoryData.getInstance) VIEW)) 0)
              (do
                (setv output (self.viewCategories))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                  (. (self.pageContext.getOut) (print_ output))))
            True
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
; from javax.servlet.jsp.JspTagException import JspTagException
; from admin.taghelpers.CategoryHelperFactory import CategoryHelperFactory
; from admin.taghelpers.CategoryRequestHelperFactory import CategoryRequestHelperFactory
; from org.allbinary.business.category.CategoryData import CategoryData
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

