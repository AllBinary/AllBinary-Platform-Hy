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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicViewData []
  (setv #^ BasicViewData instance None)
  (defn _init_fields [self]
    (setv self.GENERICDIR "generic/")
    (setv self.USERDIR (+ self.GENERICDIR "user/"))
    (setv self.ADDRESSDIR (+ self.USERDIR "address/"))
    (setv self.BILLINGADDRESSDIR (+ self.ADDRESSDIR "billing/"))
    (setv self.SHIPPINGADDRESSDIR (+ self.ADDRESSDIR "shipping/"))
    (setv self.COMMERCEDIR (+ self.USERDIR "commerce/"))
    (setv self.INVENTORYDIR (+ self.COMMERCEDIR "inventory/"))
    (setv self.BASKETDIR (+ self.INVENTORYDIR "basket/"))
    (setv self.ITEMDIR (+ self.INVENTORYDIR "item/"))
    (setv self.MONEYDIR (+ self.COMMERCEDIR "money/"))
    (setv self.SHIPPINGDIR (+ self.COMMERCEDIR "shipping/"))
    (setv self.ORDERDIR (+ self.INVENTORYDIR "order/"))
    (setv self.ORDEREMAILDIR (+ self.ORDERDIR "email/"))
    (setv self.ORDERHISTORYDIR (+ self.ORDERDIR "history/"))
    (setv self.ORDERREVIEWDIR (+ self.ORDERDIR "review/"))
    (setv self.PAYMENTDIR (+ self.MONEYDIR "payment/"))
    (setv self.GENERATIONDIR (+ self.GENERICDIR "generation/"))
    (setv self.PRODUCTSDIR (+ self.GENERICDIR "products/"))
    (setv self.IGNOREXMLXSL (+ self.GENERICDIR "ignoreXmlView.xsl"))
    (setv self.REVIEWORDERVIEWXSL (+ self.ORDERREVIEWDIR "reviewOrderView.xsl"))
    (setv self.ORDERVIEWXSL self.REVIEWORDERVIEWXSL)
    (setv self.INVENTORYXSL (+ self.INVENTORYDIR "inventory.xsl"))
    (setv self.BASKETXSL (+ self.BASKETDIR "basket.xsl"))
    (setv self.CHECKOUTBASKETXSL (+ self.BASKETDIR "staticBasket.xsl"))
    (setv self.MINIBASKETXSL (+ self.BASKETDIR "miniBasket.xsl"))
    (setv self.BILLINGADDRESSCHANGEFORMXSL (+ self.BILLINGADDRESSDIR "billingAddressChangeForm.xsl"))
    (setv self.BILLINGADDRESSINPUTFORMXSL (+ self.BILLINGADDRESSDIR "billingAddressInputForm.xsl"))
    (setv self.BILLINGADDRESSVIEWXSL (+ self.BILLINGADDRESSDIR "billingAddressView.xsl"))
    (setv self.SHIPPINGADDRESSCHANGEFORMXSL (+ self.SHIPPINGADDRESSDIR "shippingAddressChangeForm.xsl"))
    (setv self.SHIPPINGADDRESSINPUTFORMXSL (+ self.SHIPPINGADDRESSDIR "shippingAddressInputForm.xsl"))
    (setv self.SHIPPINGADDRESSVIEWXSL (+ self.SHIPPINGADDRESSDIR "shippingAddressView.xsl"))
    (setv self.NEWTAXADDRESSXSL (+ self.SHIPPINGADDRESSDIR "newTaxAddressView.xsl"))
    (setv self.EDITTAXADDRESSXSL (+ self.SHIPPINGADDRESSDIR "editTaxAddressView.xsl"))
    (setv self.SHIPPINGMETHODSXSL (+ self.SHIPPINGDIR "shippingMethods.xsl"))
    (setv self.ORDERCUSTOMEREMAILVIEWXSL (+ self.ORDEREMAILDIR "orderCustomerEmailView.xsl"))
    (setv self.ORDERMANAGEREMAILVIEWXSL (+ self.ORDEREMAILDIR "orderManagerEmailView.xsl"))
    (setv self.EDITCUSTOMERXSL (+ self.USERDIR "editCustomerInputForm.xsl"))
    (setv self.ORDERHISTORYXSL (+ self.ORDERHISTORYDIR "orderHistory.xsl"))
    (setv self.PAYMENTVIEWXSL (+ self.PAYMENTDIR "paymentView.xsl"))
    (setv self.SUMMARYXSL (+ self.ITEMDIR "summary/summary.xsl"))
    (setv self.PAYMENTGATEWAYOPTIONSXSL (+ self.PAYMENTDIR "paymentGatewayOptions.xsl"))
    (setv self.MAKEPAYMENTVIEWXSL (+ self.PAYMENTDIR "invoice/" "makePayment.xsl"))
    None)
  (defn [staticmethod] getInstance []
    (return BasicViewData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _BasicViewData_instance []
  (return (BasicViewData)))

(lazy_static BasicViewData "instance" _BasicViewData_instance)

