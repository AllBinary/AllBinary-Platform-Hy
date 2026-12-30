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
; package org.allbinary.osgi.service
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OSGIServiceUtil []
  (setv #^ OSGIServiceUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return OSGIServiceUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getServicesObjectVector [self #^ BundleContext bundleContext #^ (get list ServiceReference) serviceReferences]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.osgi.framework.BundleContext [BundleContext])
    (import org.osgi.framework.ServiceReference [ServiceReference])
    (import org.allbinary.osgi.OSGIServiceInterface [OSGIServiceInterface])
    (setv vector (BasicArrayListD))
    (when (is-not serviceReferences None)
      (setv size (len serviceReferences))
      (self.logUtil.putF (+ "Service References: " (str size)) self "getServicesObjectVector")
      (for [index (range 0 size)]
        (setv serviceReference (get serviceReferences index))
        (when (is-not serviceReference None)
          (setv osgiServiceInterface (bundleContext.getService serviceReference))
          (when (is osgiServiceInterface None)
            (raise (Exception "No Service For Reference")))
          (vector.add osgiServiceInterface))))
    (return vector)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.osgi.framework.BundleContext import BundleContext
; from org.osgi.framework.ServiceReference import ServiceReference
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.osgi.OSGIServiceInterface import OSGIServiceInterface
(defn _OSGIServiceUtil_instance []
  (return (OSGIServiceUtil)))

(lazy_static OSGIServiceUtil "instance" _OSGIServiceUtil_instance)

