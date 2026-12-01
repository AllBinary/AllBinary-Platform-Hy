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
(defclass InputAutomationConfigurationUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getChangeEvent [inputAutomationModuleInterface]
    (import org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent [InputAutomationConfigurationModuleChangeEvent])
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (setv inputAutomationModuleConfiguration (InputAutomationModuleConfiguration inputAutomationModuleInterface))
    (setv inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationModuleChangeEvent inputAutomationModuleConfiguration))
    (return inputAutomationConfigurationModuleChangeEvent)))

; from org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface import InputAutomationModuleFactoryInterface
; from org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration import InputAutomationModuleConfiguration

