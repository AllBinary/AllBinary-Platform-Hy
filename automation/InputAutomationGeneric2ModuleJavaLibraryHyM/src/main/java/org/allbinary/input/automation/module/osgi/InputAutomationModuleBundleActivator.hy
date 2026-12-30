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
; package org.allbinary.input.automation.module.osgi
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.osgi.framework.BundleActivator [BundleActivator])
(defclass InputAutomationModuleBundleActivator [BundleActivator]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "inputAutomationModuleInterface" (vars self))
      (setv self.inputAutomationModuleInterface None))
    (when (not-in "serviceFactory" (vars self))
      (setv self.serviceFactory None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (self.init)
    None)
  (defn init [self]
    (raise (RuntimeError)))
  (defn getInputAutomationConfigurationModuleChangeListener [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (import org.osgi.framework.ServiceReference [ServiceReference])
    (import bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener [InputAutomationConfigurationModuleChangeListener])
    (setv serviceReference (context.getServiceReference (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name InputAutomationConfigurationModuleChangeListener))))
    (if (is-not serviceReference None)
      (do
        (setv inputAutomationConfigurationModuleChangeListener (context.getService serviceReference))
        (when (is inputAutomationConfigurationModuleChangeListener None)
          (raise (Exception "No Service For ServiceReference")))
        (return inputAutomationConfigurationModuleChangeListener))
      (do
        (self.logUtil.putF (+ "No ServiceReference: " (if (is-not (setx _js (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name InputAutomationConfigurationModuleChangeListener))) None) _js "null")) self "addModules")
        (return None)))
    None)
  (defn addModules [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (import bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener [InputAutomationConfigurationModuleChangeListener])
    (import org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent [InputAutomationConfigurationModuleChangeEvent])
    (import org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil [InputAutomationConfigurationUtil])
    (try
      (self.logUtil.putF self.commonStrings.START self "addModules")
      (setv inputAutomationConfigurationModuleChangeListener (self.getInputAutomationConfigurationModuleChangeListener context))
      (when (is-not inputAutomationConfigurationModuleChangeListener None)
        (for [index (range 0 (len (self.getInputAutomationModuleInterface)))]
          (setv inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationUtil.getChangeEvent (get (self.getInputAutomationModuleInterface) index)))
          (inputAutomationConfigurationModuleChangeListener.onAdd inputAutomationConfigurationModuleChangeEvent)))
      (except [e Exception]
        (self.logUtil.putF self.commonStrings.EXCEPTION self "addModules")))
    None)
  (defn registerAsService [self #^ BundleContext bundleContext]
    (import org.osgi.framework.BundleContext [BundleContext])
    (import bundle.input.automation.module.InputAutomationModuleServiceInterface [InputAutomationModuleServiceInterface])
    (import org.allbinary.osgi.OSGIActivatorUtil [OSGIActivatorUtil])
    (OSGIActivatorUtil.registerAsService bundleContext (self.getServiceFactory) (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name InputAutomationModuleServiceInterface)))
    None)
  (defn removeModules [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (import bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener [InputAutomationConfigurationModuleChangeListener])
    (import org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent [InputAutomationConfigurationModuleChangeEvent])
    (import org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil [InputAutomationConfigurationUtil])
    (try
      (self.logUtil.putF self.commonStrings.START self "removeModules")
      (setv inputAutomationConfigurationModuleChangeListener (self.getInputAutomationConfigurationModuleChangeListener context))
      (when (is-not inputAutomationConfigurationModuleChangeListener None)
        (for [index (range 0 (len (self.getInputAutomationModuleInterface)))]
          (setv inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationUtil.getChangeEvent (get (self.getInputAutomationModuleInterface) index)))
          (inputAutomationConfigurationModuleChangeListener.onRemove inputAutomationConfigurationModuleChangeEvent)))
      (except [e Exception]
        (self.logUtil.putF self.commonStrings.EXCEPTION self "removeModules")))
    None)
  (defn start [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.START)
    (self.addModules context)
    (self.registerAsService context)
    None)
  (defn stop [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (self.logUtil.putF self.commonStrings.START self "stop")
    (self.removeModules context)
    None)
  (defn getInputAutomationModuleInterface [self]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (return self.inputAutomationModuleInterface))
  (defn setInputAutomationModuleInterface [self #^ (get list InputAutomationModuleFactoryInterface) inputAutomationModuleInterface]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (setv self.inputAutomationModuleInterface inputAutomationModuleInterface)
    None)
  (defn getServiceFactory [self]
    (return self.serviceFactory))
  (defn setServiceFactory [self #^ ServiceFactory serviceObject]
    (import org.osgi.framework.ServiceFactory [ServiceFactory])
    (setv self.serviceFactory serviceObject)
    None))

; from org.osgi.framework.BundleContext import BundleContext
; from org.osgi.framework.ServiceFactory import ServiceFactory
; from org.osgi.framework.ServiceReference import ServiceReference
; from bundle.input.automation.module.InputAutomationModuleServiceInterface import InputAutomationModuleServiceInterface
; from bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener import InputAutomationConfigurationModuleChangeListener
; from org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent import InputAutomationConfigurationModuleChangeEvent
; from org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil import InputAutomationConfigurationUtil
; from org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface import InputAutomationModuleFactoryInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.osgi.OSGIActivatorUtil import OSGIActivatorUtil
; from org.allbinary.string.CommonStrings import CommonStrings

