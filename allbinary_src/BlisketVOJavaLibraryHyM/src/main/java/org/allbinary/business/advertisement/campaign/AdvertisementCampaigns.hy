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
(import org.allbinary.business.advertisement.campaign.AdvertisementCampaignsInterface [AdvertisementCampaignsInterface])
(defclass AdvertisementCampaigns [AdvertisementCampaignsInterface]
  (defn _init_fields [self]
    (when (not-in "advertisementsVector" (vars self))
      (setv self.advertisementsVector None))
    None)
  (defn __init__ [self #^ BasicArrayList vector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.advertisementsVector self.advertisementsVector)
    None)
  (defn add [self #^ AdvertisementInterface advertisementInterface]
    (import org.allbinary.business.advertisement.AdvertisementInterface [AdvertisementInterface])
    (self.advertisementsVector.add advertisementInterface)
    None)
  (defn get [self #^ int index]
    (import org.allbinary.business.advertisement.AdvertisementInterface [AdvertisementInterface])
    (return (self.advertisementsVector.get index)))
  (defn size [self]
    (return (self.advertisementsVector.size)))
  (defn isEnabled [self]
    (return True))
  (defn search [self #^ AdvertisementSearchInterface advertisementSearchInterface]
    (import org.allbinary.business.advertisement.AdvertisementsInterface [AdvertisementsInterface])
    (import org.allbinary.business.advertisement.search.AdvertisementSearchInterface [AdvertisementSearchInterface])
    (return None)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.advertisement.AdvertisementInterface import AdvertisementInterface
; from org.allbinary.business.advertisement.AdvertisementsInterface import AdvertisementsInterface
; from org.allbinary.business.advertisement.search.AdvertisementSearchInterface import AdvertisementSearchInterface

