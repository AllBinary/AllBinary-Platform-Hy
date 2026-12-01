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
; package org.allbinary.business.advertisement.search
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AdvertisementSearchData []
  (setv #^ AdvertisementSearchData instance None)
  (defn _init_fields [self]
    (setv self.TITLE "AFFILIATE_TITLE")
    (setv self.PRICE "AFFILIATE_PRICE")
    (setv self.RELEVANCY "AFFILIATE_RELEVANCY")
    (setv self.POPULARITY "AFFILIATE_POPULARITY")
    None)
  (defn [staticmethod] getInstance []
    (return AdvertisementSearchData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _AdvertisementSearchData_instance []
  (return (AdvertisementSearchData)))

(lazy_static AdvertisementSearchData "instance" _AdvertisementSearchData_instance)

