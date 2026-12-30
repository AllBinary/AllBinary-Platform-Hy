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
; package org.allbinary.business.advertisement.area
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.advertisement.area.AdvertisementAreaInterface [AdvertisementAreaInterface])
(defclass AdvertisementArea [AdvertisementAreaInterface]
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    (when (not-in "description" (vars self))
      (setv self.description None))
    (when (not-in "advertisementAreaConstraintsInterface" (vars self))
      (setv self.advertisementAreaConstraintsInterface None))
    (when (not-in "campaign" (vars self))
      (setv self.campaign None))
    None)
  (defn __init__ [self #^ HashMap hashMap]
    (import org.allbinary.business.advertisement.area.AdvertisementAreaData [AdvertisementAreaData])
    (import org.allbinary.business.advertisement.area.AdvertisementAreaData [AdvertisementAreaData])
    (import org.allbinary.business.advertisement.area.AdvertisementAreaData [AdvertisementAreaData])
    (import org.allbinary.business.advertisement.area.AdvertisementAreaConstraints [AdvertisementAreaConstraints])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData [AdvertisementCampaignData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (__class__._init_fields self)
    (setv self.name (hashMap.get (. (AdvertisementAreaData.getInstance) NAME)))
    (setv self.storeName (hashMap.get (. (StoreFrontData.getInstance) NAME)))
    (setv self.description (hashMap.get (. (AdvertisementAreaData.getInstance) DESCRIPTION)))
    (setv constraintsDomString (hashMap.get (. (AdvertisementAreaData.getInstance) CONSTRAINTS)))
    (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) constraintsDomString))
    (setv self.advertisementAreaConstraintsInterface (AdvertisementAreaConstraints document))
    (setv self.campaign (hashMap.get (. (AdvertisementCampaignData.getInstance) NAME)))
    None)
  (defn getName [self]
    (return self.name))
  (defn getStoreName [self]
    (return self.storeName))
  (defn getDescription [self]
    (return self.description))
  (defn getConstraints [self]
    (return self.advertisementAreaConstraintsInterface))
  (defn getCampaign [self]
    (return self.campaign))
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn setStoreName [self #^ str storeName]
    (setv self.storeName storeName)
    None)
  (defn setDescription [self #^ str description]
    (setv self.description description)
    None)
  (defn setConstraints [self #^ AdvertisementAreaConstraintsInterface advertisementConstraintsInterface]
    (setv self.advertisementAreaConstraintsInterface self.advertisementAreaConstraintsInterface)
    None)
  (defn setCampaign [self #^ str campaign]
    (setv self.campaign campaign)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.business.advertisement.campaign.AdvertisementCampaignData import AdvertisementCampaignData
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.w3c.dom.Document import Document

