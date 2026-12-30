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
; package org.allbinary.input.automation.robot.osgi
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.osgi.framework.BundleActivator [BundleActivator])
(defclass InputAutomationRobotBundleActivator [BundleActivator]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "inputRobotInterface" (vars self))
      (setv self.inputRobotInterface None))
    (when (not-in "serviceFactory" (vars self))
      (setv self.serviceFactory None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (self.init)
    None)
  (defn init [self]
    (raise (RuntimeError)))
  (defn registerAsService [self #^ BundleContext bundleContext]
    (import org.osgi.framework.BundleContext [BundleContext])
    (import bundle.input.automation.robot.InputAutomationRobotServiceInterface [InputAutomationRobotServiceInterface])
    (import org.allbinary.osgi.OSGIActivatorUtil [OSGIActivatorUtil])
    (OSGIActivatorUtil.registerAsService bundleContext (self.getServiceFactory) (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name InputAutomationRobotServiceInterface)))
    None)
  (defn getInputAutomationRobotChangeListener [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (import org.osgi.framework.ServiceReference [ServiceReference])
    (import bundle.input.automation.robot.InputAutomationRobotChangeListener [InputAutomationRobotChangeListener])
    (setv serviceReference (context.getServiceReference (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name InputAutomationRobotChangeListener))))
    (if (is-not serviceReference None)
      (do
        (setv inputAutomationRobotChangeListener (context.getService serviceReference))
        (when (is inputAutomationRobotChangeListener None)
          (raise (Exception "No Service For ServiceReference")))
        (return inputAutomationRobotChangeListener))
      (do
        (self.logUtil.putF (+ "No ServiceReference: " (if (is-not (setx _js (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name InputAutomationRobotChangeListener))) None) _js "null")) self "getInputAutomationRobotChangeListener")
        (return None)))
    None)
  (defn addRobots [self #^ BundleContext context]
    (import org.allbinary.input.automation.robot.osgi.InputAutomationRobotUtil [InputAutomationRobotUtil])
    (import org.osgi.framework.BundleContext [BundleContext])
    (import bundle.input.automation.robot.InputAutomationRobotChangeListener [InputAutomationRobotChangeListener])
    (try
      (self.logUtil.putF self.commonStrings.START self "addRobots")
      (setv inputAutomationRobotChangeListener (self.getInputAutomationRobotChangeListener context))
      (when (is-not inputAutomationRobotChangeListener None)
        (for [index (range 0 (len (self.getInputRobotInterface)))]
          (setv inputAutomationRobotChangeEvent (InputAutomationRobotUtil.getChangeEvent (get (self.getInputRobotInterface) index)))
          (inputAutomationRobotChangeListener.onAdd inputAutomationRobotChangeEvent)))
      (except [e Exception]
        (self.logUtil.putF self.commonStrings.EXCEPTION self "addModules")))
    None)
  (defn removeRobots [self #^ BundleContext context]
    (import org.allbinary.input.automation.robot.osgi.InputAutomationRobotUtil [InputAutomationRobotUtil])
    (import org.osgi.framework.BundleContext [BundleContext])
    (import bundle.input.automation.robot.InputAutomationRobotChangeListener [InputAutomationRobotChangeListener])
    (try
      (self.logUtil.putF self.commonStrings.START self "removeRobots")
      (setv inputAutomationRobotChangeListener (self.getInputAutomationRobotChangeListener context))
      (when (is-not inputAutomationRobotChangeListener None)
        (for [index (range 0 (len (self.getInputRobotInterface)))]
          (setv inputAutomationRobotChangeEvent (InputAutomationRobotUtil.getChangeEvent (get (self.getInputRobotInterface) index)))
          (inputAutomationRobotChangeListener.onRemove inputAutomationRobotChangeEvent)))
      (except [e Exception]
        (self.logUtil.putF self.commonStrings.EXCEPTION self "removeRobots")))
    None)
  (defn start [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.START)
    (self.addRobots context)
    (self.registerAsService context)
    None)
  (defn stop [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (self.logUtil.putF "Stop" self self.commonStrings.START)
    (self.removeRobots context)
    None)
  (defn getServiceFactory [self]
    (return self.serviceFactory))
  (defn setServiceFactory [self #^ ServiceFactory serviceObject]
    (import org.osgi.framework.ServiceFactory [ServiceFactory])
    (setv self.serviceFactory serviceObject)
    None)
  (defn getInputRobotInterface [self]
    (import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
    (return self.inputRobotInterface))
  (defn setInputRobotInterface [self #^ (get list InputRobotInterface) inputRobotInterface]
    (import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
    (setv self.inputRobotInterface inputRobotInterface)
    None))

; from org.osgi.framework.BundleContext import BundleContext
; from org.osgi.framework.ServiceFactory import ServiceFactory
; from org.osgi.framework.ServiceReference import ServiceReference
; from bundle.input.automation.robot.InputAutomationRobotChangeListener import InputAutomationRobotChangeListener
; from bundle.input.automation.robot.InputAutomationRobotServiceInterface import InputAutomationRobotServiceInterface
; from org.allbinary.input.automation.robot.InputRobotInterface import InputRobotInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.osgi.OSGIActivatorUtil import OSGIActivatorUtil
; from org.allbinary.string.CommonStrings import CommonStrings

