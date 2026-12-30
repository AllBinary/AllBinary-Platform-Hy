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
; package org.allbinary.input.automation.module.game.test
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.automation.module.AbstractInputAutomationFactory [AbstractInputAutomationFactory])
(defclass [java_inherited_overloads] TestModuleFactory [AbstractInputAutomationFactory]
  (setv #^ str NAME None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "blankModuleConfigurationJPanel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (when (not-in "blankModuleConfigurationJPanel" (vars self))
      (setv self.blankModuleConfigurationJPanel None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.module.configuration.BlankModuleConfigurationJPanel [BlankModuleConfigurationJPanel])
    (. (super) (__init__ TestModuleFactory.NAME (BlankModuleConfigurationJPanel)))
    (__class__._init_fields self)
    None)
  (defn getName [self]
    (return TestModuleFactory.NAME))
  (defn getConfigurationJPanel [self]
    (return self.blankModuleConfigurationJPanel))
  (defn getInstance [self]
    (import org.allbinary.thread.RunnableInterface [RunnableInterface])
    (with [(java_monitor self.lockObject)]
      (return None))
    None))

; from javax.swing.JPanel import JPanel
; from org.allbinary.input.automation.module.InputAutomationModuleData import InputAutomationModuleData
; from org.allbinary.input.automation.module.configuration.BlankModuleConfigurationJPanel import BlankModuleConfigurationJPanel
; from org.allbinary.thread.RunnableInterface import RunnableInterface
; from org.allbinary.thread.SynchObject import SynchObject
(defn _TestModuleFactory_NAME []
  (import org.allbinary.input.automation.module.InputAutomationModuleData [InputAutomationModuleData])
  (return (+ "Test New Game" (if (is-not InputAutomationModuleData.MODULE_NAME_END None) InputAutomationModuleData.MODULE_NAME_END "null"))))

(lazy_static TestModuleFactory "NAME" _TestModuleFactory_NAME)

