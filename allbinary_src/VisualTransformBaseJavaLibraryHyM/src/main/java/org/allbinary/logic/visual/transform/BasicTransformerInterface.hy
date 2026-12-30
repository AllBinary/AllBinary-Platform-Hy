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
; package org.allbinary.logic.visual.transform
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface [CompositeTransformInfoInterface])
; Java interface
(defclass [java_inherited_overloads] BasicTransformerInterface [CompositeTransformInfoInterface]
  (defn setInputStream [self #^ InputStream inputStream]
    (import java.io.InputStream [InputStream])
    (raise (NotImplementedError)))
  (defn setURIResolver [self #^ URIResolver uriResolver]
    (raise (NotImplementedError)))
  (defn getStreamSource [self]
    (raise (NotImplementedError)))
  (defn getInputStream [self]
    (import java.io.InputStream [InputStream])
    (raise (NotImplementedError)))
  (defn getURIResolver [self]
    (raise (NotImplementedError)))
  (defn translate [self #^ str xmlDocumentStr]
    (raise (NotImplementedError))))

; from java.io.InputStream import InputStream
; from javax.xml.transform.URIResolver import URIResolver
; from javax.xml.transform.stream.StreamSource import StreamSource

