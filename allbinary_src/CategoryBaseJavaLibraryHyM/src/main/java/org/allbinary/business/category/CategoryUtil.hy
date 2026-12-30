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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CategoryUtil []
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] getPathLevel [#^ AbPath categoryPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.apache.commons.lang3.StringUtils [StringUtils])
    (with [(java_monitor CategoryUtil.CLASS_LOCK_OBJECT)]
      (setv count (StringUtils.countMatches (str categoryPath) (. (AbPathData.getInstance) SEPARATOR)))
      (return count))
    None)
  (defn [staticmethod] getNameFromNode [#^ Node node]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Attr [Attr])
    (import org.w3c.dom.NamedNodeMap [NamedNodeMap])
    (import org.w3c.dom.Node [Node])
    (with [(java_monitor CategoryUtil.CLASS_LOCK_OBJECT)]
      (setv attributes (node.getAttributes))
      (setv attrNode (attributes.getNamedItem (. (CategoryData.getInstance) LABEL)))
      (if (is-not attrNode None)
        (return (attrNode.getValue))
        (do
          (setv labelNode (DomSearchHelper.getNodeNoThrow (. (CategoryData.getInstance) LABEL) (node.getChildNodes)))
          (when (is-not labelNode None)
            (return (DomNodeHelper.getTextNodeValue labelNode)))))
      (return (. (StringUtil.getInstance) EMPTY_STRING)))
    None))

; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.thread.SynchObject import SynchObject
; from org.apache.commons.lang3.StringUtils import StringUtils
; from org.w3c.dom.Attr import Attr
; from org.w3c.dom.NamedNodeMap import NamedNodeMap
; from org.w3c.dom.Node import Node
(defn _CategoryUtil_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static CategoryUtil "CLASS_LOCK_OBJECT" _CategoryUtil_CLASS_LOCK_OBJECT)

