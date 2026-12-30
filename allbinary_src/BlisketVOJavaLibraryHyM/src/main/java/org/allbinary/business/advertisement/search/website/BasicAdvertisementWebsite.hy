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
; package org.allbinary.business.advertisement.search.website
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.advertisement.search.website.AdvertisementWebsiteInterface [AdvertisementWebsiteInterface])
(defclass BasicAdvertisementWebsite [AdvertisementWebsiteInterface]
  (defn _init_fields [self]
    (when (not-in "websiteId" (vars self))
      (setv self.websiteId None))
    None)
  (defn __init__ [self #^ str websiteId]
    (__class__._init_fields self)
    (setv self.websiteId websiteId)
    None)
  (defn toString [self]
    (return self.websiteId))
  (defn __str__ [self]
    (return (self.toString))))


