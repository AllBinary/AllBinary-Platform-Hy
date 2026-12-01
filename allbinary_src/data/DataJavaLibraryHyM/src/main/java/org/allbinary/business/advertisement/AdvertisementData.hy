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
; package org.allbinary.business.advertisement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AdvertisementData []
  (setv #^ AdvertisementData instance None)
  (defn _init_fields [self]
    (setv self.NAME "ADVERTISEMENT_NAME")
    (setv self.DESCRIPTION "ADVERTISEMENT_DESCRIPTION")
    None)
  (defn [staticmethod] getInstance []
    (return AdvertisementData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _AdvertisementData_instance []
  (return (AdvertisementData)))

(lazy_static AdvertisementData "instance" _AdvertisementData_instance)

