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
; package org.allbinary.input.automation.module.actions.script.condition.processors.output
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass ImageTypes []
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.vector (BasicArrayListD))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    None)
  (defn _constructor1 [self #^ Node node]
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (setv nodeList (node.getChildNodes))
    (setv index 0)
    (while (< index (nodeList.getLength))
      (setv childNode (nodeList.item index))
      (if (= (java_compare_to (childNode.getNodeName) ImageActionScriptOutputData.TYPE) 0)
        (do
          (setv nextImageTypeString (DomNodeHelper.getTextNodeValue childNode))
          (. (self.getVector) (add (InputImageType.getInstance nextImageTypeString))))
        (raise (Exception "ImageTypes Unknown Node")))
      (+= index 1))
    None)
  (defn [staticmethod] valueOf [#^ (get list object) anyType]
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (setv imageTypes (ImageTypes))
    (for [index (range 0 (len anyType))]
      (setv imageType (InputImageType.getInstance (get anyType index)))
      (. (imageTypes.getVector) (add imageType)))
    (return imageTypes))
  (defn getVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.vector))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv newNode (document.createElement ImageActionScriptOutputData.TYPES))
    (setv size (self.vector.size))
    (for [index (range 0 size)]
      (setv imageType (self.vector.get index))
      (newNode.appendChild (ModDomHelper.createTextNode document ImageActionScriptOutputData.TYPE (imageType.getName))))
    (return newNode))
  (defn toString [self]
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "ImageTypes: ")
    (setv size (self.vector.size))
    (for [index (range 0 size)]
      (setv imageType (self.vector.get index))
      (stringBuffer.append (imageType.getName))
      (when (< index (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (stringBuffer.append ", ")))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.input.media.image.InputImageType import InputImageType
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

