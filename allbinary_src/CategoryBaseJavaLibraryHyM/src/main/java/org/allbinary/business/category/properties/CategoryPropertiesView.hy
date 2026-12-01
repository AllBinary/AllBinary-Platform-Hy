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
; package org.allbinary.business.category.properties
(import __future__ [annotations])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass CategoryPropertiesView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "categoryPropertiesInterface" (vars self))
      (setv self.categoryPropertiesInterface None))
    None)
  (defn __init__ [self categoryPropertiesInterface]
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface categoryPropertiesInterface)
    None)
  (defn toXmlNode [self document]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Element [Element])
    (import org.w3c.dom.Node [Node])
    (setv categoryNode (document.createElement (. (CategoryData.getInstance) NAME)))
    (setv newCategoryNode categoryNode)
    (newCategoryNode.setAttribute (. (CategoryData.getInstance) LABEL) (self.categoryPropertiesInterface.getValue))
    (return categoryNode)))

; from org.allbinary.business.category.CategoryData import CategoryData
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Element import Element
; from org.w3c.dom.Node import Node

