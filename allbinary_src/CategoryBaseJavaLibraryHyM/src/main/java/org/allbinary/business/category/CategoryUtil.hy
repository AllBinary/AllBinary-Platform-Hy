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
; package org.allbinary.business.category
(import __future__ [annotations])
(import threading)
(defclass CategoryUtil []
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] getPathLevel [categoryPath]
    (with [CategoryUtil._lock]
      (return (CategoryUtil._getPathLevel_unlocked categoryPath)))
    None)
  (defn [staticmethod] _getPathLevel_unlocked [categoryPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.apache.commons.lang3.StringUtils [StringUtils])
    (setv count (StringUtils.countMatches (str categoryPath) (. (AbPathData.getInstance) SEPARATOR)))
    (return count))
  (defn [staticmethod] getNameFromNode [node]
    (with [CategoryUtil._lock]
      (return (CategoryUtil._getNameFromNode_unlocked node)))
    None)
  (defn [staticmethod] _getNameFromNode_unlocked [node]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Attr [Attr])
    (import org.w3c.dom.NamedNodeMap [NamedNodeMap])
    (import org.w3c.dom.Node [Node])
    (setv attributes (node.getAttributes))
    (setv attrNode (attributes.getNamedItem (. (CategoryData.getInstance) LABEL)))
    (if (is-not attrNode None)
      (return (attrNode.getValue))
      (do
        (setv labelNode (DomSearchHelper.getNodeNoThrow (. (CategoryData.getInstance) LABEL) (node.getChildNodes)))
        (when (is-not labelNode None)
          (return (DomNodeHelper.getTextNodeValue labelNode)))))
    (return (. (StringUtil.getInstance) EMPTY_STRING))))

; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.apache.commons.lang3.StringUtils import StringUtils
; from org.w3c.dom.Attr import Attr
; from org.w3c.dom.NamedNodeMap import NamedNodeMap
; from org.w3c.dom.Node import Node

