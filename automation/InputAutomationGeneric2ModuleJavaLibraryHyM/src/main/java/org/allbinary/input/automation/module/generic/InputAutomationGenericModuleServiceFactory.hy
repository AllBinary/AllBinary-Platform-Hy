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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory [InputAutomationModuleServiceFactory])
(defclass [java_inherited_overloads] InputAutomationGenericModuleServiceFactory [InputAutomationModuleServiceFactory]
  (setv #^ InputAutomationGenericModuleServiceFactory inputAutomationGenericModuleServiceFactory None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.module.generic.GenericModuleFactory [GenericModuleFactory])
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (. (super) (__init__))
    (__class__._init_fields self)
    (try
      (setv inputAutomationModuleInterfaceArray (* [None] 1))
      (setv (get inputAutomationModuleInterfaceArray 0) (GenericModuleFactory))
      (self.setInputAutomationModuleInterfaceArray inputAutomationModuleInterfaceArray)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
    None)
  (defn [staticmethod] getInstance []
    (return InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory)))

; from org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface import InputAutomationModuleFactoryInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactory []
  (return (InputAutomationGenericModuleServiceFactory)))

(lazy_static InputAutomationGenericModuleServiceFactory "inputAutomationGenericModuleServiceFactory" _InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactory)

