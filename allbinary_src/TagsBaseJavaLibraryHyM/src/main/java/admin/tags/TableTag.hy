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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import tags.PropertiesTag [PropertiesTag])
(defclass [java_inherited_overloads] TableTag [PropertiesTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "enabled" None))
    (. (vars self) (setdefault "tagHelperFactoryInterface" None))
    (. (vars self) (setdefault "tagRequestHelperFactoryInterface" None))
    (. (vars self) (setdefault "requestObject" None))
    (. (vars self) (setdefault "current" None))
    (. (vars self) (setdefault "total" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "enabled" (vars self))
      (setv self.enabled None))
    (when (not-in "tagHelperFactoryInterface" (vars self))
      (setv self.tagHelperFactoryInterface None))
    (when (not-in "tagRequestHelperFactoryInterface" (vars self))
      (setv self.tagRequestHelperFactoryInterface None))
    (when (not-in "requestObject" (vars self))
      (setv self.requestObject None))
    (when (not-in "current" (vars self))
      (setv self.current None))
    (when (not-in "total" (vars self))
      (setv self.total None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR))
    None)
  (defn setIsSelected [self #^ str enabled]
    (setv self.enabled enabled)
    None)
  (defn isEnabled [self]
    (import org.allbinary.logic.java.bool.BooleanUtil [BooleanUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (when (not (. (StringValidationUtil.getInstance) (isEmpty self.enabled)))
      (when (or (. (BooleanUtil.getInstance) (getFromString self.enabled)) (= (java_compare_to self.enabled "on") 0))
        (return True)))
    (return False))
  (defn setTagHelperFactory [self #^ TagHelperFactoryInterface tagHelperFactoryInterface]
    (import admin.taghelpers.TagHelperFactoryInterface [TagHelperFactoryInterface])
    (setv self.tagHelperFactoryInterface tagHelperFactoryInterface)
    None)
  (defn getTagHelperFactoryInterface [self]
    (import admin.taghelpers.TagHelperFactoryInterface [TagHelperFactoryInterface])
    (return self.tagHelperFactoryInterface))
  (defn setTagRequestHelperFactory [self #^ TagHelperFactoryInterface tagHelperFactoryInterface]
    (import admin.taghelpers.TagHelperFactoryInterface [TagHelperFactoryInterface])
    (setv self.tagRequestHelperFactoryInterface tagHelperFactoryInterface)
    None)
  (defn getTagRequestHelperFactoryInterface [self]
    (import admin.taghelpers.TagHelperFactoryInterface [TagHelperFactoryInterface])
    (return self.tagRequestHelperFactoryInterface))
  (defn setCurrent [self #^ int current]
    (setv self.current current)
    None)
  (defn getCurrent [self]
    (return self.current))
  (defn setTotal [self #^ int total]
    (setv self.total total)
    None)
  (defn getTotal [self]
    (return self.total))
  (defn drop [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (self.getTagHelperFactoryInterface) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "drop" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e Exception]
        (setv error "Failed to drop table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.DROP e))
        (return error)))
    None)
  (defn create [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (self.getTagHelperFactoryInterface) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "create" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e Exception]
        (setv error "Failed to create table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "create()" e))
        (return error)))
    None)
  (defn restore [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (self.getTagHelperFactoryInterface) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "restore" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e Exception]
        (setv error "Failed to restore backup")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "restore()" e))
        (return error)))
    None)
  (defn backup [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (self.getTagHelperFactoryInterface) (getInstance (self.getPropertiesHashMap) self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "backup" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e Exception]
        (setv error "Failed to make backup")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "backup()" e))
        (return error)))
    None)
  (defn insert [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv helperClass (type self.requestObject))
      (setv method (helperClass.getMethod "insert" None))
      (setv result (method.invoke self.requestObject None))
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
      (setv helperClass (type self.requestObject))
      (setv method (helperClass.getMethod self.commonStrings.delete None))
      (setv result (method.invoke self.requestObject None))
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
      (setv helperClass (type self.requestObject))
      (setv method (helperClass.getMethod "update" None))
      (setv result (method.invoke self.requestObject None))
      (return result)
      (except [e Exception]
        (setv error "Failed to update")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.communication.sql.SqlStrings [SqlStrings])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
        (setv request (self.pageContext.getRequest))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "TableTag Helper: ")
        (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type (self.getTagHelperFactoryInterface)))))
        (stringBuffer.append " Request URI: ")
        (stringBuffer.append (request.getRequestURI))
        (self.logUtil.putF (str stringBuffer) self self.tagStrings.DO_START_TAG))
      (if (is-not (self.getTagRequestHelperFactoryInterface) None)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
          (self.logUtil.putF (+ "TableTag RequestHelper: " (if (is-not (setx _js (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type (self.getTagRequestHelperFactoryInterface))))) None) _js "null")) self self.tagStrings.DO_START_TAG))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
          (self.logUtil.putF "TableTag RequestHelper: null" self self.tagStrings.DO_START_TAG)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
        (self.logUtil.putF (+ "TableTag this.getCommand(): " (if (is-not (setx _js (self.getCommand)) None) _js "null")) self self.tagStrings.DO_START_TAG))
      (when (java_predicate self "isEnabled")
        (when (is-not (self.getCommand) None)
          (when (or (= (java_compare_to (self.getCommand) self.commonStrings.INSERT) 0) (= (java_compare_to (self.getCommand) (. (SqlStrings.getInstance) INSERT_INTO)) 0) (= (java_compare_to (self.getCommand) self.commonStrings.DELETE) 0) (= (java_compare_to (self.getCommand) self.commonStrings.UPDATE) 0) (= (java_compare_to (self.getCommand) (. (SqlStrings.getInstance) UPDATE)) 0))
            (setv self.requestObject (. (self.getTagRequestHelperFactoryInterface) (getInstance (self.getPropertiesHashMap) self.pageContext))))
          (cond
            (or (= (java_compare_to (self.getCommand) self.commonStrings.INSERT) 0) (= (java_compare_to (self.getCommand) (. (SqlStrings.getInstance) INSERT_INTO)) 0))
              (self.insert)
            (= (java_compare_to (self.getCommand) self.commonStrings.DELETE) 0)
              (self.delete)
            (or (= (java_compare_to (self.getCommand) self.commonStrings.UPDATE) 0) (= (java_compare_to (self.getCommand) (. (SqlStrings.getInstance) UPDATE)) 0))
              (self.update))
          (cond
            (= (java_compare_to (self.getCommand) GLOBALS2.BACKUP) 0)
              (do
                (setv output (self.backup))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                  (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />"))))
                (return self.SKIP_BODY))
            (= (java_compare_to (self.getCommand) GLOBALS2.RESTORE) 0)
              (do
                (. (self.getPropertiesHashMap) (put "current" (self.getCurrent)))
                (. (self.getPropertiesHashMap) (put "total" (self.getTotal)))
                (setv output (self.restore))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                  (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />"))))
                (return self.SKIP_BODY))
            (= (java_compare_to (self.getCommand) self.commonStrings.DROP) 0)
              (do
                (setv output (self.drop))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                  (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />"))))
                (return self.SKIP_BODY))
            (= (java_compare_to (self.getCommand) self.commonStrings.CREATE) 0)
              (do
                (setv output (self.create))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                  (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />"))))
                (return self.SKIP_BODY))
            (= (java_compare_to (self.getCommand) self.commonStrings.INSERT) 0)
              (do
                (setv output (self.insert))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                  (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />")))))
            (= (java_compare_to (self.getCommand) self.commonStrings.DELETE) 0)
              (do
                (setv output (self.delete))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                  (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />")))))
            (= (java_compare_to (self.getCommand) self.commonStrings.UPDATE) 0)
              (do
                (setv output (self.update))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGEXTRAOUTPUT))
                  (. (self.pageContext.getOut) (print_ (+ (if (is-not output None) output "null") "<br />"))))))))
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
; from org.allbinary.logic.communication.sql.SqlStrings import SqlStrings
; from org.allbinary.logic.java.bool.BooleanUtil import BooleanUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

