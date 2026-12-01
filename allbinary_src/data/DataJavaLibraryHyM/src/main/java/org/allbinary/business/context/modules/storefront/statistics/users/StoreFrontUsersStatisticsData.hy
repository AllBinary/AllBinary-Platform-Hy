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
; package org.allbinary.business.context.modules.storefront.statistics.users
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StoreFrontUsersStatisticsData []
  (setv #^ StoreFrontUsersStatisticsData instance None)
  (defn _init_fields [self]
    (setv self.NAME "STOREFRONT_USERS_STATISTICS_NAME")
    (setv self.NUMBEROFUSERS "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return StoreFrontUsersStatisticsData.instance)))

(defn _StoreFrontUsersStatisticsData_instance []
  (return (StoreFrontUsersStatisticsData)))

(lazy_static StoreFrontUsersStatisticsData "instance" _StoreFrontUsersStatisticsData_instance)

