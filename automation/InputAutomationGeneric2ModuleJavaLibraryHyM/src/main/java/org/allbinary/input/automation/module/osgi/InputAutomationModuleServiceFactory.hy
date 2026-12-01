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
; package org.allbinary.input.automation.module.osgi
(import __future__ [annotations])
(import org.osgi.framework.ServiceFactory [ServiceFactory])
(defclass InputAutomationModuleServiceFactory [ServiceFactory]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "inputAutomationModuleInterfaceArray" (vars self))
      (setv self.inputAutomationModuleInterfaceArray None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getService [self bundle registration]
    (import org.osgi.framework.Bundle [Bundle])
    (import org.osgi.framework.ServiceRegistration [ServiceRegistration])
    (import bundle.input.automation.module.InputAutomationModuleService [InputAutomationModuleService])
    (self.logUtil.putF self.commonStrings.START self "getService")
    (return (InputAutomationModuleService (self.getInputAutomationModuleInterfaceArray))))
  (defn ungetService [self bundle registration service]
    (import org.osgi.framework.Bundle [Bundle])
    (import org.osgi.framework.ServiceRegistration [ServiceRegistration])
    None)
  (defn getInputAutomationModuleInterfaceArray [self]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (return self.inputAutomationModuleInterfaceArray))
  (defn setInputAutomationModuleInterfaceArray [self inputAutomationModuleInterfaceArray]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (setv self.inputAutomationModuleInterfaceArray inputAutomationModuleInterfaceArray)
    None))

; from org.osgi.framework.Bundle import Bundle
; from org.osgi.framework.ServiceRegistration import ServiceRegistration
; from bundle.input.automation.module.InputAutomationModuleService import InputAutomationModuleService
; from org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface import InputAutomationModuleFactoryInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

