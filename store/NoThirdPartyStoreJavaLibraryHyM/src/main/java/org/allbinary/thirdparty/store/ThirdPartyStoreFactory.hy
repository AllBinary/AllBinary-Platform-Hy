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
; package org.allbinary.thirdparty.store
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ThirdPartyStoreFactory []
  (setv #^ NoThirdPartyStore instance None)
  (defn [staticmethod] getInstance []
    (return ThirdPartyStoreFactory.instance))
  (defn __init__ [self]
    None))

(defn _ThirdPartyStoreFactory_instance []
  (import org.allbinary.thirdparty.store.NoThirdPartyStore [NoThirdPartyStore])
  (return (NoThirdPartyStore)))

(lazy_static ThirdPartyStoreFactory "instance" _ThirdPartyStoreFactory_instance)

