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
; package org.allbinary.logic.visual.dhtml.style.css.property
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass CssPropertiesValidationFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance_j1_1 [#^ NodeList nodeList]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData [CssPropertyData])
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValidationFactory [CssPropertyValidationFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.control.validate.ValidationInterface [ValidationInterface])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv propertiesVector (BasicArrayListD))
    (setv index 0)
    (while (< index (nodeList.getLength))
      (setv node (nodeList.item index))
      (when (= (java_compare_to (node.getNodeName) (. (CssPropertyData.getInstance) NAME)) 0)
        (setv cssPropertyValidationInterface (CssPropertyValidationFactory.getInstance node))
        (propertiesVector.add cssPropertyValidationInterface))
      (+= index 1))
    (return propertiesVector))
  (defn [staticmethod] getInstance_j1_2 [#^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv styles (BasicArrayListD))
    (return styles))
  (defn [staticmethod] getInstance [#* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "NodeList")))))
      (return (CssPropertiesValidationFactory.getInstance_j1_1 #* args)))
    (when (= (len args) 1)
      (return (CssPropertiesValidationFactory.getInstance_j1_2 #* args)))
    (return ((getattr CssPropertiesValidationFactory (+ "getInstance_j" (str (len args)))) #* args))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.control.validate.ValidationInterface import ValidationInterface
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

