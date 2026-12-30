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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
;name="inputAutomationConfiguration", 
(defclass InputAutomationConfiguration []
  (setv #^ str FILENAME "InputAutomationConfig.xml")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "installed" (vars self))
      (setv self.installed False))
    (when (not-in "inputAutomationModuleConfigurationList" (vars self))
      (setv self.inputAutomationModuleConfigurationList None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getFile []
    (import java.io.File [File])
    (return (File InputAutomationConfiguration.FILENAME)))
  (defn isInstalled [self]
    (return self.installed))
  (defn setInstalled [self #^ bool installed]
    (setv self.installed installed)
    (self.logUtil.putF (+ "Installed: " (java_str installed)) self "setIntalled")
    None)
  (defn getInputAutomationModuleConfigurationList [self]
    (import java.util.List [List])
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (return self.inputAutomationModuleConfigurationList))
  (defn save [self]
    (import java.io.File [File])
    (import org.allbinary.data.tree.dom.document.DomDocumentFileHelper [DomDocumentFileHelper])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.io.file.FileUtil [FileUtil])
    (import org.allbinary.logic.io.file.FileWrapperUtil [FileWrapperUtil])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (setv document (DomDocumentHelper.create))
    (setv file (File InputAutomationConfiguration.FILENAME))
    (. (FileUtil.getInstance) (copy (AbPath (file.getAbsolutePath) (. (StringUtil.getInstance) EMPTY_STRING)) (AbPath (+ (if (is-not (setx _js (file.getAbsolutePath)) None) _js "null") ".bak.xml") (. (StringUtil.getInstance) EMPTY_STRING))))
    (setv jaxbContext (JAXBContext.newInstance InputAutomationConfiguration))
    (setv marshaller (jaxbContext.createMarshaller))
    (marshaller.setProperty Marshaller.JAXB_FORMATTED_OUTPUT True)
    (marshaller.marshal self document)
    (DomDocumentFileHelper.save (FileWrapperUtil.wrapFile file) document)
    None))

; from java.io.File import File
; from java.util.List import List
; from javax.xml.bind.JAXBContext import JAXBContext
; from javax.xml.bind.Marshaller import Marshaller
; from javax.xml.bind.annotation.XmlAccessType import XmlAccessType
; from javax.xml.bind.annotation.XmlAccessorType import XmlAccessorType
; from javax.xml.bind.annotation.XmlElement import XmlElement
; from javax.xml.bind.annotation.XmlRootElement import XmlRootElement
; from javax.xml.bind.annotation.XmlType import XmlType
; from org.allbinary.data.tree.dom.document.DomDocumentFileHelper import DomDocumentFileHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration import InputAutomationModuleConfiguration
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.FileUtil import FileUtil
; from org.allbinary.logic.io.file.FileWrapperUtil import FileWrapperUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.w3c.dom.Document import Document

