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
; package org.allbinary.business.context.modules.storefront.statistics.advertisements
(import __future__ [annotations])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass StoreFrontAdvertisementsStatisticsView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "storeFrontAdvertisementsStatisticsInterface" (vars self))
      (setv self.storeFrontAdvertisementsStatisticsInterface None))
    None)
  (defn __init__ [self storeFrontAdvertisementsStatisticsInterface]
    (__class__._init_fields self)
    (setv self.storeFrontAdvertisementsStatisticsInterface storeFrontAdvertisementsStatisticsInterface)
    None)
  (defn toXmlNode [self document]
    (import org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsData [StoreFrontAdvertisementsStatisticsData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hashMap (self.storeFrontAdvertisementsStatisticsInterface.toHashMap))
    (setv node (ModDomHelper.createNameValueNodes document (. (StoreFrontAdvertisementsStatisticsData.getInstance) NAME) hashMap))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

