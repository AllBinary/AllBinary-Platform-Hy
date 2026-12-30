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
; package org.allbinary.logic.control.search
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass SearchParams []
  (defn _init_fields [self]
    (when (not-in "columnsAndSearchValues" (vars self))
      (setv self.columnsAndSearchValues None))
    (when (not-in "order" (vars self))
      (setv self.order None))
    (when (not-in "sortBy" (vars self))
      (setv self.sortBy None))
    (when (not-in "listLength" (vars self))
      (setv self.listLength None))
    (when (not-in "startPage" (vars self))
      (setv self.startPage None))
    (when (not-in "endPage" (vars self))
      (setv self.endPage None))
    None)
  (defn __init__ [self #^ HttpServletRequest request]
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (__class__._init_fields self)
    (setv self.columnsAndSearchValues (. (StdUtil.getInstance) (createHashMap)))
    (self.setLength (request.getParameter SearchData.LENGTH))
    (self.setOrder (request.getParameter SearchData.ORDER))
    (setv page (request.getParameter SearchData.PAGE))
    (self.setStartPage page)
    (self.setEndPage page)
    (self.setSortBy (request.getParameter SearchData.SORTBY))
    (setv index 0)
    (setv columnName (request.getParameter (+ (if (is-not SearchData.COLUMNNAME None) SearchData.COLUMNNAME "null") "[0]")))
    (setv columnValue (request.getParameter (+ (if (is-not SearchData.COLUMNVALUE None) SearchData.COLUMNVALUE "null") "[0]")))
    (while (is-not columnName None)
      (self.add columnName columnValue)
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648)))
      (setv columnName (request.getParameter (+ (if (is-not SearchData.COLUMNNAME None) SearchData.COLUMNNAME "null") "[" (str index) "]")))
      (setv columnValue (request.getParameter (+ (if (is-not SearchData.COLUMNVALUE None) SearchData.COLUMNVALUE "null") "[" (str index) "]"))))
    None)
  (defn add [self #^ str column #^ str value]
    (self.columnsAndSearchValues.put column value)
    None)
  (defn setOrder [self #^ str value]
    (setv self.order value)
    None)
  (defn setSortBy [self #^ str value]
    (setv self.sortBy value)
    None)
  (defn setLength [self #^ str value]
    (setv self.listLength value)
    None)
  (defn setStartPage [self #^ str value]
    (setv self.startPage value)
    None)
  (defn setEndPage [self #^ str value]
    (setv self.endPage value)
    None)
  (defn get [self]
    (import java.util.HashMap [HashMap])
    (return self.columnsAndSearchValues))
  (defn getOrder [self]
    (return self.order))
  (defn getSortBy [self]
    (return self.sortBy))
  (defn getLength [self]
    (return self.listLength))
  (defn getLengthInt [self]
    (if (is-not self.listLength None)
      (return (int self.listLength))
      (return (int 0)))
    None)
  (defn getStartPage [self]
    (return self.startPage))
  (defn getEndPage [self]
    (return self.endPage))
  (defn getStartPageInt [self]
    (if (is-not self.startPage None)
      (return (int self.startPage))
      (return (int 0)))
    None)
  (defn getEndPageInt [self]
    (if (is-not self.endPage None)
      (return (int self.endPage))
      (return (int 0)))
    None)
  (defn getParamsNode [self #^ Document document]
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv paramsNode ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document SearchData.PARAMS SearchData.PARAMS))
    (paramsNode.appendChild (self.getFieldsNode document))
    (paramsNode.appendChild (self.getOrderNode document))
    (paramsNode.appendChild (self.getSortByNode document))
    (paramsNode.appendChild (self.getLengthNode document))
    (return paramsNode))
  (defn getFieldsNode [self #^ Document document]
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import java.util.Set [Set])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.data.tree.dom.ToDomHelper [ToDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv fieldsNode ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document SearchData.FIELDS (str (int (self.columnsAndSearchValues.size)))))
    (setv set (self.columnsAndSearchValues.keySet))
    (setv searchValueArray (set.toArray))
    (setv size (len searchValueArray))
    (for [index (range 0 size)]
      (setv key (get searchValueArray index))
      (setv searchValue (self.columnsAndSearchValues.get key))
      (fieldsNode.appendChild ((getattr ModDomHelper "createNameValueNodes_j4_1" ModDomHelper.createNameValueNodes) document SearchData.FIELD key (ToDomHelper.convertNull searchValue))))
    (return fieldsNode))
  (defn getOrderNode [self #^ Document document]
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.data.tree.dom.ToDomHelper [ToDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document SearchData.ORDER (ToDomHelper.convertNull (self.getOrder)))))
  (defn getSortByNode [self #^ Document document]
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.data.tree.dom.ToDomHelper [ToDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document SearchData.SORTBY (ToDomHelper.convertNull (self.getSortBy)))))
  (defn getLengthNode [self #^ Document document]
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.data.tree.dom.ToDomHelper [ToDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document SearchData.LENGTH (ToDomHelper.convertNull (self.getLength))))))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.data.tree.dom.ToDomHelper import ToDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

