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
; package views.admin.orderhistory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] UserNameOrderHistoryView [#* (java_bases HttpStoreComponentView ValidationComponentInterface DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "userName" None))
    (. (vars self) (setdefault "shipped" None))
    (. (vars self) (setdefault "partiallyShipped" None))
    (. (vars self) (setdefault "processing" None))
    (. (vars self) (setdefault "preprocessing" None))
    (. (vars self) (setdefault "cancelled" None))
    (. (vars self) (setdefault "ON" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    (when (not-in "shipped" (vars self))
      (setv self.shipped None))
    (when (not-in "partiallyShipped" (vars self))
      (setv self.partiallyShipped None))
    (when (not-in "processing" (vars self))
      (setv self.processing None))
    (when (not-in "preprocessing" (vars self))
      (setv self.preprocessing None))
    (when (not-in "cancelled" (vars self))
      (setv self.cancelled None))
    (setv self.ON "on")
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.request (. (self.getPageContext) (getRequest)))
    (setv self.userName (self.request.getParameter UserData.USERNAME))
    (setv self.preprocessing (self.request.getParameter OrderHistoryData.PREPROCESSINGNAME))
    (setv self.shipped (self.request.getParameter OrderHistoryData.SHIPPEDNAME))
    (setv self.partiallyShipped (self.request.getParameter OrderHistoryData.PARTIALLYSHIPPEDNAME))
    (setv self.processing (self.request.getParameter OrderHistoryData.PROCESSINGNAME))
    (setv self.cancelled (self.request.getParameter OrderHistoryData.CANCELLEDNAME))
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
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity [OrderHistoryEntity])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv node (document.createElement OrderData.ORDERS))
      (setv orderHistoryEntity (OrderHistoryEntity))
      (setv orderReviewVector (orderHistoryEntity.getOrders self.userName))
      (setv size (orderReviewVector.size))
      (for [index (range 0 size)]
        (setv orderHistory (orderReviewVector.get index))
        (setv orderHistoryNode (orderHistory.toXmlNode document))
        (setv orderNode (document.createElement (orderHistory.getPaymentMethod)))
        (node.appendChild (orderHistory.toXmlNode document)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF "Attempt to View a users order history" self "view"))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document OrderHistoryData.PREPROCESSINGNAME OrderHistoryData.PREPROCESSING))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document OrderHistoryData.PROCESSINGNAME OrderHistoryData.PROCESSING))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document OrderHistoryData.CANCELLEDNAME OrderHistoryData.CANCELLED))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document OrderHistoryData.PARTIALLYSHIPPEDNAME OrderHistoryData.PARTIALLYSHIPPED))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document OrderHistoryData.SHIPPEDNAME OrderHistoryData.SHIPPED))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document GLOBALS2.VIEWNAME GLOBALS2.VIEW))
      (return node)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) XSLLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "toXmlNode" e))
        (return None)))
    None)
  (defn isValid [self]
    (import org.allbinary.business.user.username.UserName [UserName])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF "Started" self self.commonStrings.IS_VALID))
    (when (= (. (UserName.getInstance) (isValid self.userName)) True)
      (return True))
    (return False))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo [self]
    (import org.allbinary.business.user.username.UserName [UserName])
    (when (is self.userName None)
      (return "No User Name Specified<br />"))
    (when (= (. (UserName.getInstance) (isValid self.userName)) False)
      (return "Invalid User Name<br />"))
    (return "Unknown Error<br />"))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.commerce.inventory.order.OrderData import OrderData
; from org.allbinary.business.user.commerce.inventory.order.OrderHistory import OrderHistory
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryData import OrderHistoryData
; from org.allbinary.business.user.username.UserName import UserName
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity import OrderHistoryEntity
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

