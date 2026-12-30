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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
; Java interface
(defclass [java_inherited_overloads] TransformInfoHttpInterface [TransformInfoInterface]
  (defn getWeblisketSession [self]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (raise (NotImplementedError)))
  (defn getPageContext [self]
    (raise (NotImplementedError)))
  (defn getPropertiesHashMap [self]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface import WeblisketSessionInterface

