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
; package bundle.input.automation.module.generic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator [InputAutomationModuleBundleActivator])
(defclass [java_inherited_overloads] InputAutomationGenericModuleBundleActivator [InputAutomationModuleBundleActivator]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn init [self]
    (import org.allbinary.input.automation.module.generic.InputAutomationGenericModuleServiceFactory [InputAutomationGenericModuleServiceFactory])
    (setv inputAutomationGenericModuleServiceFactory (InputAutomationGenericModuleServiceFactory.getInstance))
    (self.setInputAutomationModuleInterface (inputAutomationGenericModuleServiceFactory.getInputAutomationModuleInterfaceArray))
    (self.setServiceFactory inputAutomationGenericModuleServiceFactory)
    None))

; from org.allbinary.input.automation.module.generic.InputAutomationGenericModuleServiceFactory import InputAutomationGenericModuleServiceFactory

