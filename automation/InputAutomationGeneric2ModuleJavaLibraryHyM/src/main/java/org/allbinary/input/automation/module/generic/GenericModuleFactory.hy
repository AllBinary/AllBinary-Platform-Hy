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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.automation.module.AbstractInputAutomationFactory [AbstractInputAutomationFactory])
(defclass [java_inherited_overloads] GenericModuleFactory [AbstractInputAutomationFactory]
  (setv #^ str NAME None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel [GenericModuleConfigurationJPanel])
    (. (super) (__init__ GenericModuleFactory.NAME (GenericModuleConfigurationJPanel)))
    (__class__._init_fields self)
    None)
  (defn getInstance [self]
    (import org.allbinary.input.automation.module.generic.GenericInputAutomationAction [GenericInputAutomationAction])
    (import org.allbinary.input.automation.module.generic.GenericInputAutomationWorker [GenericInputAutomationWorker])
    (import org.allbinary.input.automation.module.InputAutomationActionInterface [InputAutomationActionInterface])
    (import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel [GenericModuleConfigurationJPanel])
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (import org.allbinary.input.automation.module.generic.constraints.NoImageComparatorConstraints [NoImageComparatorConstraints])
    (import org.allbinary.input.automation.module.generic.constraints.NoMotionRectangleConstraints [NoMotionRectangleConstraints])
    (import org.allbinary.thread.RunnableInterface [RunnableInterface])
    (with [(java_monitor self.lockObject)]
      (setv genericProfile (. (self.getConfigurationJPanel) (getSelectedGenericProfile)))
      (setv inputAutomationActionInterface (GenericInputAutomationAction))
      (return (GenericInputAutomationWorker inputAutomationActionInterface genericProfile (NoMotionRectangleConstraints) (NoImageComparatorConstraints))))
    None))

; from org.allbinary.input.automation.module.InputAutomationActionInterface import InputAutomationActionInterface
; from org.allbinary.input.automation.module.InputAutomationModuleData import InputAutomationModuleData
; from org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel import GenericModuleConfigurationJPanel
; from org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile import GenericProfile
; from org.allbinary.input.automation.module.generic.constraints.NoImageComparatorConstraints import NoImageComparatorConstraints
; from org.allbinary.input.automation.module.generic.constraints.NoMotionRectangleConstraints import NoMotionRectangleConstraints
; from org.allbinary.thread.RunnableInterface import RunnableInterface
; from org.allbinary.thread.SynchObject import SynchObject
(defn _GenericModuleFactory_NAME []
  (import org.allbinary.input.automation.module.InputAutomationModuleData [InputAutomationModuleData])
  (return (+ "Generic" (if (is-not InputAutomationModuleData.MODULE_NAME_END None) InputAutomationModuleData.MODULE_NAME_END "null"))))

(lazy_static GenericModuleFactory "NAME" _GenericModuleFactory_NAME)

