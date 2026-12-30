; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.apache.xmlrpc
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.apache.xmlrpc.XmlRpcHandler [XmlRpcHandler])
(defclass NullXmlRpcHandler [XmlRpcHandler]
  (setv #^ NullXmlRpcHandler NULL_XML_RPC_HANDLER None)
  (defn execute [self #^ str method #^ BasicArrayList params]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (. (NullUtil.getInstance) NULL_OBJECT))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.NullUtil import NullUtil
(defn _NullXmlRpcHandler_NULL_XML_RPC_HANDLER []
  (return (NullXmlRpcHandler)))

(lazy_static NullXmlRpcHandler "NULL_XML_RPC_HANDLER" _NullXmlRpcHandler_NULL_XML_RPC_HANDLER)

