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
(defclass DomSearchHelper []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getNodeNoThrow [#^ str nodeName #^ NodeList nodeList]
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv numberOfNodes (nodeList.getLength))
    (for [index (range 0 numberOfNodes)]
      (setv node (nodeList.item index))
      (when (= (java_compare_to (node.getNodeName) nodeName) 0)
        (return node)))
    (return None))
  (defn [staticmethod] getNode [#^ str nodeName #^ NodeList nodeList]
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv node (DomSearchHelper.getNodeNoThrow nodeName nodeList))
    (if (is-not node None)
      (return node)
      (raise (Exception (+ (if (is-not nodeName None) nodeName "null") " Node Not Found in search"))))
    None)
  (defn [staticmethod] getChildNodeList [#^ str nodeName #^ NodeList nodeList]
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv node (DomSearchHelper.getNode nodeName nodeList))
    (return (node.getChildNodes)))
  (defn [staticmethod] getAllNodes [#^ str nodeName #^ NodeList nodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.NodeList [NodeList])
    (setv vector (DomSearchHelper.getAllNodesNoThrow nodeName nodeList))
    (if (is vector None)
      (raise (Exception (+ (if (is-not nodeName None) nodeName "null") " Node Not Found in search")))
      (return vector))
    None)
  (defn [staticmethod] getAllNodesNoThrow [#^ str nodeName #^ NodeList nodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv nodeVector (BasicArrayListD))
    (setv numberOfNodes (nodeList.getLength))
    (for [index (range 0 numberOfNodes)]
      (setv node (nodeList.item index))
      (when (= (java_compare_to (node.getNodeName) nodeName) 0)
        (nodeVector.add node)))
    (return nodeVector)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

