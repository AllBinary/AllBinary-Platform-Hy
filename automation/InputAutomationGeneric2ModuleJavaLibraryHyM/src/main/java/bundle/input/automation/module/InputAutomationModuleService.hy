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
; package bundle.input.automation.module
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import bundle.input.automation.module.InputAutomationModuleServiceInterface [InputAutomationModuleServiceInterface])
(defclass InputAutomationModuleService [InputAutomationModuleServiceInterface]
  (defn _init_fields [self]
    (when (not-in "inputAutomationModuleInterfaceArray" (vars self))
      (setv self.inputAutomationModuleInterfaceArray None))
    None)
  (defn __init__ [self #^ (get list InputAutomationModuleFactoryInterface) inputAutomationModuleInterfaceArray]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (__class__._init_fields self)
    (self.setInputAutomationModuleInterfaceArray inputAutomationModuleInterfaceArray)
    None)
  (defn getInputAutomationModuleInterfaceArray [self]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (return self.inputAutomationModuleInterfaceArray))
  (defn setInputAutomationModuleInterfaceArray [self #^ (get list InputAutomationModuleFactoryInterface) inputAutomationModuleInterfaceArray]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (setv self.inputAutomationModuleInterfaceArray inputAutomationModuleInterfaceArray)
    None))

; from org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface import InputAutomationModuleFactoryInterface

