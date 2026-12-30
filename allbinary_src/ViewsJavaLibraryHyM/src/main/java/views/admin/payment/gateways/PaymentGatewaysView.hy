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
; package views.admin.payment.gateways
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] PaymentGatewaysView [#* (java_bases HttpStoreComponentView DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "paymentGatewayVector" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "paymentGatewayVector" (vars self))
      (setv self.paymentGatewayVector None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface #^ BasicArrayList gatewayVector]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.paymentGatewayVector gatewayVector)
    None)
  (defn toXmlNode [self #^ Document document]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewaysData [PaymentGatewaysData])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType [BasicPaymentType])
    (import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil [PaymentTypeUtil])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv storeName (. (self.getTransformInfoInterface) (getStoreName)))
      (setv paymentGatewaysNode (document.createElement PaymentGatewaysData.NAME))
      (setv size (self.paymentGatewayVector.size))
      (for [index (range 0 size)]
        (setv paymentType (self.paymentGatewayVector.get index))
        (setv hashMap (paymentType.toHashMap))
        (hashMap.put (. (EntryData.getInstance) DEFAULT) (. (PaymentTypeUtil.getInstance) (getDefault storeName) (getBasicPaymentType) (getName)))
        (setv paymentGatewayNode ((getattr ModDomHelper "createNodeWithValueNodes_j3_1" ModDomHelper.createNodeWithValueNodes) document (str PaymentGatewayData.NAME) hashMap))
        (paymentGatewaysNode.appendChild paymentGatewayNode))
      (return paymentGatewaysNode)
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
        (setv error "Failed to view payment gateways")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData import PaymentGatewayData
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewaysData import PaymentGatewaysData
; from org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType import BasicPaymentType
; from org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil import PaymentTypeUtil
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

