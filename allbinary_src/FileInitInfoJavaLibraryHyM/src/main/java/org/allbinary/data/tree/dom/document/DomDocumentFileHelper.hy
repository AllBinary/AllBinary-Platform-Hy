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
; package org.allbinary.data.tree.dom.document
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass DomDocumentFileHelper []
  (defn __init__ [self]
    None)
  (defn [staticmethod] createDocument [#^ AbFile xmlFile]
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.w3c.dom.Document [Document])
    (try
      (return ((getattr DomDocumentHelper "create_j1_1" DomDocumentHelper.create) (AbFileInputStream.createFromAbFile xmlFile)))
      (except [e Exception]
        (raise e)))
    None)
  (defn [staticmethod] save [#^ AbFile file #^ Document document]
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.w3c.dom.Document [Document])
    (setv dataOutputStream None)
    (try
      (setv copyTransformerFactory (TransformerFactory.newInstance))
      (setv copyTransformer (copyTransformerFactory.newTransformer))
      (setv domSource (DOMSource document))
      (when (java_predicate file "isFile")
        (file.delete))
      (file.createNewFile)
      (setv dataOutputStream (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile file)))
      (setv streamResult (StreamResult dataOutputStream))
      (copyTransformer.transform domSource streamResult)
      (dataOutputStream.flush)
      (except [e Exception]
        (raise e))
      (finally
        (. (StreamUtil.getInstance) (close dataOutputStream))))
    None))

; from javax.xml.transform.Transformer import Transformer
; from javax.xml.transform.TransformerFactory import TransformerFactory
; from javax.xml.transform.dom.DOMSource import DOMSource
; from javax.xml.transform.stream.StreamResult import StreamResult
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.AbFileInputStream import AbFileInputStream
; from org.allbinary.logic.io.DataOutputStreamFactory import DataOutputStreamFactory
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.w3c.dom.Document import Document

