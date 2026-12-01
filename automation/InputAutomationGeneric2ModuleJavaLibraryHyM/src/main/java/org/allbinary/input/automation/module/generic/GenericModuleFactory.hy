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
; package org.allbinary.input.automation.module.generic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.automation.module.AbstractInputAutomationFactory [AbstractInputAutomationFactory])
(defclass [java_inherited_overloads] GenericModuleFactory [AbstractInputAutomationFactory]
  (setv #^ str NAME None)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    (import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel [GenericModuleConfigurationJPanel])
    (. (super) (__init__ GenericModuleFactory.NAME (GenericModuleConfigurationJPanel)))
    None)
  (defn getInstance [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getInstance_unlocked") (__get__ self __class__)))))
    None)
  (defn _getInstance_unlocked [self]
    (import org.allbinary.input.automation.module.generic.GenericInputAutomationAction [GenericInputAutomationAction])
    (import org.allbinary.input.automation.module.generic.GenericInputAutomationWorker [GenericInputAutomationWorker])
    (import org.allbinary.input.automation.module.InputAutomationActionInterface [InputAutomationActionInterface])
    (import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel [GenericModuleConfigurationJPanel])
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (import org.allbinary.input.automation.module.generic.constraints.NoImageComparatorConstraints [NoImageComparatorConstraints])
    (import org.allbinary.input.automation.module.generic.constraints.NoMotionRectangleConstraints [NoMotionRectangleConstraints])
    (import org.allbinary.thread.RunnableInterface [RunnableInterface])
    (setv genericProfile (. (self.getConfigurationJPanel) (getSelectedGenericProfile)))
    (setv inputAutomationActionInterface (GenericInputAutomationAction))
    (return (GenericInputAutomationWorker inputAutomationActionInterface genericProfile (NoMotionRectangleConstraints) (NoImageComparatorConstraints)))))

; from org.allbinary.input.automation.module.InputAutomationActionInterface import InputAutomationActionInterface
; from org.allbinary.input.automation.module.InputAutomationModuleData import InputAutomationModuleData
; from org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel import GenericModuleConfigurationJPanel
; from org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile import GenericProfile
; from org.allbinary.input.automation.module.generic.constraints.NoImageComparatorConstraints import NoImageComparatorConstraints
; from org.allbinary.input.automation.module.generic.constraints.NoMotionRectangleConstraints import NoMotionRectangleConstraints
; from org.allbinary.thread.RunnableInterface import RunnableInterface
(defn _GenericModuleFactory_NAME []
  (import org.allbinary.input.automation.module.InputAutomationModuleData [InputAutomationModuleData])
  (return (+ "Generic" (str InputAutomationModuleData.MODULE_NAME_END))))

(lazy_static GenericModuleFactory "NAME" _GenericModuleFactory_NAME)

