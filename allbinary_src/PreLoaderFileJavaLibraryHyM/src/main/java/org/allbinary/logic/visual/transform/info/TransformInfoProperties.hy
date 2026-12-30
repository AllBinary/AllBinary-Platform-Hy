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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass TransformInfoProperties []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "label" (vars self))
      (setv self.label None))
    (when (not-in "description" (vars self))
      (setv self.description None))
    (when (not-in "objectFileName" (vars self))
      (setv self.objectFileName None))
    (when (not-in "objectConfigFileName" (vars self))
      (setv self.objectConfigFileName None))
    (when (not-in "templateFileName" (vars self))
      (setv self.templateFileName None))
    None)
  (defn __init__ [self #^ str name #^ str label #^ str description #^ str objectFileName #^ str objectConfigFileName #^ str templateFileName]
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.label label)
    (setv self.description description)
    (setv self.objectFileName objectFileName)
    (setv self.templateFileName templateFileName)
    (setv self.objectConfigFileName objectConfigFileName)
    None)
  (defn setName [self #^ str value]
    (setv self.name value)
    None)
  (defn setDescription [self #^ str value]
    (setv self.description value)
    None)
  (defn setViewFile [self #^ str value]
    (setv self.objectFileName value)
    None)
  (defn setTemplateFile [self #^ str value]
    (setv self.templateFileName value)
    None)
  (defn setObjectConfigFile [self #^ str value]
    (setv self.objectConfigFileName value)
    None)
  (defn getName [self]
    (return self.name))
  (defn getLabel [self]
    (return self.label))
  (defn getDescription [self]
    (return self.description))
  (defn getViewFile [self]
    (return self.objectFileName))
  (defn getTemplateFile [self]
    (return self.templateFileName))
  (defn getObjectConfigFile [self]
    (return self.objectConfigFileName)))


