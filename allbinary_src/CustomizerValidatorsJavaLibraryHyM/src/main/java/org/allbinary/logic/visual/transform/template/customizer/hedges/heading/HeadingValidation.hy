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
; package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.control.validate.Validation [Validation])
(defclass [java_inherited_overloads] HeadingValidation [#* (java_bases Validation DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "title" None))
    (. (vars self) (setdefault "logo" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "title" (vars self))
      (setv self.title None))
    (when (not-in "logo" (vars self))
      (setv self.logo None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Document")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation [LogoValidation])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation [TitleValidation])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.title (TitleValidation))
    (setv self.logo (LogoValidation))
    None)
  (defn _constructor1_1 [self #^ Document document]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingData [HeadingData])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation [LogoValidation])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData [TitleData])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation [TitleValidation])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv headingNodeList (document.getElementsByTagName HeadingData.NAME))
    (setv titleNode (DomSearchHelper.getNode (. (TitleData.getInstance) NAME) (. (headingNodeList.item 0) (getChildNodes))))
    (setv logoNode (DomSearchHelper.getNode (. (LogoData.getInstance) NAME) (. (headingNodeList.item 0) (getChildNodes))))
    (setv self.title (TitleValidation titleNode))
    (setv self.logo (LogoValidation logoNode))
    None)
  (defn _constructor1_2 [self #^ HashMap hashMap]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.getFormData hashMap)
    None)
  (defn getFormData [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation [LogoValidation])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation [TitleValidation])
    (setv self.title (TitleValidation hashMap))
    (setv self.logo (LogoValidation hashMap))
    None)
  (defn isValid [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv valid True)
      (setv titleValid True)
      (setv logoValid True)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF self.commonStrings.START self self.commonStrings.IS_VALID))
      (when (not (java_predicate self.title "isValid"))
        (setv titleValid False))
      (if (not (java_predicate self.logo "isValid"))
        (setv logoValid False)
        (self.logo.processLogoFile))
      (when (and (not titleValid) (not logoValid))
        (setv valid False))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "HeadingValidation: " (java_str valid)) self self.commonStrings.IS_VALID))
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
      (setv valid True)
      (setv titleValid True)
      (setv logoValid True)
      (setv stringBuffer (StringMaker))
      (when (not (java_predicate self.title "isValid"))
        (setv titleValid False))
      (when (not (java_predicate self.logo "isValid"))
        (setv logoValid False))
      (when (and (not titleValid) (not logoValid))
        (setv valid False))
      (when (not valid)
        (stringBuffer.append "Include a title and/or logo for the header."))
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
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingData [HeadingData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement HeadingData.NAME))
    (node.appendChild (self.logo.toXmlNode document))
    (node.appendChild (self.title.toXmlNode document))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData import LogoData
; from org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation import LogoValidation
; from org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData import TitleData
; from org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation import TitleValidation
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

