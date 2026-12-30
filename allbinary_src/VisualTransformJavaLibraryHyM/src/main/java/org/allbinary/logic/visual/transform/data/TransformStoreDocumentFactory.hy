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
; package org.allbinary.logic.visual.transform.data
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass TransformStoreDocumentFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance_j2 [#^ PageContext pageContext #^ WeblisketSession weblisketSession]
    (import org.allbinary.logic.visual.transform.data.TransformStoreDocument [TransformStoreDocument])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (return (TransformStoreDocument pageContext weblisketSession)))
  (defn [staticmethod] getInstance_j1 [#^ SearchRequest searchRequest]
    (import org.allbinary.logic.visual.transform.data.TransformStoreDocument [TransformStoreDocument])
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (return (TransformStoreDocument searchRequest)))
  (defn [staticmethod] getInstance [#* args]
    (return ((getattr TransformStoreDocumentFactory (+ "getInstance_j" (str (len args)))) #* args))))

; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest

