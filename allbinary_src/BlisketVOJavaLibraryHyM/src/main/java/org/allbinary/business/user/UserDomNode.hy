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
; package org.allbinary.business.user
(import __future__ [annotations])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass UserDomNode [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "dataMappingInterface" (vars self))
      (setv self.dataMappingInterface None))
    None)
  (defn __init__ [self dataMappingInterface]
    (import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
    (__class__._init_fields self)
    (setv self.dataMappingInterface dataMappingInterface)
    None)
  (defn toXmlNode [self document]
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.UserData [UserData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (setv hashMap (self.dataMappingInterface.toHashMap))
    (hashMap.put (. (EntryData.getInstance) LASTMODIFIED) EMPTY_STRING)
    (hashMap.put (. (EntryData.getInstance) ENCRYPTION) EMPTY_STRING)
    (hashMap.put UserData.PASSWORD EMPTY_STRING)
    (return (ModDomHelper.createNameValueNodes document UserData.NAME hashMap)))
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn view [self]
    (return None)))

; from java.util.HashMap import HashMap
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.data.tables.TableMappingInterface import TableMappingInterface
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

