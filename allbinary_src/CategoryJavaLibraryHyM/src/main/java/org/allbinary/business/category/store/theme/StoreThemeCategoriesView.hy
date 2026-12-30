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
; package org.allbinary.business.category.store.theme
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass StoreThemeCategoriesView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "categoryInterface" (vars self))
      (setv self.categoryInterface None))
    None)
  (defn __init__ [self #^ StoreThemeCategoryInterface categoryInterface]
    (__class__._init_fields self)
    (setv self.categoryInterface categoryInterface)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.category.store.theme.StoreThemeCategoryView [StoreThemeCategoryView])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (. (StoreThemeCategoryView self.categoryInterface) (toXmlNode document)))
    (setv childArray (. (self.categoryInterface.getChildNodes) (toArray)))
    (setv size (len childArray))
    (for [i (range 0 size)]
      (setv childCategoryInterface (get childArray i))
      (setv childCategoryNode (. (StoreThemeCategoriesView childCategoryInterface) (toXmlNode document)))
      (node.appendChild childCategoryNode))
    (return node)))

; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

