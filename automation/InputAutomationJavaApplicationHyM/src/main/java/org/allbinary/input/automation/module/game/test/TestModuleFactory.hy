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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.automation.module.AbstractInputAutomationFactory [AbstractInputAutomationFactory])
(defclass [java_inherited_overloads] TestModuleFactory [AbstractInputAutomationFactory]
  (setv #^ str NAME None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "blankModuleConfigurationJPanel" None))
    None)
  (defn _init_fields [self]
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
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getInstance_unlocked") (__get__ self __class__)))))
    None)
  (defn _getInstance_unlocked [self]
    (import org.allbinary.thread.RunnableInterface [RunnableInterface])
    (return None)))

; from javax.swing.JPanel import JPanel
; from org.allbinary.input.automation.module.InputAutomationModuleData import InputAutomationModuleData
; from org.allbinary.input.automation.module.configuration.BlankModuleConfigurationJPanel import BlankModuleConfigurationJPanel
; from org.allbinary.thread.RunnableInterface import RunnableInterface
(defn _TestModuleFactory_NAME []
  (import org.allbinary.input.automation.module.InputAutomationModuleData [InputAutomationModuleData])
  (return (+ "Test New Game" (str InputAutomationModuleData.MODULE_NAME_END))))

(lazy_static TestModuleFactory "NAME" _TestModuleFactory_NAME)

