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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ServiceClientInformationInterfaceFactory []
  (setv #^ TestClientInformation instance None)
  (defn [staticmethod] getInstance []
    (return ServiceClientInformationInterfaceFactory.instance)))

(defn _ServiceClientInformationInterfaceFactory_instance []
  (import org.allbinary.logic.system.security.licensing.TestClientInformation [TestClientInformation])
  (return (TestClientInformation)))

(lazy_static ServiceClientInformationInterfaceFactory "instance" _ServiceClientInformationInterfaceFactory_instance)

