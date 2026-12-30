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
; package org.allbinary.logic.communication.log.config
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass LogConfig []
  (defn _init_fields [self]
    (when (not-in "isEnabled_field" (vars self))
      (setv self.isEnabled_field False))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "description" (vars self))
      (setv self.description None))
    (when (not-in "path" (vars self))
      (setv self.path None))
    (when (not-in "fileName" (vars self))
      (setv self.fileName None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 4)
        (__class__._constructor4 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor4 [self #^ str aName #^ str aDescription #^ str aPath #^ str aFileName]
    (__class__._init_fields self)
    (setv self.isEnabled_field False)
    (setv self.name aName)
    (setv self.description aDescription)
    (setv self.path aPath)
    (setv self.fileName aFileName)
    None)
  (defn _constructor1 [self #^ Node node]
    (import org.allbinary.logic.communication.log.config.LogConfigData [LogConfigData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.java.bool.BooleanUtil [BooleanUtil])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv enabledValueNode (DomSearchHelper.getNode (. (EntryData.getInstance) ENABLE) (node.getChildNodes)))
    (setv isEnabledString (DomNodeHelper.getTextNodeValue enabledValueNode))
    (setv self.isEnabled_field (. (BooleanUtil.getInstance) (getFromString isEnabledString)))
    (setv logConfigData (LogConfigData.getInstance))
    (setv nameValueNode (DomSearchHelper.getNode logConfigData.NAME (node.getChildNodes)))
    (setv self.name (DomNodeHelper.getTextNodeValue nameValueNode))
    (setv descriptionValueNode (DomSearchHelper.getNode logConfigData.DESCRIPTION (node.getChildNodes)))
    (setv self.description (DomNodeHelper.getTextNodeValue descriptionValueNode))
    (setv fileValueNode (DomSearchHelper.getNode logConfigData.FILE (node.getChildNodes)))
    (setv self.fileName (DomNodeHelper.getTextNodeValue fileValueNode))
    None)
  (defn getName [self]
    (return self.name))
  (defn isEnabled [self]
    (return self.isEnabled_field))
  (defn enable [self]
    (setv self.isEnabled_field True)
    None)
  (defn disable [self]
    (setv self.isEnabled_field False)
    None)
  (defn getDescription [self]
    (return self.description))
  (defn getFileName [self]
    (return self.fileName))
  (defn setName [self #^ str value]
    (setv self.name value)
    None)
  (defn setDescription [self #^ str value]
    (setv self.description value)
    None)
  (defn setPath [self #^ str value]
    (setv self.path value)
    None)
  (defn setFileName [self #^ str value]
    (setv self.fileName value)
    None)
  (defn getTypeVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv logKeyVector (BasicArrayListD))
    (return logKeyVector)))

; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.java.bool.BooleanUtil import BooleanUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.w3c.dom.Node import Node

