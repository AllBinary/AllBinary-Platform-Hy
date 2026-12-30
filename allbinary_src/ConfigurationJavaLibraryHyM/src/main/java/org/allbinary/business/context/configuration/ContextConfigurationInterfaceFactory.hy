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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ContextConfigurationInterfaceFactory []
  (setv #^ ContextConfigurationInterfaceFactory instance None)
  (defn [staticmethod] getInstance_j0 []
    (return ContextConfigurationInterfaceFactory.instance))
  (defn __init__ [self]
    None)
  (defn getInstance_j1_1 [self #^ Document document]
    (import org.allbinary.business.context.configuration.ContextConfigurationData [ContextConfigurationData])
    (import org.allbinary.business.context.configuration.ContextConfigurationView [ContextConfigurationView])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv contextConfigurationData (ContextConfigurationData.getInstance))
    (setv contextConfigurationNode (DomSearchHelper.getNode contextConfigurationData.NAME (document.getChildNodes)))
    (return (. (ContextConfigurationView contextConfigurationNode) (getContextConfigurationInterface))))
  (defn getInstance_j1_2 [self #^ str contextName]
    (import org.allbinary.business.context.configuration.ContextConfigurationPathUtil [ContextConfigurationPathUtil])
    (import org.allbinary.business.context.configuration.ContextConfigurationData [ContextConfigurationData])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.w3c.dom.Document [Document])
    (setv abPath (ContextConfigurationPathUtil.getAbPath contextName))
    (setv contextConfigurationData (ContextConfigurationData.getInstance))
    (setv documentString (. (CryptFileReader contextConfigurationData.UNCRYPTED_EXTENSION contextConfigurationData.ENCRYPTED_EXTENSION) (get abPath)))
    (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) documentString))
    (return ((if (= (. (type self) __name__) "ContextConfigurationInterfaceFactory") (getattr self "getInstance_j1_1" self.getInstance) self.getInstance) document)))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Document")))))
      (return ((. (get __class__.__dict__ "getInstance_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getInstance_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
(defn _ContextConfigurationInterfaceFactory_instance []
  (return (ContextConfigurationInterfaceFactory)))

(lazy_static ContextConfigurationInterfaceFactory "instance" _ContextConfigurationInterfaceFactory_instance)

