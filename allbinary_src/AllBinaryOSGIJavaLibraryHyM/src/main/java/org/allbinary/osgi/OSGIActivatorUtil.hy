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
; package org.allbinary.osgi
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass OSGIActivatorUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] registerAsService_j3 [#^ BundleContext bundleContext #^ object anyType #^ str serviceName]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.osgi.framework.BundleContext [BundleContext])
    (OSGIActivatorUtil.registerAsService bundleContext anyType serviceName (. (StdUtil.getInstance) (createHashtable)))
    None)
  (defn [staticmethod] registerAsService_j4 [#^ BundleContext bundleContext #^ object anyType #^ str serviceName #^ (get ABHashtable #(object object)) properties]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.osgi.framework.BundleContext [BundleContext])
    (import org.osgi.framework.NullServiceReferenceFactory [NullServiceReferenceFactory])
    (import org.osgi.framework.ServiceReference [ServiceReference])
    (import org.osgi.framework.ServiceRegistration [ServiceRegistration])
    (setv serviceRegistration (bundleContext.registerService serviceName anyType properties))
    (setv serviceReference (serviceRegistration.getReference))
    (setv serviceReference (bundleContext.getServiceReference serviceName))
    (when (is serviceReference (. (NullServiceReferenceFactory.getInstance) NULL_SERVICE_REFERENCE))
      (raise (Exception "No Such Service Reference")))
    None)
  (defn [staticmethod] registerAsService [#* args]
    (return ((getattr OSGIActivatorUtil (+ "registerAsService_j" (str (len args)))) #* args))))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.osgi.framework.BundleContext import BundleContext
; from org.osgi.framework.NullServiceReferenceFactory import NullServiceReferenceFactory
; from org.osgi.framework.ServiceReference import ServiceReference
; from org.osgi.framework.ServiceRegistration import ServiceRegistration

