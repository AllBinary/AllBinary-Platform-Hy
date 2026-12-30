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
; package org.allbinary.logic.communication.http.request.session
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass BasicWeblisketSession []
  (defn _init_fields [self]
    (when (not-in "session" (vars self))
      (setv self.session None))
    (when (not-in "pageContext" (vars self))
      (setv self.pageContext None))
    None)
  (defn __init__ [self #^ PageContext pageContext]
    (__class__._init_fields self)
    (setv self.pageContext pageContext)
    (setv request (pageContext.getRequest))
    (setv self.session (request.getSession True))
    None)
  (defn setRole [self #^ BasicUserRole aRole]
    (import org.allbinary.business.user.role.BasicUserRole [BasicUserRole])
    (import org.allbinary.business.user.role.BasicUserRoleData [BasicUserRoleData])
    (self.session.setAttribute BasicUserRoleData.NAME aRole)
    None)
  (defn getRole [self]
    (import org.allbinary.business.user.role.BasicUserRole [BasicUserRole])
    (import org.allbinary.business.user.role.BasicUserRoleData [BasicUserRoleData])
    (return (self.session.getAttribute BasicUserRoleData.NAME)))
  (defn setPassword [self #^ str password]
    (import org.allbinary.business.user.UserData [UserData])
    (self.session.setAttribute UserData.PASSWORD password)
    None)
  (defn setUserName [self #^ str userName]
    (import org.allbinary.business.user.UserData [UserData])
    (self.session.setAttribute UserData.USERNAME userName)
    None)
  (defn setPaymentMethod [self #^ str value]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (self.session.setAttribute (str PaymentGatewayData.NAME) value)
    None)
  (defn setAuthenticated_j0 [self]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (self.session.setAttribute WeblisketSessionData.AUTHENTICATED (. (BooleanFactory.getInstance) TRUE_STRING))
    None)
  (defn setAttempts [self #^ int value]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (self.session.setAttribute WeblisketSessionData.ATTEMPTS value)
    None)
  (defn setTimeout [self #^ str value]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (self.session.setAttribute WeblisketSessionData.TIMEOUT value)
    None)
  (defn setStoreName [self #^ str value]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (self.session.setAttribute (. (StoreFrontData.getInstance) NAME) value)
    None)
  (defn getWebAppPath [self]
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (return (self.session.getAttribute GLOBALS2.WEBAPPPATH)))
  (defn getUserName [self]
    (import org.allbinary.business.user.UserData [UserData])
    (return (self.session.getAttribute UserData.USERNAME)))
  (defn getPassword [self]
    (import org.allbinary.business.user.UserData [UserData])
    (return (self.session.getAttribute UserData.PASSWORD)))
  (defn getPaymentMethod [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (return (self.session.getAttribute (str PaymentGatewayData.NAME))))
  (defn getAuthentication [self]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (return (self.session.getAttribute WeblisketSessionData.AUTHENTICATED)))
  (defn getAttempts [self]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (return (self.session.getAttribute WeblisketSessionData.ATTEMPTS)))
  (defn getTimeout [self]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (return (self.session.getAttribute WeblisketSessionData.TIMEOUT)))
  (defn getStoreName [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (return (self.session.getAttribute (. (StoreFrontData.getInstance) NAME))))
  (defn setAuthenticated_j1 [self #^ bool value]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (self.session.setAttribute WeblisketSessionData.AUTHENTICATED (. (BooleanFactory.getInstance) FALSE_STRING))
    None)
  (defn setAuthenticated [self #* args]
    (setv implementation (__class__.__dict__.get (+ "setAuthenticated_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (setAuthenticated #* args))))
  (defn clear [self]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.role.BasicUserRoleData [BasicUserRoleData])
    (self.session.removeAttribute WeblisketSessionData.AUTHENTICATED)
    (self.session.removeAttribute WeblisketSessionData.TIMEOUT)
    (self.session.removeAttribute BasicUserRoleData.NAME)
    (self.session.removeAttribute UserData.USERNAME)
    None)
  (defn getCreationTime [self]
    (return (self.session.getCreationTime)))
  (defn getLastAccessedTime [self]
    (setv lastAccessedTime (self.session.getLastAccessedTime))
    (return lastAccessedTime)))

; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.http.HttpSession import HttpSession
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData import PaymentGatewayData
; from org.allbinary.business.user.role.BasicUserRole import BasicUserRole
; from org.allbinary.business.user.role.BasicUserRoleData import BasicUserRoleData
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.globals.GLOBALS2 import GLOBALS2

