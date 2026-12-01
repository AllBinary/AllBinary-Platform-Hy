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
(import tags.CustomTagSupport [CustomTagSupport])
(defclass [java_inherited_overloads] AuthenticationTag [CustomTagSupport]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "command" None))
    (. (vars self) (setdefault "userName" None))
    (. (vars self) (setdefault "password" None))
    (. (vars self) (setdefault "newPassword_field" None))
    (. (vars self) (setdefault "roles" None))
    (. (vars self) (setdefault "propertiesHashMap" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "command" (vars self))
      (setv self.command None))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    (when (not-in "password" (vars self))
      (setv self.password None))
    (when (not-in "newPassword_field" (vars self))
      (setv self.newPassword_field None))
    (when (not-in "roles" (vars self))
      (setv self.roles None))
    (when (not-in "propertiesHashMap" (vars self))
      (setv self.propertiesHashMap None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv stringUtil (StringUtil.getInstance))
    (setv self.userName stringUtil.EMPTY_STRING)
    (setv self.password stringUtil.EMPTY_STRING)
    None)
  (defn setCommand [self command]
    (setv self.command command)
    None)
  (defn setUserName [self userName]
    (setv self.userName userName)
    None)
  (defn setPassword [self value]
    (setv self.password value)
    None)
  (defn setNewPassword [self value]
    (setv self.newPassword_field value)
    None)
  (defn setRoles [self values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.roles values)
    None)
  (defn changePassword [self]
    (import admin.taghelpers.AuthenticationRequestHelperFactory [AuthenticationRequestHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (AuthenticationRequestHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "changePassword" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "changePassword()" e))
        (return False)))
    None)
  (defn newPassword [self]
    (import admin.taghelpers.AuthenticationRequestHelperFactory [AuthenticationRequestHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (AuthenticationRequestHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "newPassword" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "newPassword()" e))
        (return False)))
    None)
  (defn invalidateSession [self]
    (import admin.taghelpers.AuthenticationHelperFactory [AuthenticationHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (AuthenticationHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "invalidateSession" None))
      (setv resultInteger (method.invoke anyType None))
      (return (int resultInteger))
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "invalidateSession()" e))
        (return TagSupport.SKIP_BODY)))
    None)
  (defn isSessionOld [self]
    (import admin.taghelpers.AuthenticationHelperFactory [AuthenticationHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (AuthenticationHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv helperClass (type anyType))
      (setv method (helperClass.getMethod "isSessionOld" None))
      (setv resultBoolean (method.invoke anyType None))
      (return resultBoolean)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isSessionOld()" e))
        (return False)))
    None)
  (defn isRoleValid [self]
    (import admin.taghelpers.AuthenticationRequestHelperFactory [AuthenticationRequestHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (AuthenticationRequestHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv methodParams [(type self.userName) (type self.password) (type self.roles)])
      (setv method (addressHelperClass.getMethod "isRoleValid" methodParams))
      (setv methodArgs [self.userName self.password self.roles])
      (setv resultBoolean (method.invoke anyType methodArgs))
      (return resultBoolean)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isRoleValid()" e))
        (return False)))
    None)
  (defn validRole [self]
    (import admin.taghelpers.AuthenticationHelperFactory [AuthenticationHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (AuthenticationHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "validRole" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to set valid role")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "validRole()" e))
        (return error)))
    None)
  (defn invalidRole [self]
    (import admin.taghelpers.AuthenticationHelperFactory [AuthenticationHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (AuthenticationHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "invalidRole" None))
      (setv result (method.invoke anyType None))
      (return result)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (setv error "Failed to set role invalid")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "invalidRole()" e))
        (return error)))
    None)
  (defn isAuthenticationSessionValid [self]
    (import admin.taghelpers.AuthenticationHelperFactory [AuthenticationHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (AuthenticationHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv methodParams [(type self.roles)])
      (setv method (addressHelperClass.getMethod "isAuthenticationSessionValid" methodParams))
      (setv methodArgs [self.roles])
      (setv resultBoolean (method.invoke anyType methodArgs))
      (return resultBoolean)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isAuthenticationSessionValid()" e))
        (return False)))
    None)
  (defn processIfNewLogin [self]
    (import admin.taghelpers.AuthenticationHelperFactory [AuthenticationHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (AuthenticationHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv helperClass (type anyType))
      (setv methodParams [(type self.userName) (type self.password)])
      (setv method (helperClass.getMethod "processIfNewLogin" methodParams))
      (setv methodArgs [self.userName self.password])
      (setv resultBoolean (method.invoke anyType methodArgs))
      (return resultBoolean)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "processIfNewLogin()" e))
        (return False)))
    None)
  (defn processInvalidation [self]
    (import admin.taghelpers.AuthenticationHelperFactory [AuthenticationHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (AuthenticationHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv addressHelperClass (type anyType))
      (setv method (addressHelperClass.getMethod "processInvalidation" None))
      (setv resultBoolean (method.invoke anyType None))
      (return resultBoolean)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isSetToInvalidate()" e))
        (return False)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringUtil (StringUtil.getInstance))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
        (setv request (self.pageContext.getRequest))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append " Request URI: ")
        (stringBuffer.append (request.getRequestURI))
        (self.logUtil.putF (str stringBuffer) self self.tagStrings.DO_START_TAG))
      (when (is-not self.command None)
        (setv self.propertiesHashMap (. (StdUtil.getInstance) (createHashMap)))
        (cond
          (= (- (> self.command GLOBALS2.NEWPASSWORD) (< self.command GLOBALS2.NEWPASSWORD)) 0)
            (do
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                (self.logUtil.putF "New Password" self self.tagStrings.DO_START_TAG))
              (if (not (self.newPassword))
                (do
                  (. (self.pageContext.getOut) (print_ "New Password Request Failed.<p/>"))
                  (return self.EVAL_BODY_INCLUDE))
                (do
                  (. (self.pageContext.getOut) (print_ "New Password Was Sent.<p/>"))
                  (return self.SKIP_BODY))))
          (= (- (> self.command GLOBALS2.CHANGEPASSWORD) (< self.command GLOBALS2.CHANGEPASSWORD)) 0)
            (do
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                (self.logUtil.putF "Change Password" self self.tagStrings.DO_START_TAG))
              (if (not (self.changePassword))
                (do
                  (. (self.pageContext.getOut) (print_ "Password Change Attempt Failed.<p/>"))
                  (return self.EVAL_BODY_INCLUDE))
                (do
                  (. (self.pageContext.getOut) (print_ "Password Changed Successfully.<p/>"))
                  (return self.SKIP_BODY))))
          (= (- (> self.command WeblisketSessionData.INVALIDATESESSION) (< self.command WeblisketSessionData.INVALIDATESESSION)) 0)
            (do
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                (self.logUtil.putF "INVALIDATESESSION" self self.tagStrings.DO_START_TAG))
              (return (self.invalidateSession)))
          True
            (do
              (when (java_predicate self "isSessionOld")
                (if (self.processInvalidation)
                  (do
                    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                      (self.logUtil.putF "Processing Invalidation" self self.tagStrings.DO_START_TAG))
                    (. (self.pageContext.getOut) (print_ "Please login again.<p>"))
                    (if (= (- (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED)) 0)
                      (return TagSupport.SKIP_BODY)
                      (return TagSupport.EVAL_BODY_INCLUDE)))
                  (do
                    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                      (self.logUtil.putF "Preparing session for invalidation" self self.tagStrings.DO_START_TAG))
                    (if (= (- (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED)) 0)
                      (return TagSupport.SKIP_BODY)
                      (return TagSupport.EVAL_BODY_INCLUDE)))))
              (when (and (or (is self.userName None) (= (- (> self.userName stringUtil.EMPTY_STRING) (< self.userName stringUtil.EMPTY_STRING)) 0)) (or (is self.password None) (= (- (> self.password stringUtil.EMPTY_STRING) (< self.password stringUtil.EMPTY_STRING)) 0)) (is-not self.roles None) (java_predicate self "isAuthenticationSessionValid"))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                  (self.logUtil.putF "Authenticated session is valid" self self.tagStrings.DO_START_TAG))
                (if (= (- (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED)) 0)
                  (return TagSupport.EVAL_BODY_INCLUDE)
                  (return TagSupport.SKIP_BODY)))
              (if (and (is-not self.userName None) (is-not self.password None) (self.processIfNewLogin))
                (do
                  (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                    (self.logUtil.putF "Processing new login." self self.tagStrings.DO_START_TAG))
                  (if (java_predicate self "isRoleValid")
                    (do
                      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                        (self.logUtil.putF "Role is valid - Processing new login" self self.tagStrings.DO_START_TAG))
                      (. (self.pageContext.getOut) (print_ (self.validRole)))
                      (if (= (- (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED)) 0)
                        (return self.EVAL_BODY_INCLUDE)
                        (return self.SKIP_BODY)))
                    (do
                      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                        (self.logUtil.putF "Role is not valid - Processing new login" self self.tagStrings.DO_START_TAG))
                      (. (self.pageContext.getOut) (print_ (self.invalidRole)))
                      (if (= (- (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED)) 0)
                        (return self.SKIP_BODY)
                        (return self.EVAL_BODY_INCLUDE)))))
                (do
                  (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                    (self.logUtil.putF "Invalid Login" self self.tagStrings.DO_START_TAG))
                  (when (and (is-not self.userName None) (!= (- (> self.userName stringUtil.EMPTY_STRING) (< self.userName stringUtil.EMPTY_STRING)) 0) (is-not self.password None) (!= (- (> self.password stringUtil.EMPTY_STRING) (< self.password stringUtil.EMPTY_STRING)) 0))
                    (. (self.pageContext.getOut) (print_ "Sorry your username and/or password is invalid.<p/>")))))
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                (self.logUtil.putF (str (. (StringMaker) (append "Major authentication error - userName: ") (append self.userName) (append " Password: ") (append self.password) (append " Command: ") (append self.command))) self self.tagStrings.DO_START_TAG))
              (if (= (- (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED)) 0)
                (return TagSupport.SKIP_BODY)
                (return TagSupport.EVAL_BODY_INCLUDE)))))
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
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.JspTagException import JspTagException
; from javax.servlet.jsp.tagext.TagSupport import TagSupport
; from admin.taghelpers.AuthenticationHelperFactory import AuthenticationHelperFactory
; from admin.taghelpers.AuthenticationRequestHelperFactory import AuthenticationRequestHelperFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionData import WeblisketSessionData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

