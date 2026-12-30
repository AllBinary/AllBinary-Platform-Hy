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
; package org.allbinary.business.context.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface [DomDocumentMappingInterface])
(defclass ContextConfigurationDomDocumentMapping [DomDocumentMappingInterface]
  (defn _init_fields [self]
    (when (not-in "contextConfigurationInterface" (vars self))
      (setv self.contextConfigurationInterface None))
    None)
  (defn __init__ [self #^ ContextConfigurationInterface contextConfigurationInterface]
    (__class__._init_fields self)
    (setv self.contextConfigurationInterface contextConfigurationInterface)
    None)
  (defn toXmlDoc [self]
    (import org.allbinary.business.context.configuration.ContextConfigurationView [ContextConfigurationView])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv document (DomDocumentHelper.create))
    (setv node (. (ContextConfigurationView self.contextConfigurationInterface) (toXmlNode document)))
    (document.appendChild node)
    (return document))
  (defn toDomDocumentString [self]
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (return (XmlDocumentHelper.toString (self.toXmlDoc)))))

; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

