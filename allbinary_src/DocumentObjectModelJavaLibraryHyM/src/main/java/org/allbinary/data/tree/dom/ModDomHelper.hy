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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass ModDomHelper []
  (defn __init__ [self]
    None)
  (defn [staticmethod] createTextNode [#^ Document document #^ str name #^ str text]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv newValueNode (document.createElement name))
    (setv newValueTextNode (document.createTextNode text))
    (newValueNode.appendChild newValueTextNode)
    (return newValueNode))
  (defn [staticmethod] createValueNode [#^ Document document #^ str text]
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return (ModDomHelper.createTextNode document DomData.VALUE text)))
  (defn [staticmethod] createNameNode [#^ Document document #^ str text]
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return (ModDomHelper.createTextNode document DomData.NAME text)))
  (defn [staticmethod] createIndexNode [#^ Document document #^ int index]
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return (ModDomHelper.createTextNode document DomData.INDEX (str (int index)))))
  (defn [staticmethod] createNameValueNodes_j4_1 [#^ Document document #^ str elementName #^ str nameText #^ str valueText]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv newNode (document.createElement elementName))
    (newNode.appendChild (ModDomHelper.createNameNode document nameText))
    (newNode.appendChild (ModDomHelper.createValueNode document valueText))
    (return newNode))
  (defn [staticmethod] createNameValueNodes_j3_1 [#^ Document document #^ str elementNameAndNameText #^ str valueText]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv newNode ((getattr ModDomHelper "createNameValueNodes_j4_1" ModDomHelper.createNameValueNodes) document elementNameAndNameText elementNameAndNameText valueText))
    (return newNode))
  (defn [staticmethod] createNameValueIndexNodes_j4_1 [#^ Document document #^ str elementNameAndNameText #^ int index #^ str valueText]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv newNode ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document elementNameAndNameText valueText))
    (newNode.appendChild (ModDomHelper.createIndexNode document index))
    (return newNode))
  (defn [staticmethod] createNameValueNodes_j3_2 [#^ Document document #^ str rootNode #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement rootNode))
    (return ((getattr ModDomHelper "createNameValueNodes_j3_3" ModDomHelper.createNameValueNodes) document node hashMap)))
  (defn [staticmethod] createNameValueNodes_j3_3 [#^ Document document #^ Node node #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.logic.java.anyType.clazz.ClassUtil [ClassUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv stringUtil (StringUtil.getInstance))
    (setv keySet (hashMap.keySet))
    (setv keyArray (keySet.toArray))
    (setv size (len keyArray))
    (for [i (range 0 size)]
      (setv objectKey (get keyArray i))
      (setv name objectKey)
      (setv anyType (hashMap.get objectKey))
      (cond
        (is anyType None)
          (do
            (setv value stringUtil.EMPTY_STRING)
            (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document name value)))
        (isinstance anyType str)
          (do
            (setv value (stringUtil.getNonNull anyType))
            (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document name value)))
        (isinstance anyType HashMap)
          (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document name hashMap))
        True
          (raise (Exception (+ "HashMap value is the wrong instance and is: " (java_str (ClassUtil.viewAll anyType (. (CommonSeps.getInstance) NEW_LINE))))))))
    (return node))
  (defn [staticmethod] createNameValueNodes_j4_2 [#^ Document document #^ str rootNodeName #^ str duplicateNodeName #^ BasicArrayList valueVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv stringUtil (StringUtil.getInstance))
    (setv node (document.createElement rootNodeName))
    (setv size (valueVector.size))
    (for [i (range 0 size)]
      (setv value (stringUtil.getNonNull (valueVector.get i)))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document duplicateNodeName value)))
    (return node))
  (defn [staticmethod] createNameValueNodes [#* args]
    (when (and (= (len args) 4) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Document")))) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (isinstance (get args 2) str)) (or (is (get args 3) None) (isinstance (get args 3) str)))
      (return (ModDomHelper.createNameValueNodes_j4_1 #* args)))
    (when (= (len args) 4)
      (return (ModDomHelper.createNameValueNodes_j4_2 #* args)))
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Document")))) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (isinstance (get args 2) str)))
      (return (ModDomHelper.createNameValueNodes_j3_1 #* args)))
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Document")))) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "HashMap")))))
      (return (ModDomHelper.createNameValueNodes_j3_2 #* args)))
    (when (= (len args) 3)
      (return (ModDomHelper.createNameValueNodes_j3_3 #* args)))
    (return ((getattr ModDomHelper (+ "createNameValueNodes_j" (str (len args)))) #* args)))
  (defn [staticmethod] createNameValueIndexNodes_j4_2 [#^ Document document #^ str rootNodeName #^ str duplicateNodeName #^ BasicArrayList valueVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv stringUtil (StringUtil.getInstance))
    (setv node (document.createElement rootNodeName))
    (setv size (valueVector.size))
    (for [index (range 0 size)]
      (setv value (stringUtil.getNonNull (valueVector.get index)))
      (node.appendChild ((getattr ModDomHelper "createNameValueIndexNodes_j4_1" ModDomHelper.createNameValueIndexNodes) document duplicateNodeName index value)))
    (return node))
  (defn [staticmethod] createNameValueIndexNodes [#* args]
    (when (and (= (len args) 4) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Document")))) (or (is (get args 1) None) (isinstance (get args 1) str)) (isinstance (get args 2) int) (not (isinstance (get args 2) bool)) (or (is (get args 3) None) (isinstance (get args 3) str)))
      (return (ModDomHelper.createNameValueIndexNodes_j4_1 #* args)))
    (when (= (len args) 4)
      (return (ModDomHelper.createNameValueIndexNodes_j4_2 #* args)))
    (return ((getattr ModDomHelper (+ "createNameValueIndexNodes_j" (str (len args)))) #* args)))
  (defn [staticmethod] createNodeWithValueNodes_j3_1 [#^ Document document #^ str rootNode #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement rootNode))
    (return ((getattr ModDomHelper "createNodeWithValueNodes_j3_2" ModDomHelper.createNodeWithValueNodes) document node hashMap)))
  (defn [staticmethod] createNodeWithValueNodes_j3_2 [#^ Document document #^ Node node #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv stringUtil (StringUtil.getInstance))
    (setv keySet (hashMap.keySet))
    (setv keyArray (keySet.toArray))
    (setv size (len keyArray))
    (for [i (range 0 size)]
      (setv name (get keyArray i))
      (setv anyType (hashMap.get name))
      (setv value (stringUtil.getNonNull anyType))
      (node.appendChild (ModDomHelper.createTextNode document name value)))
    (return node))
  (defn [staticmethod] createNodeWithValueNodes [#* args]
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Document")))) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "HashMap")))))
      (return (ModDomHelper.createNodeWithValueNodes_j3_1 #* args)))
    (when (= (len args) 3)
      (return (ModDomHelper.createNodeWithValueNodes_j3_2 #* args)))
    (return ((getattr ModDomHelper (+ "createNodeWithValueNodes_j" (str (len args)))) #* args))))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.java.anyType.clazz.ClassUtil import ClassUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

