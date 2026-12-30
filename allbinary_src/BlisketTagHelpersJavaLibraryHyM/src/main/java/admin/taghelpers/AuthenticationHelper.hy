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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import datetime)
(import java.util.Calendar [Calendar])
(import admin.taghelpers.TagHelper [TagHelper])
(defclass [java_inherited_overloads] AuthenticationHelper [TagHelper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "authenticated" None))
    (. (vars self) (setdefault "sessionUserName" None))
    (. (vars self) (setdefault "role" None))
    (. (vars self) (setdefault "timeout" None))
    (. (vars self) (setdefault "attemptsInteger" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "weblisketSession" (vars self))
      (setv self.weblisketSession None))
    (when (not-in "authenticated" (vars self))
      (setv self.authenticated None))
    (when (not-in "sessionUserName" (vars self))
      (setv self.sessionUserName None))
    (when (not-in "role" (vars self))
      (setv self.role None))
    (when (not-in "timeout" (vars self))
      (setv self.timeout None))
    (when (not-in "attemptsInteger" (vars self))
      (setv self.attemptsInteger None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 2)
      (__class__.__jconstructor2 self #* args))
    None)
  (defn __jconstructor2 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HashMap")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "PageContext")))))
      (__class__._constructor2_1 self #* args)
      (__class__._constructor2_2 self #* args))
    None)
  (defn _constructor2_1 [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (__class__.__jconstructor2 self hashMap (pageContext.getRequest))
    None)
  (defn _constructor2_2 [self #^ HashMap hashMap #^ HttpServletRequest httpServletRequest]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.weblisketSession (WeblisketSession hashMap httpServletRequest))
    (self.getFormData)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATION))
      (self.logUtil.putF (self.outputSessionInfo) self self.commonStrings.CONSTRUCTOR))
    None)
  (defn getFormData [self]
    (setv self.authenticated (self.weblisketSession.getAuthentication))
    (setv self.sessionUserName (self.weblisketSession.getUserName))
    (setv self.role (self.weblisketSession.getRole))
    (setv self.attemptsInteger (self.weblisketSession.getAttempts))
    (setv self.timeout (self.weblisketSession.getTimeout))
    None)
  (defn invalidateSession [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.weblisketSession.clear)
      (return (int TagSupport.EVAL_BODY_INCLUDE))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATIONERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "invalidateSession()" e))
        (return None)))
    None)
  (defn isSessionOld [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (if (is-not self.role None)
      (do
        (setv timeCreated (self.weblisketSession.getCreationTime))
        (setv sessionTimout (self.role.getSessionTimeout))
        (setv calendar (Calendar.getInstance))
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
    (return (java_predicate self "isRarelyUsedSession")))
  (defn isRarelyUsedSession [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (if (is-not self.role None)
      (do
        (setv timeCreated (self.weblisketSession.getCreationTime))
        (setv lastAccess (self.weblisketSession.getLastAccessedTime))
        (setv inactivityAllowed (self.role.getSessionInactivityTimeout))
        (setv calendar (Calendar.getInstance))
        (setv timeFirst (- (calendar.getTimeInMillis) lastAccess))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATION))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Session Is Rarely Used - Timeout: ")
          (stringBuffer.appendlong lastAccess)
          (stringBuffer.append " Eval: ")
          (stringBuffer.appendlong timeFirst)
          (stringBuffer.append " > ")
          (stringBuffer.appendlong inactivityAllowed)
          (self.logUtil.putF (str stringBuffer) self "isRarelyUsedSession()")))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATION))
        (self.logUtil.putF "Role Is Not In Session" self "isRarelyUsedSession()")))
    (return False))
  (defn validRole [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Trying New login<p/>")
      (return (str stringBuffer))
      (except [e Exception]
        (setv error "Failed to set valid role")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATIONERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "validRole()" e))
        (return error)))
    None)
  (defn invalidRole [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.weblisketSession.setAuthenticated False)
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Sorry your username and password is invalid on this page. ")
      (stringBuffer.append "Trying New login<p/>")
      (return (str stringBuffer))
      (except [e Exception]
        (setv error "Failed to set role invalid")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATIONERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "invalidRole()" e))
        (return error)))
    None)
  (defn isAuthenticated [self]
    (import org.allbinary.logic.java.bool.BooleanUtil [BooleanUtil])
    (if (. (BooleanUtil.getInstance) (getFromString self.authenticated))
      (return True)
      (return False))
    None)
  (defn isAuthenticationSessionValid [self #^ BasicArrayList roles]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.business.user.role.BasicUserRole [BasicUserRole])
    (import org.allbinary.business.user.role.UserRoleFactory [UserRoleFactory])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.data.tables.user.UserEntityInterface [UserEntityInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (if (is-not self.role None)
        (when (java_predicate self "isAuthenticated")
          (when (is-not self.sessionUserName None)
            (setv basicUserRole (self.role.getBasicUserRole))
            (setv basicUserRoleArray (roles.toArray))
            (setv size (len basicUserRoleArray))
            (for [index (range 0 size)]
              (setv mustBeOfRole (get basicUserRoleArray index))
              (when (java_equals basicUserRole mustBeOfRole)
                (when (java_equals basicUserRole (. (UserRoleFactory.getInstance) CUSTOMER))
                  (setv userEntityInterface (UserEntityFactory.getInstance))
                  (setv userInterface (userEntityInterface.getUser self.sessionUserName))
                  (when (not (java_predicate userInterface "isSessionValid"))
                    (return False)))
                (return True))))
          (return False))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATION))
          (self.logUtil.putF "Role Is Not In Session" self "isAuthenticationSessionValid()")))
      (return False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATIONERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isAuthenticatedSessionValid()" e))
        (return False)))
    None)
  (defn nextAttempt [self]
    (if (and (is-not self.attemptsInteger None) (> (int self.attemptsInteger) 0))
      (self.weblisketSession.setAttempts (int (if (and (<= (setx _jw (+ (int self.attemptsInteger) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (self.weblisketSession.setAttempts (int 1)))
    None)
  (defn processIfNewLogin [self #^ str userName #^ str password]
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.data.tables.user.UserEntityInterface [UserEntityInterface])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATIONERROR))
        (self.logUtil.putF (+ "Starting: " (if (is-not userName None) userName "null")) self "processIfNewLogin()"))
      (when (and (is-not userName None) (!= (java_compare_to userName (. (StringUtil.getInstance) EMPTY_STRING)) 0) (is-not password None) (!= (java_compare_to password (. (StringUtil.getInstance) EMPTY_STRING)) 0))
        (setv login None)
        (setv userEntityInterface (UserEntityFactory.getInstance))
        (setv login (userEntityInterface.login userName password))
        (when (= (java_compare_to login GLOBALS2.LOGINSUCCESS) 0)
          (setv userInterface (userEntityInterface.getUser userName))
          (when (java_predicate userInterface "isSessionValid")
            (self.weblisketSession.setAttempts (int 0))
            (return True)))
        (self.nextAttempt)
        (return False))
      (self.nextAttempt)
      (return False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATIONERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "processIfNewLogin()" e))
        (return False)))
    None)
  (defn processInvalidation [self]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.java.bool.BooleanUtil [BooleanUtil])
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
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) AUTHENTICATIONERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "processInvalidation()" e))
        (return False)))
    None)
  (defn outputSessionInfo [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv calendar (Calendar.getInstance))
      (setv timeCreated (self.weblisketSession.getCreationTime))
      (setv stringBuffer (StringMaker))
      (setv lastAccess (self.weblisketSession.getLastAccessedTime))
      (stringBuffer.append (+ "Time Since Last Access: " (java_str (- (calendar.getTimeInMillis) lastAccess)) "<br/>\n"))
      (if (is-not self.role None)
        (do
          (stringBuffer.append "Auth: ")
          (stringBuffer.append self.authenticated)
          (stringBuffer.append " UserName: ")
          (stringBuffer.append self.sessionUserName)
          (stringBuffer.append " Role: ")
          (stringBuffer.append (str self.role))
          (stringBuffer.append "<br/>\n")
          (stringBuffer.append "Time Left: ")
          (stringBuffer.appendlong (int (- (self.role.getSessionTimeout) (- (calendar.getTimeInMillis) timeCreated))))
          (stringBuffer.append "<br/>\n")
          (stringBuffer.append "Inactivity Time Allowed: ")
          (stringBuffer.appendlong (int (self.role.getSessionTimeout)))
          (stringBuffer.append "<br/>\n")
          (stringBuffer.append "Inactivity Time Allowed: ")
          (stringBuffer.appendlong (int (self.role.getSessionInactivityTimeout)))
          (stringBuffer.append "<br/>\n"))
        (stringBuffer.append "Role Is Not Set<br/>\n"))
      (return (str stringBuffer))
      (except [e Exception]
        (return "Error")))
    None)
  (defn getRole [self]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (return self.role)))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from javax.servlet.jsp.tagext.TagSupport import TagSupport
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.business.user.role.BasicUserRole import BasicUserRole
; from org.allbinary.business.user.role.UserRole import UserRole
; from org.allbinary.business.user.role.UserRoleFactory import UserRoleFactory
; from org.allbinary.data.tables.user.UserEntityFactory import UserEntityFactory
; from org.allbinary.data.tables.user.UserEntityInterface import UserEntityInterface
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.java.bool.BooleanUtil import BooleanUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

