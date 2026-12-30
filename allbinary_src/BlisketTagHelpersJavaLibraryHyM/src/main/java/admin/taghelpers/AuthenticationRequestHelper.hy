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
(import admin.taghelpers.TagHelper [TagHelper])
(defclass [java_inherited_overloads] AuthenticationRequestHelper [TagHelper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "request" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "weblisketSession" (vars self))
      (setv self.weblisketSession None))
    (when (not-in "request" (vars self))
      (setv self.request None))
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
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.weblisketSession (WeblisketSession hashMap pageContext))
    (setv self.request (pageContext.getRequest))
    None)
  (defn _constructor2_2 [self #^ HashMap hashMap #^ HttpServletRequest httpServletRequest]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.weblisketSession (WeblisketSession hashMap httpServletRequest))
    (setv self.request httpServletRequest)
    None)
  (defn generateNewPassword [self]
    (if (and (is-not self.weblisketSession None) (is-not (self.weblisketSession.getId) None))
      (do
        (setv startIndex (len (self.weblisketSession.getId)))
        (if (>= startIndex 8)
          (return (java_substring (self.weblisketSession.getId) (if (and (<= (setx _jw (- startIndex 8)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
          (raise (Exception "Error Generating New Password"))))
      (raise (Exception "No Session Available For Generating New Password")))
    None)
  (defn newPassword [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.data.tables.user.UserEntityInterface [UserEntityInterface])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.logic.communication.smtp.email.NewPasswordEmail [NewPasswordEmail])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv userName (self.request.getParameter WeblisketSessionData.REMOVABLEUSERNAME))
      (setv email (self.request.getParameter UserData.MAINEMAIL))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
        (self.logUtil.putF (+ "Generating New Password For: " (if (is-not userName None) userName "null")) self "newPassword()"))
      (setv userEntityInterface (UserEntityFactory.getInstance))
      (setv userInterface (userEntityInterface.getUser userName))
      (when (!= (java_compare_to (userInterface.getMainEmail) email) 0)
        (when (and (is-not (userInterface.getSecondaryEmail) None) (!= (java_compare_to (userInterface.getSecondaryEmail) email) 0))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
            (self.logUtil.putF "Requested Email Is Not In User Profile" self "newPassword()"))
          (return False)))
      (setv newPassword (self.generateNewPassword))
      (userInterface.setPassword newPassword)
      (setv newPasswordHashMap (userInterface.toPasswordHashMap))
      (. (UserEntityFactory.getInstance) (update userName newPasswordHashMap))
      (. (NewPasswordEmail self.abeClientInformation userInterface newPassword) (process))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
        (self.logUtil.putF (+ "Generated New Password For: " (if (is-not userName None) userName "null")) self "newPassword()"))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "newPassword()" e))
        (return False)))
    None)
  (defn changePassword [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.business.user.password.Password [Password])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.data.tables.user.UserEntityInterface [UserEntityInterface])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.logic.communication.smtp.email.NewPasswordEmail [NewPasswordEmail])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv userName (self.request.getParameter WeblisketSessionData.REMOVABLEUSERNAME))
      (setv passwordString (self.request.getParameter WeblisketSessionData.REMOVABLEPASSWORD))
      (setv newPassword (self.request.getParameter WeblisketSessionData.REMOVABLENEWPASSWORD))
      (setv newReenteredPassword (self.request.getParameter WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
        (self.logUtil.putF (+ "Changing Password For User: " (if (is-not userName None) userName "null")) self "changePassword()"))
      (setv password (Password newPassword))
      (when (not (java_predicate password "isValid"))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
          (self.logUtil.putF "New Password Is Not Valid" self "changePassword()"))
        (return False))
      (when (!= (java_compare_to newPassword newReenteredPassword) 0)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
          (self.logUtil.putF "New Password Fields Do Not Match" self "changePassword()"))
        (return False))
      (setv sessionPassword (self.weblisketSession.getPassword))
      (setv userEntityInterface (UserEntityFactory.getInstance))
      (setv userInterface (userEntityInterface.getUser userName))
      (setv login (userEntityInterface.login userName passwordString))
      (when (= (java_compare_to login GLOBALS2.LOGINSUCCESS) 0)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
          (self.logUtil.putF "Authentication Successful" self "changePassword()"))
        (setv newPasswordHashMap (password.toHashMap None))
        (. (UserEntityFactory.getInstance) (update userName newPasswordHashMap))
        (. (NewPasswordEmail self.abeClientInformation userInterface newPassword) (process))
        (return True))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
        (self.logUtil.putF "Authentication Failed" self "changePassword()"))
      (return False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put "Authentication Failed" self "changePassword()" e))
        (return False)))
    None)
  (defn isRoleValid [self #^ str userName #^ str password #^ BasicArrayList roles]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.business.user.role.BasicUserRole [BasicUserRole])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.data.tables.user.UserEntityInterface [UserEntityInterface])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv userEntityInterface (UserEntityFactory.getInstance))
      (setv userInterface (userEntityInterface.getUser userName))
      (when (is (userInterface.getRole) None)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
          (self.logUtil.putF (+ "Role is null: " (java_str (userInterface.getRole)) " Valid Roles: " (if (is-not (setx _js (str roles)) None) _js "null")) self "isRoleValid()"))
        (return False))
      (setv basicUserRoleArray (roles.toArray))
      (setv size (len basicUserRoleArray))
      (for [index (range 0 size)]
        (setv nextRole (get basicUserRoleArray index))
        (when (java_equals (. (userInterface.getRole) (getBasicUserRole)) nextRole)
          (userInterface.validateSession self.weblisketSession)
          (self.request.removeAttribute WeblisketSessionData.REMOVABLEUSERNAME)
          (self.request.removeAttribute WeblisketSessionData.REMOVABLEPASSWORD)
          (return True)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Role is not valid: ")
        (stringBuffer.append (str (userInterface.getRole)))
        (stringBuffer.append " Valid Roles: ")
        (stringBuffer.append (str roles))
        (self.logUtil.putF (str stringBuffer) self "isRoleValid()"))
      (return False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "isRoleValid()" e))
        (return False)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.business.user.password.Password import Password
; from org.allbinary.business.user.role.BasicUserRole import BasicUserRole
; from org.allbinary.data.tables.user.UserEntityFactory import UserEntityFactory
; from org.allbinary.data.tables.user.UserEntityInterface import UserEntityInterface
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionData import WeblisketSessionData
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface import WeblisketSessionInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.email.NewPasswordEmail import NewPasswordEmail
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

