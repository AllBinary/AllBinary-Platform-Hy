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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StoreFrontAdvertisementsStatisticsData []
  (setv #^ StoreFrontAdvertisementsStatisticsData instance None)
  (defn _init_fields [self]
    (setv self.NAME "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME")
    None)
  (defn [staticmethod] getInstance []
    (return StoreFrontAdvertisementsStatisticsData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _StoreFrontAdvertisementsStatisticsData_instance []
  (return (StoreFrontAdvertisementsStatisticsData)))

(lazy_static StoreFrontAdvertisementsStatisticsData "instance" _StoreFrontAdvertisementsStatisticsData_instance)

