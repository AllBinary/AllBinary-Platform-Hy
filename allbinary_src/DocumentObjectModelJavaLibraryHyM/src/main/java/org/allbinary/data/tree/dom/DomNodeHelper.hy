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
(defclass DomNodeHelper []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getFirstChildElement [parentNode]
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv node (parentNode.getFirstChild))
    (when (and (is-not node None) (!= (node.getNodeType) Node.ELEMENT_NODE))
      (setv nodeList (parentNode.getChildNodes))
      (for [index (range 0 (nodeList.getLength))]
        (setv node (nodeList.item index))
        (when (= (node.getNodeType) 1)
          (break))))
    (return node))
  (defn [staticmethod] getTextNodeValue_j1 [node]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Node [Node])
    (setv nodeTextNode (node.getFirstChild))
    (if (is-not nodeTextNode None)
      (return (nodeTextNode.getNodeValue))
      (return (. (StringUtil.getInstance) EMPTY_STRING)))
    None)
  (defn [staticmethod] getTextNodeValue_j2 [nodeName nodeList]
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv node (DomSearchHelper.getNode nodeName nodeList))
    (return (DomNodeHelper.getTextNodeValue node)))
  (defn [staticmethod] getTextNodeValue [#* args]
    (return ((getattr DomNodeHelper (+ "getTextNodeValue_j" (str (len args)))) #* args)))
  (defn [staticmethod] getTextNodesValue [node]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv stringBuffer (StringMaker))
    (setv nodeList (node.getChildNodes))
    (for [index (range 0 (nodeList.getLength))]
      (setv nodeTextNode (nodeList.item index))
      (when (= (nodeTextNode.getNodeType) Node.TEXT_NODE)
        (when (is-not nodeTextNode None)
          (stringBuffer.append (nodeTextNode.getNodeValue)))))
    (return (str stringBuffer))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

