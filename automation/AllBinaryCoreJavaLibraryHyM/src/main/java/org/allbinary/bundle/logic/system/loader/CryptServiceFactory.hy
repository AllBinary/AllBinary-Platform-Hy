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
; package org.allbinary.bundle.logic.system.loader
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.osgi.framework.ServiceFactory [ServiceFactory])
(defclass CryptServiceFactory [ServiceFactory]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.cryptService (CryptService))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getService [self #^ Bundle bundle #^ ServiceRegistration registration]
    (import org.osgi.framework.Bundle [Bundle])
    (import org.osgi.framework.ServiceRegistration [ServiceRegistration])
    (self.logUtil.putF self.commonStrings.START self "getService")
    (return self.cryptService))
  (defn ungetService [self #^ Bundle bundle #^ ServiceRegistration registration #^ object service]
    (import org.osgi.framework.Bundle [Bundle])
    (import org.osgi.framework.ServiceRegistration [ServiceRegistration])
    None))

; from org.osgi.framework.Bundle import Bundle
; from org.osgi.framework.ServiceRegistration import ServiceRegistration
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.bundle.logic.system.loader.CryptService [CryptService])

