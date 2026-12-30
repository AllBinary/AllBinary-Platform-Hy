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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import tags.HelperTag [HelperTag])
(defclass [java_inherited_overloads] ModifyTag [HelperTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ TagHelperFactoryInterface tagHelperFactoryInterface]
    (__class__._java_defaults self)
    (import admin.taghelpers.TagHelperFactoryInterface [TagHelperFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ tagHelperFactoryInterface))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR))
    None)
  (defn insert [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv helperClass (type (self.getHelper)))
      (setv method (helperClass.getMethod "insert" None))
      (setv result (method.invoke (self.getHelper) None))
      (return result)
      (except [e Exception]
        (setv error "Failed to insert")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "insert()" e))
        (return error)))
    None)
  (defn delete [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv helperClass (type (self.getHelper)))
      (setv method (helperClass.getMethod self.commonStrings.delete None))
      (setv result (method.invoke (self.getHelper) None))
      (return result)
      (except [e Exception]
        (setv error "Failed to delete")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "delete()" e))
        (return error)))
    None)
  (defn update [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv helperClass (type (self.getHelper)))
      (setv method (helperClass.getMethod "update" None))
      (setv result (method.invoke (self.getHelper) None))
      (return result)
      (except [e Exception]
        (setv error "Failed to update")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
        (setv request (self.pageContext.getRequest))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Command: ")
        (stringBuffer.append (self.getCommand))
        (stringBuffer.append " Request URI: ")
        (stringBuffer.append (request.getRequestURI))
        (self.logUtil.putF (str stringBuffer) self self.tagStrings.DO_START_TAG))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
        None)
      (when (is-not (self.getCommand) None)
        (self.setHelper)
        (setv commonStrings (CommonStrings.getInstance))
        (cond
          (= (java_compare_to (self.getCommand) commonStrings.INSERT) 0)
            (do
              (setv output (self.insert))
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />")))))
          (= (java_compare_to (self.getCommand) commonStrings.DELETE) 0)
            (do
              (setv output (self.delete))
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />")))))
          (= (java_compare_to (self.getCommand) commonStrings.UPDATE) 0)
            (do
              (setv output (self.update))
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />")))))))
      (return self.EVAL_BODY_INCLUDE)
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
; from admin.taghelpers.TagHelperFactoryInterface import TagHelperFactoryInterface
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

