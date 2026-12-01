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
; package org.allbinary.logic.control.validate
; Java interface
(import __future__ [annotations])
(defclass ValidationInterface []
  (defn isValid [self]
    (raise (NotImplementedError)))
  (defn toValidationInfoNode [self document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (raise (NotImplementedError)))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (raise (NotImplementedError)))
  (defn validationInfo [self]
    (raise (NotImplementedError))))

; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

