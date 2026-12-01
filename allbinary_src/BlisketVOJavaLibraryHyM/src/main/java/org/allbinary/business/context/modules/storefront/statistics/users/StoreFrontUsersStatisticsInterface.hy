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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
;import org.allbinary.business.user.commerce.money.Money;
; Java interface
(defclass [java_inherited_overloads] StoreFrontUsersStatisticsInterface [TableMappingInterface]
  (defn getNumberOfUsers [self]
    (raise (NotImplementedError)))
  (defn getNumberOfUsersByRole [self role]
    (raise (NotImplementedError))))


