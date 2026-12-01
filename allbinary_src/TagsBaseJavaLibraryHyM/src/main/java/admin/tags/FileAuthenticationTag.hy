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
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import datetime)
(import tags.CustomTagSupport [CustomTagSupport])
(defclass [java_inherited_overloads] FileAuthenticationTag [CustomTagSupport]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "attemptsInteger" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "command" None))
    (. (vars self) (setdefault "userName" None))
    (. (vars self) (setdefault "password" None))
    (. (vars self) (setdefault "newPassword" None))
    (. (vars self) (setdefault "authenticated" None))
    (. (vars self) (setdefault "sessionUserName" None))
    (. (vars self) (setdefault "role" None))
    (. (vars self) (setdefault "timeout" None))
    (. (vars self) (setdefault "roles" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "attemptsInteger" (vars self))
      (setv self.attemptsInteger None))
    (when (not-in "weblisketSession" (vars self))
      (setv self.weblisketSession None))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "command" (vars self))
      (setv self.command None))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    (when (not-in "password" (vars self))
      (setv self.password None))
    (when (not-in "newPassword" (vars self))
      (setv self.newPassword None))
    (when (not-in "authenticated" (vars self))
      (setv self.authenticated None))
    (when (not-in "sessionUserName" (vars self))
      (setv self.sessionUserName None))
    (when (not-in "role" (vars self))
      (setv self.role None))
    (when (not-in "timeout" (vars self))
      (setv self.timeout None))
    (when (not-in "roles" (vars self))
      (setv self.roles None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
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
    (setv self.newPassword value)
    None)
  (defn setRoles [self values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.roles values)
    None)
  (defn makeSessionValid [self storedRole userName]
    (import org.allbinary.business.user.role.BasicUserRole [BasicUserRole])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (self.weblisketSession.setAuthenticated)
    (self.weblisketSession.setRole storedRole)
    (self.weblisketSession.setUserName userName)
    (self.request.removeAttribute WeblisketSessionData.REMOVABLEUSERNAME)
    (self.request.removeAttribute WeblisketSessionData.REMOVABLEPASSWORD)
    None)
  (defn getFormData [self]
    (setv self.authenticated (self.weblisketSession.getAuthentication))
    (setv self.sessionUserName (self.weblisketSession.getUserName))
    (setv self.role (self.weblisketSession.getRole))
    (setv self.attemptsInteger (self.weblisketSession.getAttempts))
    (setv self.timeout (self.weblisketSession.getTimeout))
    None)
  (defn nextAttempt [self]
    (if (and (is-not self.attemptsInteger None) (> (int self.attemptsInteger) 0))
      (self.weblisketSession.setAttempts (int (+ (int self.attemptsInteger) 1)))
      (self.weblisketSession.setAttempts (int 1)))
    None)
  (defn changePassword [self]
    (import org.allbinary.business.init.InstallerInfo [InstallerInfo])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv userName (self.request.getParameter WeblisketSessionData.REMOVABLEUSERNAME))
      (setv password (self.request.getParameter WeblisketSessionData.REMOVABLEPASSWORD))
      (setv newPassword (self.request.getParameter WeblisketSessionData.REMOVABLENEWPASSWORD))
      (setv newReenteredPassword (self.request.getParameter WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD))
      (when (!= (- (> newPassword newReenteredPassword) (< newPassword newReenteredPassword)) 0)
        (return False))
      (setv installerInfo (InstallerInfo))
      (when (installerInfo.isValid userName password)
        (installerInfo.setPassword newPassword)
        (installerInfo.write)
        (self.weblisketSession.setUserName userName)
        (self.weblisketSession.setPassword newPassword)
        (return True))
      (return False)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "invalidateSession()" e))
        (return False)))
    None)
  (defn invalidateSession [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.weblisketSession.clear)
      (return (int (int TagSupport.EVAL_BODY_INCLUDE)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "invalidateSession()" e))
        (return TagSupport.SKIP_BODY)))
    None)
  (defn isSessionOld [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (if (is-not self.role None)
        (do
          (setv timeCreated (self.weblisketSession.getCreationTime))
          (setv sessionTimout (self.role.getSessionTimeout))
          (setv calendar (datetime.datetime.now))
          (setv timeFirst (- (calendar.getTimeInMillis) sessionTimout))
          (when (> timeFirst timeCreated)
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATION))
              (setv stringBuffer (StringMaker))
              (stringBuffer.append "Session Is Old - Timeout: ")
              (stringBuffer.appendlong sessionTimout)
              (stringBuffer.append " Eval: ")
              (stringBuffer.appendlong timeFirst)
              (stringBuffer.append " > ")
              (stringBuffer.appendlong timeCreated)
              (self.logUtil.putF (str stringBuffer) self "isSessionOld()"))
            (return True)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATION))
          (self.logUtil.putF "Role Is Not In Session" self "isSessionOld()")))
      (return (java_predicate self "isRarelyUsedSession"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isSessionOld()" e))
        (return False)))
    None)
  (defn isRarelyUsedSession [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (if (is-not self.role None)
      (do
        (setv timeCreated (self.weblisketSession.getCreationTime))
        (setv lastAccess (self.weblisketSession.getLastAccessedTime))
        (setv timePassed (self.role.getSessionInactivityTimeout))
        (setv calendar (datetime.datetime.now))
        (setv timeFirst (- (calendar.getTimeInMillis) lastAccess))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATION))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Session Is Rarely Used - Timeout: ")
          (stringBuffer.appendlong lastAccess)
          (stringBuffer.append " Eval: ")
          (stringBuffer.appendlong timeFirst)
          (stringBuffer.append " > ")
          (stringBuffer.appendlong timePassed)
          (self.logUtil.putF (str stringBuffer) self "isRarelyUsedSession()")))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATION))
        (self.logUtil.putF "Role Is Not In Session" self "isRarelyUsedSession()")))
    (return False))
  (defn isRoleValid [self]
    (import org.allbinary.business.user.role.BasicUserRoleFactory [BasicUserRoleFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.makeSessionValid (. (BasicUserRoleFactory.getInstance) INSTALLER) self.userName)
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isRoleValid()" e))
        (return False)))
    None)
  (defn validRole [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Trying New login<p>")
      (return (str stringBuffer))
      (except [e Exception]
        (setv error "Failed to set valid role")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "validRole()" e))
        (return error)))
    None)
  (defn invalidRole [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.weblisketSession.setAuthenticated False)
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Sorry your username and password is invalid on this page.")
      (stringBuffer.append "Trying New login<p>")
      (return (str stringBuffer))
      (except [e Exception]
        (setv error "Failed to set role invalid")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "invalidRole()" e))
        (return error)))
    None)
  (defn isAuthenticationSessionValid [self]
    (import org.allbinary.business.user.role.BasicUserRole [BasicUserRole])
    (import org.allbinary.logic.java.bool.BooleanUtil [BooleanUtil])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (. (BooleanUtil.getInstance) (getFromString self.authenticated))
        (setv size (self.roles.size))
        (for [index (range 0 size)]
          (setv mustBeOfRole (self.roles.get index))
          (when (and (is-not self.sessionUserName None) (java_equals self.role mustBeOfRole))
            (return True)))
        (return False))
      (return False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isAuthenticationSessionValid()" e))
        (return False)))
    None)
  (defn processIfNewLogin [self]
    (import org.allbinary.business.init.InstallerInfo [InstallerInfo])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
        (self.logUtil.putF (+ "Starting for User: " self.userName " Attempt: " (str (self.weblisketSession.getAttempts))) self "processIfNewLogin()"))
      (when (and (is-not self.userName None) (!= (- (> self.userName (. (StringUtil.getInstance) EMPTY_STRING)) (< self.userName (. (StringUtil.getInstance) EMPTY_STRING))) 0) (is-not self.password None) (!= (- (> self.password (. (StringUtil.getInstance) EMPTY_STRING)) (< self.password (. (StringUtil.getInstance) EMPTY_STRING))) 0))
        (setv login None)
        (setv installerInfo (InstallerInfo))
        (if (installerInfo.isValid self.userName self.password)
          (setv login GLOBALS2.LOGINSUCCESS)
          (setv login GLOBALS2.LOGINFAILED))
        (when (= (- (> login GLOBALS2.LOGINSUCCESS) (< login GLOBALS2.LOGINSUCCESS)) 0)
          (self.weblisketSession.setAttempts (int 0))
          (return True))
        (self.nextAttempt)
        (return False))
      (self.nextAttempt)
      (return False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "processIfNewLogin()" e))
        (return False)))
    None)
  (defn processInvalidation [self]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.java.bool.BooleanUtil [BooleanUtil])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (. (BooleanUtil.getInstance) (getFromString self.timeout))
        (self.invalidateSession)
        (return True))
      (when True
        (self.weblisketSession.setTimeout (. (BooleanFactory.getInstance) TRUE_STRING))
        (return False))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isSetToInvalidate()" e))
        (return False)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.communication.http.request.session.BasicWeblisketSession [BasicWeblisketSession])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringUtil (StringUtil.getInstance))
      (setv self.request (self.pageContext.getRequest))
      (setv self.weblisketSession (BasicWeblisketSession self.pageContext))
      (self.getFormData)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
        (self.logUtil.putF "Started" self self.tagStrings.DO_START_TAG))
      (when (is-not self.command None)
        (cond
          (= (- (> self.command GLOBALS2.CHANGEPASSWORD) (< self.command GLOBALS2.CHANGEPASSWORD)) 0)
            (do
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                (self.logUtil.putF "Change Password" self self.tagStrings.DO_START_TAG))
              (if (not (self.changePassword))
                (do
                  (. (self.pageContext.getOut) (print_ "Password Change Attempt Failed.<p>"))
                  (return self.EVAL_BODY_INCLUDE))
                (do
                  (. (self.pageContext.getOut) (print_ "Password Changed Successfully.<p>"))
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
                  (when (and (is-not self.userName None) (!= (- (> self.userName (. (StringUtil.getInstance) EMPTY_STRING)) (< self.userName (. (StringUtil.getInstance) EMPTY_STRING))) 0) (is-not self.password None) (!= (- (> self.password (. (StringUtil.getInstance) EMPTY_STRING)) (< self.password (. (StringUtil.getInstance) EMPTY_STRING))) 0))
                    (. (self.pageContext.getOut) (print_ "Sorry your username and/or password is invalid.<p>")))))
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
                (setv stringBuffer (StringMaker))
                (stringBuffer.append "Major authentication error - userName: ")
                (stringBuffer.append self.userName)
                (stringBuffer.append " Password: ")
                (stringBuffer.append self.password)
                (stringBuffer.append " Command: ")
                (stringBuffer.append self.command)
                (self.logUtil.putF (str stringBuffer) self self.tagStrings.DO_START_TAG))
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

; from java.util.Calendar import Calendar
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.JspTagException import JspTagException
; from javax.servlet.jsp.tagext.TagSupport import TagSupport
; from org.allbinary.business.init.InstallerInfo import InstallerInfo
; from org.allbinary.business.user.role.BasicUserRole import BasicUserRole
; from org.allbinary.business.user.role.BasicUserRoleFactory import BasicUserRoleFactory
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.http.request.session.BasicWeblisketSession import BasicWeblisketSession
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionData import WeblisketSessionData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.java.bool.BooleanUtil import BooleanUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

