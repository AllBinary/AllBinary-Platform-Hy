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
; package org.allbinary.business.time.modified
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass TimeLastModifiedView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "timeLastModified" (vars self))
      (setv self.timeLastModified None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "TimeLastModified")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor1_1 [self #^ TimeLastModified timeLastModified]
    (__class__._init_fields self)
    (self.setTimeLastModified timeLastModified)
    None)
  (defn _constructor1_2 [self #^ Node node]
    (import org.allbinary.business.time.modified.TimeLastModified [TimeLastModified])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (self.setTimeLastModified (TimeLastModified (DomNodeHelper.getTextNodeValue node)))
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return (ModDomHelper.createTextNode document (. (EntryData.getInstance) TIMECREATED) (str (self.getTimeLastModified)))))
  (defn getTimeLastModified [self]
    (return self.timeLastModified))
  (defn setTimeLastModified [self #^ TimeLastModified timeLastModified]
    (setv self.timeLastModified timeLastModified)
    None))

; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

