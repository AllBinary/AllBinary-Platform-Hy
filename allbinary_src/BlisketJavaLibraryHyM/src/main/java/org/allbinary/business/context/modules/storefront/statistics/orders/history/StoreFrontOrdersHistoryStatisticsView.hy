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
; package org.allbinary.business.context.modules.storefront.statistics.orders.history
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass StoreFrontOrdersHistoryStatisticsView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "storeFrontOrdersHistoryStatisticsInterface" (vars self))
      (setv self.storeFrontOrdersHistoryStatisticsInterface None))
    None)
  (defn __init__ [self #^ StoreFrontOrdersHistoryStatisticsInterface storeFrontOrdersHistoryStatisticsInterface]
    (__class__._init_fields self)
    (setv self.storeFrontOrdersHistoryStatisticsInterface storeFrontOrdersHistoryStatisticsInterface)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData [StoreFrontOrdersHistoryStatisticsData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hashMap (self.storeFrontOrdersHistoryStatisticsInterface.toHashMap))
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document (. (StoreFrontOrdersHistoryStatisticsData.getInstance) NAME) hashMap))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

