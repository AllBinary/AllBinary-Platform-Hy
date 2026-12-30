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
; package tags
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import tags.TransformTag [TransformTag])
(defclass [java_inherited_overloads] ValidationTransformTag [TransformTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "xslFile" None))
    (. (vars self) (setdefault "logic" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "xslFile" (vars self))
      (setv self.xslFile None))
    (when (not-in "logic" (vars self))
      (setv self.logic False))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import taghelpers.ValidatedViewHelperFactory [ValidatedViewHelperFactory])
    (. (super) (__init__ (ValidatedViewHelperFactory)))
    (__class__._init_fields self)
    (setv self.logic True)
    None)
  (defn setXsl [self #^ str value]
    (setv self.xslFile value)
    (self.setTemplateFile self.xslFile)
    None)
  (defn setLogic [self #^ bool logic]
    (setv self.logic logic)
    None)
  (defn isValid [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv helperClass (type (self.getHelper)))
      (setv method (helperClass.getMethod self.commonStrings.IS_VALID None))
      (setv result (method.invoke (self.getHelper) None))
      (return result)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.IS_VALID e))
        (raise e)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv addressHelperClass (type (self.getHelper)))
      (setv method (addressHelperClass.getMethod "validationInfo" None))
      (setv result (method.invoke (self.getHelper) None))
      (return result)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "validationInfo()" e))
        (raise e)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
        (setv stringBuffer (StringMaker))
        (setv request (self.pageContext.getRequest))
        (stringBuffer.append "ValidationViewTag Start For: ")
        (stringBuffer.append (self.getName))
        (stringBuffer.append "\nView FIle: ")
        (stringBuffer.append (self.getObjectFile))
        (stringBuffer.append "\nRequest URI: ")
        (stringBuffer.append (request.getRequestURI))
        (self.logUtil.putF (str stringBuffer) self self.tagStrings.DO_START_TAG))
      (self.setHelper)
      (if (java_predicate self "isValid")
        (do
          (java_super_call (super) "doStartTag")
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append "View File: ")
            (stringBuffer.append (self.getObjectFile))
            (stringBuffer.append "\nLogic includes body if true=")
            (stringBuffer.appendboolean self.logic)
            (self.logUtil.putF (str stringBuffer) self self.tagStrings.DO_START_TAG))
          (if self.logic
            (return self.EVAL_BODY_INCLUDE)
            (return self.SKIP_BODY)))
        (do
          (. (self.pageContext.getOut) (print_ (self.validationInfo)))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append "View File: ")
            (stringBuffer.append (self.getObjectFile))
            (stringBuffer.append "\nisValid()=false")
            (stringBuffer.append "\nLogic skips body if true=")
            (stringBuffer.appendboolean self.logic)
            (self.logUtil.putF (str stringBuffer) self self.tagStrings.DO_START_TAG))
          (if self.logic
            (return self.SKIP_BODY)
            (return self.EVAL_BODY_INCLUDE))))
      (except [e LicensingException]
        (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
        (return self.SKIP_BODY))
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None)
  (defn doEndTag [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
      (self.logUtil.putF "Tag Ended" self "doEndTag"))
    (setv self.logic True)
    (return (java_super_call (super) "doEndTag"))))

; from java.lang.reflect.Method import Method
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.JspTagException import JspTagException
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from taghelpers.ValidatedViewHelperFactory import ValidatedViewHelperFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

