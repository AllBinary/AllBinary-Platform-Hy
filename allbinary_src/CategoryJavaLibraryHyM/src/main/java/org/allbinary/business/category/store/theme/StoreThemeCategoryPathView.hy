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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.business.category.CategoryView [CategoryView])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass [java_inherited_overloads] StoreThemeCategoryPathView [#* (java_bases CategoryView DomNodeInterface)]
  (defn __init__ [self #^ StoreThemeCategoryInterface categoryInterface]
    (. (super) (__init__ categoryInterface))
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.theme.ThemeInterface [ThemeInterface])
    (import org.allbinary.logic.visual.theme.ThemePropertiesView [ThemePropertiesView])
    (import org.allbinary.logic.visual.theme.ThemeValidation [ThemeValidation])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (java_super_call (super) "toXmlNode" document))
    (setv storeThemeCategoryInterface (self.getCategoryInterface))
    (setv themeArray (. (storeThemeCategoryInterface.getThemes) (toArray)))
    (setv size (len themeArray))
    (for [i (range 0 size)]
      (setv themeValidation (get themeArray i))
      (setv domNodeInterface (ThemePropertiesView themeValidation))
      (node.appendChild (domNodeInterface.toXmlNode document)))
    (return node)))

; from org.allbinary.logic.visual.theme.ThemeInterface import ThemeInterface
; from org.allbinary.logic.visual.theme.ThemePropertiesView import ThemePropertiesView
; from org.allbinary.logic.visual.theme.ThemeValidation import ThemeValidation
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

