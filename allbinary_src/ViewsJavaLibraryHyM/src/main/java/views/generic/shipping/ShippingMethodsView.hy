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
; package views.generic.shipping
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] ShippingMethodsView [#* (java_bases HttpStoreComponentView DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "shippingMethods" None))
    (. (vars self) (setdefault "storeFrontInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "shippingMethods" (vars self))
      (setv self.shippingMethods None))
    (when (not-in "storeFrontInterface" (vars self))
      (setv self.storeFrontInterface None))
    None)
  (defn __init__ [self transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethods [ShippingMethods])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.storeFrontInterface (StoreFrontFactory.getInstance (. (self.getTransformInfoInterface) (getStoreName))))
    (setv self.shippingMethods (ShippingMethods self.abeClientInformation self.storeFrontInterface))
    None)
  (defn toXmlNode [self document]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.business.user.commerce.money.tax.TaxFactory [TaxFactory])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodsData [ShippingMethodsData])
    (import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface [ShippingInterface])
    (import org.allbinary.data.tables.user.address.StreetAddressesEntityInterface [StreetAddressesEntityInterface])
    (import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory [ShippingAddressesEntityFactory])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv shippingMethodsNode (document.createElement ShippingMethodsData.SHIPPINGMETHODSORDERSUMMARIES))
      (setv order (. (self.getWeblisketSession) (getOrder)))
      (setv basket (. (self.getWeblisketSession) (getOrder) (getBasket)))
      (setv shippingAddressesEntityInterface (. (ShippingAddressesEntityFactory.getInstance) (getInstance (. (self.getWeblisketSession) (getUserName)))))
      (setv streetAddress (shippingAddressesEntityInterface.getDefault))
      (setv shippingVector (self.shippingMethods.get))
      (setv size (shippingVector.size))
      (for [index (range 0 size)]
        (setv shippingMethodNode (document.createElement ShippingMethodsData.SHIPPINGMETHODORDERSUMMARY))
        (setv shipping (shippingVector.get index))
        (setv shippingView shipping)
        (shippingMethodNode.appendChild (shippingView.toXmlNode document))
        (setv shippingCost (shipping.getCost order))
        (setv subTotal (basket.getSubTotal))
        (setv taxRate (. (TaxFactory.getInstance) (getInstance self.abeClientInformation self.storeFrontInterface) (getTaxRate streetAddress self.storeFrontInterface)))
        (setv tax (Money))
        (setv total (Money))
        (total.add (str shippingCost))
        (total.add (str subTotal))
        (tax.add (str total))
        (tax.multiply taxRate)
        (total.add (str tax))
        (shippingMethodNode.appendChild (ModDomHelper.createNameValueNodes document ShippingMethodsData.SHIPPINGCOST (str shippingCost)))
        (shippingMethodNode.appendChild (ModDomHelper.createNameValueNodes document ShippingMethodsData.TAXRATE (str taxRate)))
        (shippingMethodNode.appendChild (ModDomHelper.createNameValueNodes document ShippingMethodsData.SUBTOTAL (str subTotal)))
        (shippingMethodNode.appendChild (ModDomHelper.createNameValueNodes document ShippingMethodsData.TAX (str tax)))
        (shippingMethodNode.appendChild (ModDomHelper.createNameValueNodes document ShippingMethodsData.TOTAL (str total)))
        (shippingMethodNode.appendChild (ModDomHelper.createNameValueNodes document (. (EntryData.getInstance) DEFAULT) (. (self.shippingMethods.getDefault) (getName))))
        (shippingMethodsNode.appendChild shippingMethodNode))
      (return shippingMethodsNode)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) XSLLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "toXmlNode" e))
        (raise e)))
    None)
  (defn addDomNodeInterfaces [self]
    (self.addDomNodeInterface self)
    None)
  (defn view [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.addDomNodeInterfaces)
      (return (java_super_call (super) "view"))
      (except [e Exception]
        (setv error "Failed to view ShippingMethods")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (return error)))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.commerce.inventory.basket.BasketInterface import BasketInterface
; from org.allbinary.business.user.commerce.inventory.order.OrderInterface import OrderInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.business.user.commerce.money.tax.TaxFactory import TaxFactory
; from org.allbinary.business.user.commerce.shipping.ShippingMethods import ShippingMethods
; from org.allbinary.business.user.commerce.shipping.ShippingMethodsData import ShippingMethodsData
; from org.allbinary.business.user.commerce.shipping.modules.ShippingInterface import ShippingInterface
; from org.allbinary.data.tables.user.address.StreetAddressesEntityInterface import StreetAddressesEntityInterface
; from org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory import ShippingAddressesEntityFactory
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

