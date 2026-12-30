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
; package org.allbinary.data.tree.dom
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass FileDomDataModel [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "file" (vars self))
      (setv self.file None))
    None)
  (defn __init__ [self #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (__class__._init_fields self)
    (setv self.file file)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.data.tree.dom.FileTableMapping [FileTableMapping])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv tableMappingInterface (FileTableMapping self.file))
    (setv hashMap (tableMappingInterface.toHashMap))
    (return ((getattr ModDomHelper "createNodeWithValueNodes_j3_1" ModDomHelper.createNodeWithValueNodes) document "file" hashMap))))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tables.TableMappingInterface import TableMappingInterface
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

