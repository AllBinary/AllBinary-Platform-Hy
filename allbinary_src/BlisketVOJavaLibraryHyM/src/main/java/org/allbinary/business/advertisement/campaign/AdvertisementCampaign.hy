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
; package org.allbinary.business.advertisement.campaign
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface [AdvertisementCampaignInterface])
(defclass AdvertisementCampaign [AdvertisementCampaignInterface]
  (defn _init_fields [self]
    (when (not-in "hashMap" (vars self))
      (setv self.hashMap None))
    None)
  (defn __init__ [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (setv self.hashMap hashMap)
    None)
  (defn getComponent [self]
    (return None))
  (defn getName [self]
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData [AdvertisementCampaignData])
    (return (self.hashMap.get (. (AdvertisementCampaignData.getInstance) NAME))))
  (defn setComponentName [self #^ str name]
    (import org.allbinary.business.DynamicObjectData [DynamicObjectData])
    (self.hashMap.put DynamicObjectData.NAME name)
    None)
  (defn setName [self #^ str name]
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData [AdvertisementCampaignData])
    (self.hashMap.put (. (AdvertisementCampaignData.getInstance) NAME) name)
    None)
  (defn search [self #^ AdvertisementSearchInterface advertisementSearchInterface]
    (import org.allbinary.business.advertisement.AdvertisementsInterface [AdvertisementsInterface])
    (import org.allbinary.business.advertisement.search.AdvertisementSearchInterface [AdvertisementSearchInterface])
    (return None)))

; from java.util.HashMap import HashMap
; from org.allbinary.business.DynamicObjectData import DynamicObjectData
; from org.allbinary.business.advertisement.AdvertisementsInterface import AdvertisementsInterface
; from org.allbinary.business.advertisement.search.AdvertisementSearchInterface import AdvertisementSearchInterface

