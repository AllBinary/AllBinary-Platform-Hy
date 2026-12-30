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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InputAutomationConfigurationFactory []
  (setv #^ InputAutomationConfigurationFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.inputAutomationConfiguration None)
    None)
  (defn [staticmethod] getInstance []
    (return InputAutomationConfigurationFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.input.automation.configuration.InputAutomationConfiguration [InputAutomationConfiguration])
    (import org.allbinary.input.automation.configuration.InputAutomationConfiguration [InputAutomationConfiguration])
    (import org.allbinary.input.automation.configuration.InputAutomationConfiguration [InputAutomationConfiguration])
    (import org.allbinary.input.automation.configuration.InputAutomationConfiguration [InputAutomationConfiguration])
    (import java.io.File [File])
    (import java.io.FileInputStream [FileInputStream])
    (import java.util.List [List])
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (setv INPUT_AUTOMATION_CONFIGURATION "InputAutomationConfiguration")
    (setv file (InputAutomationConfiguration.getFile))
    (if (java_predicate file "isFile")
      (do
        (logUtil.putF "LoadingConfiguration" INPUT_AUTOMATION_CONFIGURATION commonStrings.INIT)
        (setv jaxbContext (JAXBContext.newInstance InputAutomationConfiguration))
        (setv unmarshaller (jaxbContext.createUnmarshaller))
        (setv root (unmarshaller.unmarshal (StreamSource (FileInputStream file)) InputAutomationConfiguration))
        (setv self.inputAutomationConfiguration (root.getValue))
        (setv inputAutomationModuleConfigurationList (self.inputAutomationConfiguration.getInputAutomationModuleConfigurationList))
        (logUtil.putF (+ "isInstalled: " (java_str (java_predicate self.inputAutomationConfiguration "isInstalled")) " inputAutomationModuleConfigurationList: " (java_str inputAutomationModuleConfigurationList)) INPUT_AUTOMATION_CONFIGURATION commonStrings.INIT)
        (when (is-not inputAutomationModuleConfigurationList None)
          (setv size (inputAutomationModuleConfigurationList.size))
          (setv inputAutomationModuleConfiguration None)
          (for [index (range 0 size)]
            (setv inputAutomationModuleConfiguration (inputAutomationModuleConfigurationList.get index))
            (inputAutomationModuleConfiguration.init abeClientInformation)))
        (logUtil.putF "LoadedConfiguration" INPUT_AUTOMATION_CONFIGURATION commonStrings.INIT))
      (do
        (logUtil.putF "New Configuration" INPUT_AUTOMATION_CONFIGURATION commonStrings.INIT)
        (setv self.inputAutomationConfiguration (InputAutomationConfiguration))))
    None))

; from java.io.File import File
; from java.io.FileInputStream import FileInputStream
; from java.util.List import List
; from javax.xml.bind.JAXBContext import JAXBContext
; from javax.xml.bind.JAXBElement import JAXBElement
; from javax.xml.bind.Unmarshaller import Unmarshaller
; from javax.xml.transform.stream.StreamSource import StreamSource
; from org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration import InputAutomationModuleConfiguration
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _InputAutomationConfigurationFactory_instance []
  (return (InputAutomationConfigurationFactory)))

(lazy_static InputAutomationConfigurationFactory "instance" _InputAutomationConfigurationFactory_instance)

