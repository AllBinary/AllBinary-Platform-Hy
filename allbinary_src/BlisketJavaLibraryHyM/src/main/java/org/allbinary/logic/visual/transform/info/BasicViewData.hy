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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicViewData []
  (setv #^ BasicViewData instance None)
  (defn _init_fields [self]
    (setv self.GENERICDIR "generic/")
    (setv self.USERDIR (+ (if (is-not self.GENERICDIR None) self.GENERICDIR "null") "user/"))
    (setv self.ADDRESSDIR (+ (if (is-not self.USERDIR None) self.USERDIR "null") "address/"))
    (setv self.BILLINGADDRESSDIR (+ (if (is-not self.ADDRESSDIR None) self.ADDRESSDIR "null") "billing/"))
    (setv self.SHIPPINGADDRESSDIR (+ (if (is-not self.ADDRESSDIR None) self.ADDRESSDIR "null") "shipping/"))
    (setv self.COMMERCEDIR (+ (if (is-not self.USERDIR None) self.USERDIR "null") "commerce/"))
    (setv self.INVENTORYDIR (+ (if (is-not self.COMMERCEDIR None) self.COMMERCEDIR "null") "inventory/"))
    (setv self.BASKETDIR (+ (if (is-not self.INVENTORYDIR None) self.INVENTORYDIR "null") "basket/"))
    (setv self.ITEMDIR (+ (if (is-not self.INVENTORYDIR None) self.INVENTORYDIR "null") "item/"))
    (setv self.MONEYDIR (+ (if (is-not self.COMMERCEDIR None) self.COMMERCEDIR "null") "money/"))
    (setv self.SHIPPINGDIR (+ (if (is-not self.COMMERCEDIR None) self.COMMERCEDIR "null") "shipping/"))
    (setv self.ORDERDIR (+ (if (is-not self.INVENTORYDIR None) self.INVENTORYDIR "null") "order/"))
    (setv self.ORDEREMAILDIR (+ (if (is-not self.ORDERDIR None) self.ORDERDIR "null") "email/"))
    (setv self.ORDERHISTORYDIR (+ (if (is-not self.ORDERDIR None) self.ORDERDIR "null") "history/"))
    (setv self.ORDERREVIEWDIR (+ (if (is-not self.ORDERDIR None) self.ORDERDIR "null") "review/"))
    (setv self.PAYMENTDIR (+ (if (is-not self.MONEYDIR None) self.MONEYDIR "null") "payment/"))
    (setv self.GENERATIONDIR (+ (if (is-not self.GENERICDIR None) self.GENERICDIR "null") "generation/"))
    (setv self.PRODUCTSDIR (+ (if (is-not self.GENERICDIR None) self.GENERICDIR "null") "products/"))
    (setv self.IGNOREXMLXSL (+ (if (is-not self.GENERICDIR None) self.GENERICDIR "null") "ignoreXmlView.xsl"))
    (setv self.REVIEWORDERVIEWXSL (+ (if (is-not self.ORDERREVIEWDIR None) self.ORDERREVIEWDIR "null") "reviewOrderView.xsl"))
    (setv self.ORDERVIEWXSL self.REVIEWORDERVIEWXSL)
    (setv self.INVENTORYXSL (+ (if (is-not self.INVENTORYDIR None) self.INVENTORYDIR "null") "inventory.xsl"))
    (setv self.BASKETXSL (+ (if (is-not self.BASKETDIR None) self.BASKETDIR "null") "basket.xsl"))
    (setv self.CHECKOUTBASKETXSL (+ (if (is-not self.BASKETDIR None) self.BASKETDIR "null") "staticBasket.xsl"))
    (setv self.MINIBASKETXSL (+ (if (is-not self.BASKETDIR None) self.BASKETDIR "null") "miniBasket.xsl"))
    (setv self.BILLINGADDRESSCHANGEFORMXSL (+ (if (is-not self.BILLINGADDRESSDIR None) self.BILLINGADDRESSDIR "null") "billingAddressChangeForm.xsl"))
    (setv self.BILLINGADDRESSINPUTFORMXSL (+ (if (is-not self.BILLINGADDRESSDIR None) self.BILLINGADDRESSDIR "null") "billingAddressInputForm.xsl"))
    (setv self.BILLINGADDRESSVIEWXSL (+ (if (is-not self.BILLINGADDRESSDIR None) self.BILLINGADDRESSDIR "null") "billingAddressView.xsl"))
    (setv self.SHIPPINGADDRESSCHANGEFORMXSL (+ (if (is-not self.SHIPPINGADDRESSDIR None) self.SHIPPINGADDRESSDIR "null") "shippingAddressChangeForm.xsl"))
    (setv self.SHIPPINGADDRESSINPUTFORMXSL (+ (if (is-not self.SHIPPINGADDRESSDIR None) self.SHIPPINGADDRESSDIR "null") "shippingAddressInputForm.xsl"))
    (setv self.SHIPPINGADDRESSVIEWXSL (+ (if (is-not self.SHIPPINGADDRESSDIR None) self.SHIPPINGADDRESSDIR "null") "shippingAddressView.xsl"))
    (setv self.NEWTAXADDRESSXSL (+ (if (is-not self.SHIPPINGADDRESSDIR None) self.SHIPPINGADDRESSDIR "null") "newTaxAddressView.xsl"))
    (setv self.EDITTAXADDRESSXSL (+ (if (is-not self.SHIPPINGADDRESSDIR None) self.SHIPPINGADDRESSDIR "null") "editTaxAddressView.xsl"))
    (setv self.SHIPPINGMETHODSXSL (+ (if (is-not self.SHIPPINGDIR None) self.SHIPPINGDIR "null") "shippingMethods.xsl"))
    (setv self.ORDERCUSTOMEREMAILVIEWXSL (+ (if (is-not self.ORDEREMAILDIR None) self.ORDEREMAILDIR "null") "orderCustomerEmailView.xsl"))
    (setv self.ORDERMANAGEREMAILVIEWXSL (+ (if (is-not self.ORDEREMAILDIR None) self.ORDEREMAILDIR "null") "orderManagerEmailView.xsl"))
    (setv self.EDITCUSTOMERXSL (+ (if (is-not self.USERDIR None) self.USERDIR "null") "editCustomerInputForm.xsl"))
    (setv self.ORDERHISTORYXSL (+ (if (is-not self.ORDERHISTORYDIR None) self.ORDERHISTORYDIR "null") "orderHistory.xsl"))
    (setv self.PAYMENTVIEWXSL (+ (if (is-not self.PAYMENTDIR None) self.PAYMENTDIR "null") "paymentView.xsl"))
    (setv self.SUMMARYXSL (+ (if (is-not self.ITEMDIR None) self.ITEMDIR "null") "summary/summary.xsl"))
    (setv self.PAYMENTGATEWAYOPTIONSXSL (+ (if (is-not self.PAYMENTDIR None) self.PAYMENTDIR "null") "paymentGatewayOptions.xsl"))
    (setv self.MAKEPAYMENTVIEWXSL (+ (if (is-not self.PAYMENTDIR None) self.PAYMENTDIR "null") "invoice/" "makePayment.xsl"))
    None)
  (defn [staticmethod] getInstance []
    (return BasicViewData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _BasicViewData_instance []
  (return (BasicViewData)))

(lazy_static BasicViewData "instance" _BasicViewData_instance)

