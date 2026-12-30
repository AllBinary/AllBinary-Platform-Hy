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
; package views.generic.order
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.generic.order.OrderView [OrderView])
(defclass [java_inherited_overloads] ValidationView [#* (java_bases OrderView ValidationComponentInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    None)
  (defn isValid [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory [OrderHistoryFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity [OrderItemsEntity])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv valid True)
      (if (= (java_predicate self.order "isIdValid") False)
        (return False)
        (do
          (setv self.orderHistory (OrderHistoryFactory.getInstance (self.order.getId)))
          (when (or (is self.orderHistory None) (= (java_predicate self.orderHistory "isValid") False))
            (return False))
          (setv orderItems (OrderItemsEntity))
          (setv self.basketReview (orderItems.getBasketReview (self.order.getId)))
          (when (or (is self.basketReview None) (= (java_predicate self.basketReview "isValid") False))
            (return False))))
      (return valid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to validate form" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory [OrderHistoryFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity [OrderItemsEntity])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (if (= (java_predicate self.order "isIdValid") False)
        (stringBuffer.append (self.order.getIdValidationInfo))
        (do
          (setv self.orderHistory (OrderHistoryFactory.getInstance (self.order.getId)))
          (when (or (is self.orderHistory None) (= (java_predicate self.orderHistory "isValid") False))
            (stringBuffer.append "Order History data error for: ")
            (stringBuffer.append (self.order.getId))
            (stringBuffer.append "<br />"))
          (setv orderItems (OrderItemsEntity))
          (setv self.basketReview (orderItems.getBasketReview (self.order.getId)))
          (cond
            (is self.basketReview None)
              (do
                (stringBuffer.append "Order Items data error - does not exist for: ")
                (stringBuffer.append (self.order.getId))
                (stringBuffer.append "<br />"))
            (= (java_predicate self.basketReview "isValid") False)
              (do
                (stringBuffer.append "Order Items data error - not valid for: ")
                (stringBuffer.append (self.order.getId))
                (stringBuffer.append "<br />")))))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Validating Form")))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory import OrderHistoryFactory
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity import OrderItemsEntity
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

