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
; package org.allbinary.business.user.commerce.money.payment.gateway
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PaymentGatewayPageData []
  (setv #^ str EXTENSION ".jsp")
  (setv #^ str NAME None)
  (setv #^ str FORWARDMAKEPAYMENT "MakePayment.jsp")
  (setv #^ str PAYMENTOPTIONS None)
  (setv #^ str STARTCHECKOUT None)
  (defn _init_fields [self]
    (when (not-in "MAKEPAYMENT" (vars self))
      (setv self.MAKEPAYMENT None))
    (when (not-in "CHECKOUT" (vars self))
      (setv self.CHECKOUT None))
    (when (not-in "SHIPPING" (vars self))
      (setv self.SHIPPING None))
    (when (not-in "SHIPPINGADDRESS" (vars self))
      (setv self.SHIPPINGADDRESS None))
    (when (not-in "SHIPPINGADDRESSACTION" (vars self))
      (setv self.SHIPPINGADDRESSACTION None))
    (when (not-in "BILLINGADDRESS" (vars self))
      (setv self.BILLINGADDRESS None))
    (when (not-in "PAYMENT" (vars self))
      (setv self.PAYMENT None))
    (when (not-in "AUTHORIZE" (vars self))
      (setv self.AUTHORIZE None))
    (when (not-in "FINISH" (vars self))
      (setv self.FINISH None))
    None)
  (defn __init__ [self #^ str location #^ str paymentMethod]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (__class__._init_fields self)
    (setv paymentMethodString (+ (if (is-not PaymentGatewayPageData.NAME None) PaymentGatewayPageData.NAME "null") (if (is-not paymentMethod None) paymentMethod "null")))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append location)
    (stringBuffer.append "MakePayment")
    (stringBuffer.append PaymentGatewayPageData.EXTENSION)
    (setv self.MAKEPAYMENT (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append paymentMethodString)
    (stringBuffer.append "Checkout")
    (stringBuffer.append PaymentGatewayPageData.EXTENSION)
    (setv self.CHECKOUT (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append paymentMethodString)
    (stringBuffer.append "Shipping")
    (stringBuffer.append PaymentGatewayPageData.EXTENSION)
    (setv self.SHIPPING (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append paymentMethodString)
    (stringBuffer.append "ShippingAddress")
    (stringBuffer.append PaymentGatewayPageData.EXTENSION)
    (setv self.SHIPPINGADDRESS (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append paymentMethodString)
    (stringBuffer.append "ShippingAddressAction")
    (stringBuffer.append PaymentGatewayPageData.EXTENSION)
    (setv self.SHIPPINGADDRESSACTION (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append paymentMethodString)
    (stringBuffer.append "BillingAddress")
    (stringBuffer.append PaymentGatewayPageData.EXTENSION)
    (setv self.BILLINGADDRESS (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append paymentMethodString)
    (stringBuffer.append "Payment")
    (stringBuffer.append PaymentGatewayPageData.EXTENSION)
    (setv self.PAYMENT (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append paymentMethodString)
    (stringBuffer.append "Authorize")
    (stringBuffer.append PaymentGatewayPageData.EXTENSION)
    (setv self.AUTHORIZE (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append paymentMethodString)
    (stringBuffer.append "PaymentFinish")
    (stringBuffer.append PaymentGatewayPageData.EXTENSION)
    (setv self.FINISH (str stringBuffer))
    None))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _PaymentGatewayPageData_NAME []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (. (StringUtil.getInstance) EMPTY_STRING)))

(lazy_static PaymentGatewayPageData "NAME" _PaymentGatewayPageData_NAME)
(defn _PaymentGatewayPageData_PAYMENTOPTIONS []
  (return (+ "PaymentOptions" (if (is-not PaymentGatewayPageData.EXTENSION None) PaymentGatewayPageData.EXTENSION "null"))))

(lazy_static PaymentGatewayPageData "PAYMENTOPTIONS" _PaymentGatewayPageData_PAYMENTOPTIONS)
(defn _PaymentGatewayPageData_STARTCHECKOUT []
  (return (+ "StartCheckout" (if (is-not PaymentGatewayPageData.EXTENSION None) PaymentGatewayPageData.EXTENSION "null"))))

(lazy_static PaymentGatewayPageData "STARTCHECKOUT" _PaymentGatewayPageData_STARTCHECKOUT)

