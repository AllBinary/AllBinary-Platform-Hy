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
(import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
(defclass WeblisketSession [WeblisketSessionInterface]
  (defn _init_fields [self]
    (when (not-in "session" (vars self))
      (setv self.session None))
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
    (import java.util.HashMap [HashMap])
    (__class__.__jconstructor2 self hashMap (pageContext.getRequest))
    None)
  (defn _constructor2_2 [self #^ HashMap hashMap #^ HttpServletRequest httpServletRequest]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (__class__._init_fields self)
    (setv propertiesHashMap hashMap)
    (setv request httpServletRequest)
    (setv self.session (request.getSession True))
    (when (is (self.getStoreName) None)
      (self.setStoreName (propertiesHashMap.get (. (StoreFrontData.getInstance) NAME))))
    None)
  (defn getId [self]
    (return (self.session.getId)))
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
  (defn setRole [self #^ UserRole aRole]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (self.session.setAttribute UserRoleData.NAME aRole)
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
  (defn getRole [self]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (import org.allbinary.business.user.role.UserRoleB [UserRoleB])
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (setv userRole (self.session.getAttribute UserRoleData.NAME))
    (if (is-not userRole None)
      (return (UserRoleB.getRole (. (userRole.getBasicUserRole) (getRole))))
      (return None))
    None)
  (defn getOrder [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.inventory.basket.Basket [Basket])
    (import org.allbinary.business.user.commerce.inventory.order.Order [Order])
    (import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv storeFrontInterface (StoreFrontFactory.getInstance (self.getStoreName)))
    (setv basketName (storeFrontInterface.getBasketName))
    (if (not (. (StringValidationUtil.getInstance) (isEmpty basketName)))
      (do
        (setv orderInterface (self.session.getAttribute basketName))
        (when (is orderInterface None)
          (setv orderInterface (Order (Basket))))
        (self.session.setAttribute basketName orderInterface)
        (return orderInterface))
      (raise (Exception "Basket Name Not Found")))
    None)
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
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (self.session.removeAttribute WeblisketSessionData.AUTHENTICATED)
    (self.session.removeAttribute WeblisketSessionData.TIMEOUT)
    (self.session.removeAttribute UserRoleData.NAME)
    (self.session.removeAttribute UserData.USERNAME)
    None)
  (defn getCreationTime [self]
    (return (self.session.getCreationTime)))
  (defn getLastAccessedTime [self]
    (return (self.session.getLastAccessedTime)))
  (defn removeBasket [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv storeFrontInterface (StoreFrontFactory.getInstance (self.getStoreName)))
    (setv basketName (storeFrontInterface.getBasketName))
    (when (not (. (StringValidationUtil.getInstance) (isEmpty basketName)))
      (self.session.removeAttribute basketName))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.http.HttpSession import HttpSession
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.commerce.inventory.basket.Basket import Basket
; from org.allbinary.business.user.commerce.inventory.order.Order import Order
; from org.allbinary.business.user.commerce.inventory.order.OrderInterface import OrderInterface
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData import PaymentGatewayData
; from org.allbinary.business.user.role.UserRole import UserRole
; from org.allbinary.business.user.role.UserRoleB import UserRoleB
; from org.allbinary.business.user.role.UserRoleData import UserRoleData
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.globals.GLOBALS2 import GLOBALS2

