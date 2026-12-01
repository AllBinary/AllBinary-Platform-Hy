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
; package org.allbinary.input.automation.configuration
(import __future__ [annotations])
(defclass InputAutomationConfigurationModuleChangeEvent []
  (defn _init_fields [self]
    (when (not-in "inputAutomationModuleConfiguration" (vars self))
      (setv self.inputAutomationModuleConfiguration None))
    None)
  (defn __init__ [self inputAutomationModuleConfiguration]
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (__class__._init_fields self)
    (self.setInputAutomationModuleConfiguration inputAutomationModuleConfiguration)
    None)
  (defn getInputAutomationModuleConfiguration [self]
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (return self.inputAutomationModuleConfiguration))
  (defn setInputAutomationModuleConfiguration [self inputAutomationModuleConfiguration]
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (setv self.inputAutomationModuleConfiguration inputAutomationModuleConfiguration)
    None))

; from org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration import InputAutomationModuleConfiguration

