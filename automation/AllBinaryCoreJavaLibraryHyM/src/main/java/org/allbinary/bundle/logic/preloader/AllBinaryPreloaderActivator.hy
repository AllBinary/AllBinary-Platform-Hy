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
; package org.allbinary.bundle.logic.preloader
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.osgi.framework.BundleActivator [BundleActivator])
(defclass AllBinaryPreloaderActivator [BundleActivator]
  (setv #^ BundleContext context None)
  (setv #^ str CRYPT_REGISTRY_NAME "bundle.abcs.logic.system.loader.CryptService")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getBundleContext []
    (import org.osgi.framework.BundleContext [BundleContext])
    (return AllBinaryPreloaderActivator.context))
  (defn start [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (try
      (self.logUtil.putF self.commonStrings.START self "start")
      (setv AllBinaryPreloaderActivator.context context)
      (self.registerAsService)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "start" e)
        (raise e)))
    None)
  (defn registerAsService [self]
    (import org.osgi.framework.ServiceReference [ServiceReference])
    (import org.osgi.framework.ServiceRegistration [ServiceRegistration])
    (import org.allbinary.bundle.logic.system.loader.CryptServiceFactory [CryptServiceFactory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv properties (. (StdUtil.getInstance) (createHashtable)))
    (setv serviceRegistration (AllBinaryPreloaderActivator.context.registerService AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME (CryptServiceFactory) properties))
    (setv serviceReference (serviceRegistration.getReference))
    (setv serviceReference (AllBinaryPreloaderActivator.context.getServiceReference AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME))
    (when (is serviceReference None)
      (raise (Exception "No Such Service Reference")))
    None)
  (defn stop [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (self.logUtil.putF self.commonStrings.START self "stop")
    None))

; from org.osgi.framework.BundleContext import BundleContext
; from org.osgi.framework.ServiceReference import ServiceReference
; from org.osgi.framework.ServiceRegistration import ServiceRegistration
; from org.allbinary.bundle.logic.system.loader.CryptServiceFactory import CryptServiceFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable

