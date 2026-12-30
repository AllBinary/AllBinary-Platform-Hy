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
; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.control.validate.Validation [Validation])
(defclass [java_inherited_overloads] LogoValidation [#* (java_bases Validation DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "logoFileItem" None))
    (. (vars self) (setdefault "logoAbPath" None))
    (. (vars self) (setdefault "logoFile" None))
    (. (vars self) (setdefault "isFile" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "logoFileItem" (vars self))
      (setv self.logoFileItem None))
    (when (not-in "logoAbPath" (vars self))
      (setv self.logoAbPath None))
    (when (not-in "logoFile" (vars self))
      (setv self.logoFile None))
    (when (not-in "isFile" (vars self))
      (setv self.isFile False))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Node")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.isFile False)
    (setv self.logoAbPath None)
    (setv self.logoFile None)
    None)
  (defn _constructor1_1 [self #^ Node node]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.isFile False)
    (setv self.logoAbPath (AbPath (. (DomSearchHelper.getNode (. (LogoData.getInstance) IMAGEPATH) (node.getChildNodes)) (getNodeValue)) (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv self.logoFile (. (DomSearchHelper.getNode (. (LogoData.getInstance) IMAGEFILENAME) (node.getChildNodes)) (getNodeValue)))
    None)
  (defn _constructor1_2 [self #^ HashMap hashMap]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.isFile True)
    (self.getFormData hashMap)
    None)
  (defn getFormData [self #^ HashMap hashMap]
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.http.request.HttpRequestUtil [HttpRequestUtil])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv self.logoFileItem (hashMap.get (. (LogoData.getInstance) IMAGE)))
    (setv self.logoAbPath (AbPath (hashMap.get (. (LogoData.getInstance) IMAGEPATH)) (. (StringUtil.getInstance) EMPTY_STRING)))
    (when (is-not self.logoFileItem None)
      (setv self.logoFile (. (HttpRequestUtil.getInstance) (generateFileName (self.logoFileItem.getName)))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "HashMap: ")
      (stringBuffer.append (str hashMap))
      (stringBuffer.append "\nLogoFileName: ")
      (stringBuffer.append self.logoFile)
      (self.logUtil.putF (str stringBuffer) self "getFormData()"))
    None)
  (defn isValid [self]
    (import org.allbinary.logic.io.file.FileData [FileData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv valid True)
      (setv fileData (FileData.getInstance))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF "LogoValidation" self self.commonStrings.IS_VALID))
      (when (not (. (StringValidationUtil.getInstance) (isValidRequired (str self.logoAbPath) 0 512)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF (+ "logoPath is invalid: " (if (is-not (setx _js (str self.logoAbPath)) None) _js "null")) self self.commonStrings.IS_VALID))
        (return False))
      (when (not (. (StringValidationUtil.getInstance) (isValidRequired self.logoFile fileData.MINLEN fileData.MAXLEN)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF (+ "logoFile is invalid: " (if (is-not self.logoFile None) self.logoFile "null")) self self.commonStrings.IS_VALID))
        (return False))
      (when self.isFile
        (when (is self.logoFileItem None)
          (return False))
        (when (or (> (self.logoFileItem.getSize) fileData.MAXIMAGEFILESIZE) (< (self.logoFileItem.getSize) fileData.MINIMAGEFILESIZE))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (self.logUtil.putF (+ "Image File Is Not The Right Size. " (str fileData.MINIMAGEFILESIZE) "< > " (str fileData.MAXIMAGEFILESIZE)) self self.commonStrings.IS_VALID))
          (return False)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Logo Validation: " (java_str valid)) self self.commonStrings.IS_VALID))
      (return valid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to validate form" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Logo is not valid.")
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Validating Form")))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn toHashMap [self]
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put (. (LogoData.getInstance) IMAGE) stringUtil.EMPTY_STRING)
    (if (is-not self.logoFile None)
      (do
        (hashMap.put (. (LogoData.getInstance) IMAGEPATH) (str self.logoAbPath))
        (hashMap.put (. (LogoData.getInstance) IMAGEFILENAME) self.logoFile))
      (do
        (hashMap.put (. (LogoData.getInstance) IMAGEPATH) None)
        (hashMap.put (. (LogoData.getInstance) IMAGEFILENAME) self.logoFile)))
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hashMap (self.toHashMap))
    (return ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document (. (LogoData.getInstance) NAME) hashMap)))
  (defn processLogoFile [self]
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil [LogoImageFileUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Processing logoFile: ")
      (stringBuffer.append (str self.logoAbPath))
      (stringBuffer.append self.logoFile)
      (self.logUtil.putF (str stringBuffer) self "processLogoFile()"))
    (. (LogoImageFileUtil self.logoAbPath self.logoFile) (saveFiles self.logoFileItem))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.HttpRequestUtil import HttpRequestUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.FileData import FileData
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.apache.commons.fileupload.FileItem import FileItem
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

