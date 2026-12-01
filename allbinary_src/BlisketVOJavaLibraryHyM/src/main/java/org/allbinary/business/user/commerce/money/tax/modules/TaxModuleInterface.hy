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
; package org.allbinary.business.user.commerce.money.tax.modules
; Java interface
(import __future__ [annotations])
(defclass TaxModuleInterface []
  (defn getTaxRate [self streetAddress storeFrontInterface]
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (raise (NotImplementedError)))
  (defn isValid [self streetAddress storeFrontInterface]
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (raise (NotImplementedError))))

; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.address.StreetAddress import StreetAddress

