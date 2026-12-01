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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.osgi.service.InputAutomationServiceConsumer [InputAutomationServiceConsumer])
(defclass [java_inherited_overloads] InputAutomationRobotServiceConsumer [InputAutomationServiceConsumer]
  (defn __init__ [self bundleContext]
    (import org.allbinary.input.automation.robot.osgi.InputAutomationRobotOSGIServiceVisitor [InputAutomationRobotOSGIServiceVisitor])
    (import org.osgi.framework.BundleContext [BundleContext])
    (import bundle.input.automation.robot.InputAutomationRobotServiceInterface [InputAutomationRobotServiceInterface])
    (. (super) (__init__ (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name InputAutomationRobotServiceInterface)) bundleContext (InputAutomationRobotOSGIServiceVisitor)))
    None))

; from org.osgi.framework.BundleContext import BundleContext
; from bundle.input.automation.robot.InputAutomationRobotServiceInterface import InputAutomationRobotServiceInterface

