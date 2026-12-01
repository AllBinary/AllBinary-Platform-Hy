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
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass PaymentGatewayView [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "paymentGatewayInterface" (vars self))
      (setv self.paymentGatewayInterface None))
    None)
  (defn __init__ [self paymentGatewayInterface]
    (__class__._init_fields self)
    (setv self.paymentGatewayInterface paymentGatewayInterface)
    None)
  (defn getPaymentGatewayInterface [self]
    (return self.paymentGatewayInterface))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (return hashMap))
  (defn toXmlNode [self document]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayMapping [PaymentGatewayMapping])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF self.commonStrings.START self "toXmlNode"))
      (setv hashMap (. (PaymentGatewayMapping self.paymentGatewayInterface) (toHashMap)))
      (hashMap.putAll (self.toHashMap))
      (setv paymentGatewayNode (ModDomHelper.createNodeWithValueNodes document (str PaymentGatewayData.NAME) hashMap))
      (return paymentGatewayNode)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) XSLLOGGINGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "toXmlNode" e))
        (raise e)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

