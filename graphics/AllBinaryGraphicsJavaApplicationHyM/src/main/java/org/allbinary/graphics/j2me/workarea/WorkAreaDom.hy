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
; package org.allbinary.graphics.j2me.workarea
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass WorkAreaDom []
  (setv #^ str WORKAREA "workArea")
  (setv #^ str NAME "name")
  (setv #^ str FRAMES "frames")
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "canvasNodeList" (vars self))
      (setv self.canvasNodeList None))
    None)
  (defn __init__ [self #^ Document document]
    (import org.allbinary.dom.DomHelper [DomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (setv workAreaNodeList (document.getElementsByTagName WorkAreaDom.WORKAREA))
    (if (is-not workAreaNodeList None)
      (do
        (setv numberOfworkAreas (workAreaNodeList.getLength))
        (if (= numberOfworkAreas 1)
          (do
            (setv numberOfNodes (workAreaNodeList.getLength))
            (setv nameNode (. (DomHelper.getInstance) (searchNodeList WorkAreaDom.NAME (. (workAreaNodeList.item 0) (getChildNodes)))))
            (setv nameTextNode (nameNode.getFirstChild))
            (setv self.name (nameTextNode.getNodeValue)))
          (raise (Exception (+ "Wrong Number of WorkAreas: " (str numberOfworkAreas)))))
        (setv self.canvasNodeList (. (DomHelper.getInstance) (getChildrenWithoutTextNodes WorkAreaDom.FRAMES (. (workAreaNodeList.item 0) (getChildNodes))))))
      (raise (Exception "workArea Node Not Found")))
    None)
  (defn getName [self]
    (return self.name))
  (defn getCanvasNodes [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.canvasNodeList)))

; from org.allbinary.dom.DomHelper import DomHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

