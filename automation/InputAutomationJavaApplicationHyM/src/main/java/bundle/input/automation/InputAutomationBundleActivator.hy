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
; package bundle.input.automation
(import __future__ [annotations])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.osgi.framework.BundleActivator [BundleActivator])
(import bundle.input.automation.InputAutomationBundleActivatorListenerInterface [InputAutomationBundleActivatorListenerInterface])
(defclass InputAutomationBundleActivator [#* (java_bases BundleActivator InputAutomationBundleActivatorListenerInterface)]
  (setv #^ JavaThread moduleManagementThread None)
  (setv #^ BundleContext bundleContext None)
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
    (return InputAutomationBundleActivator.bundleContext))
  (defn start [self #^ BundleContext bundleContext]
    (import org.osgi.framework.BundleContext [BundleContext])
    (import org.allbinary.input.automation.InputAutomationJFrame [InputAutomationJFrame])
    (import org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable [InputAutomationNewBundleRunnable])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.START)
      (setv InputAutomationBundleActivator.bundleContext bundleContext)
      (setv InputAutomationBundleActivator.moduleManagementThread (JavaThread :target (. (InputAutomationNewBundleRunnable self) run)))
      (InputAutomationBundleActivator.moduleManagementThread.start)
      (InputAutomationJFrame.create self)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.START e)
        (raise e)))
    None)
  (defn registerAsService [self]
    (import bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener [InputAutomationConfigurationModuleChangeListener])
    (import bundle.input.automation.robot.InputAutomationRobotChangeListener [InputAutomationRobotChangeListener])
    (import org.allbinary.input.automation.osgi.InputAutomationServiceFactory [InputAutomationServiceFactory])
    (import org.allbinary.osgi.OSGIActivatorUtil [OSGIActivatorUtil])
    (OSGIActivatorUtil.registerAsService (self.getBundleContext) (InputAutomationServiceFactory.getInstance) (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name InputAutomationConfigurationModuleChangeListener)))
    (OSGIActivatorUtil.registerAsService (self.getBundleContext) (InputAutomationServiceFactory.getInstance) (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name InputAutomationRobotChangeListener)))
    None)
  (defn useServices [self]
    (import org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceConsumer [InputAutomationModuleServiceConsumer])
    (import org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer [InputAutomationRobotServiceConsumer])
    (. (InputAutomationRobotServiceConsumer (self.getBundleContext)) (process))
    (. (InputAutomationModuleServiceConsumer (self.getBundleContext)) (process))
    None)
  (defn stop [self #^ BundleContext context]
    (import org.osgi.framework.BundleContext [BundleContext])
    (import org.allbinary.input.automation.InputAutomationJFrame [InputAutomationJFrame])
    (self.logUtil.putF self.commonStrings.START self "stop")
    (if (is-not (InputAutomationJFrame.getInstance) None)
      (InputAutomationJFrame.destroy)
      (self.logUtil.putF "Nothing to stop" self "stop"))
    None))

; from org.osgi.framework.BundleContext import BundleContext
; from bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener import InputAutomationConfigurationModuleChangeListener
; from bundle.input.automation.robot.InputAutomationRobotChangeListener import InputAutomationRobotChangeListener
; from org.allbinary.input.automation.InputAutomationJFrame import InputAutomationJFrame
; from org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceConsumer import InputAutomationModuleServiceConsumer
; from org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable import InputAutomationNewBundleRunnable
; from org.allbinary.input.automation.osgi.InputAutomationServiceFactory import InputAutomationServiceFactory
; from org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer import InputAutomationRobotServiceConsumer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.osgi.OSGIActivatorUtil import OSGIActivatorUtil
; from org.allbinary.string.CommonStrings import CommonStrings

