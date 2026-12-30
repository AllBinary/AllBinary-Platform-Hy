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
; package org.allbinary.data.tree.dom
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BasicErrorNodeUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] get [#^ Document document #^ str errorText]
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.business.error.ErrorData [ErrorData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (try
      (setv node (document.createElement (. (ErrorData.getInstance) NAME)))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document (. (ErrorData.getInstance) TEXT) errorText))
      (return node)
      (except [e Exception]
        (raise (Exception "Error Node Creation Failure"))))
    None))

; from org.allbinary.business.error.ErrorData import ErrorData
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

