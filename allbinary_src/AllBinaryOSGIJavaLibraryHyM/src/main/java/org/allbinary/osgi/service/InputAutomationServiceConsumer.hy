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
(defclass InputAutomationServiceConsumer []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.osgiServiceUtil (OSGIServiceUtil.getInstance))
    (when (not-in "registryName" (vars self))
      (setv self.registryName None))
    (when (not-in "bundleContext" (vars self))
      (setv self.bundleContext None))
    (when (not-in "osgiServiceVisitorInterface" (vars self))
      (setv self.osgiServiceVisitorInterface None))
    None)
  (defn __init__ [self registryName bundleContext osgiServiceVisitorInterface]
    (import org.osgi.framework.BundleContext [BundleContext])
    (import org.allbinary.osgi.OSGIServiceVisitorInterface [OSGIServiceVisitorInterface])
    (__class__._init_fields self)
    (self.setRegistryName registryName)
    (self.setBundleContext bundleContext)
    (self.setOsgiServiceVisitorInterface osgiServiceVisitorInterface)
    None)
  (defn process [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.osgi.OSGIServiceInterface [OSGIServiceInterface])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.PROCESS)
    (setv vector (self.osgiServiceUtil.getServicesObjectVector (self.getBundleContext) (self.getServiceReferences)))
    (self.logUtil.putF (+ "Processing " (str (vector.size)) " Services") self self.commonStrings.PROCESS)
    (setv size (vector.size))
    (setv osgiServiceInterface None)
    (for [index (range 0 size)]
      (setv osgiServiceInterface (vector.get index))
      (when (not (. (self.getOsgiServiceVisitorInterface) (visit osgiServiceInterface)))
        (raise (Exception (+ "Unable to process service: " (str osgiServiceInterface))))))
    None)
  (defn getServiceReferences [self]
    (import org.osgi.framework.ServiceReference [ServiceReference])
    (return (. (self.getBundleContext) (getServiceReferences (self.getRegistryName) None))))
  (defn getBundleContext [self]
    (import org.osgi.framework.BundleContext [BundleContext])
    (return self.bundleContext))
  (defn setBundleContext [self aBundleContext]
    (import org.osgi.framework.BundleContext [BundleContext])
    (setv self.bundleContext aBundleContext)
    None)
  (defn getRegistryName [self]
    (return self.registryName))
  (defn setRegistryName [self registryName]
    (setv self.registryName registryName)
    None)
  (defn getOsgiServiceVisitorInterface [self]
    (import org.allbinary.osgi.OSGIServiceVisitorInterface [OSGIServiceVisitorInterface])
    (return self.osgiServiceVisitorInterface))
  (defn setOsgiServiceVisitorInterface [self osgiServiceVisitorInterface]
    (import org.allbinary.osgi.OSGIServiceVisitorInterface [OSGIServiceVisitorInterface])
    (setv self.osgiServiceVisitorInterface osgiServiceVisitorInterface)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.osgi.framework.BundleContext import BundleContext
; from org.osgi.framework.ServiceReference import ServiceReference
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.osgi.OSGIServiceInterface import OSGIServiceInterface
; from org.allbinary.osgi.OSGIServiceVisitorInterface import OSGIServiceVisitorInterface
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.osgi.service.OSGIServiceUtil [OSGIServiceUtil])

