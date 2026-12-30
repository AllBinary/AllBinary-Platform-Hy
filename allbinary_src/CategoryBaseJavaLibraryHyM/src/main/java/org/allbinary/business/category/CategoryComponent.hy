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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
(import org.allbinary.business.category.CategoryView [CategoryView])
(defclass [java_inherited_overloads] CategoryComponent [#* (java_bases CategoryView TransformInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "NO_TYPE" 0))
    None)
  (defn _init_fields [self]
    (setv self.NO_TYPE 0)
    None)
  (defn __init__ [self #^ CategoryInterface categoryInterface]
    (__class__._java_defaults self)
    (. (super) (__init__ categoryInterface))
    (__class__._init_fields self)
    None)
  (defn getTypeId [self]
    (return self.NO_TYPE))
  (defn getTransformDocumentInterface [self]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (return None))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return None))
  (defn setTransformDocumentInterface [self #^ TransformDocumentInterface viewDocumentInterface]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    None)
  (defn toXmlDoc [self]
    (import org.allbinary.business.category.CategoryView [CategoryView])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (setv document (DomDocumentHelper.create))
    (document.appendChild (. (CategoryView (self.getCategoryInterface)) (toXmlNode document)))
    (return document))
  (defn view [self]
    (return None)))

; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.logic.visual.transform.data.TransformDocumentInterface import TransformDocumentInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document

