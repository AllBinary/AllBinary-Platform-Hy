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
; package org.allbinary.business.context.modules.storefront
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass StoreFrontView [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "storeFrontInterface" (vars self))
      (setv self.storeFrontInterface None))
    None)
  (defn __init__ [self #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF (+ "Constructing: StoreFrontView for: " (if (is-not (setx _js (storeFrontInterface.getName)) None) _js "null")) self commonStrings.GET_INSTANCE))
    (setv self.storeFrontInterface storeFrontInterface)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.inventory.basket.BasketData [BasketData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hashMap (self.storeFrontInterface.toHashMap))
    (setv storeFrontData (StoreFrontData.getInstance))
    (hashMap.put storeFrontData.CURRENTHOMEHOSTNAME (self.storeFrontInterface.getCurrentHomeHostName))
    (hashMap.put storeFrontData.CURRENTHOMEHOSTNAMEPATH (self.storeFrontInterface.getCurrentHomeHostNamePath))
    (hashMap.put storeFrontData.CURRENTHOSTNAME (self.storeFrontInterface.getCurrentHostName))
    (hashMap.put storeFrontData.CURRENTHOSTNAMEPATH (self.storeFrontInterface.getCurrentHostNamePath))
    (hashMap.put BasketData.NAME (self.storeFrontInterface.getBasketName))
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document storeFrontData.NAME hashMap))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.business.user.commerce.inventory.basket.BasketData import BasketData
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

