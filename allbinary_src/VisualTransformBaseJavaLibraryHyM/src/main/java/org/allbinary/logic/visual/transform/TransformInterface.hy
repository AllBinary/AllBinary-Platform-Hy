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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface [DomDocumentMappingInterface])
(import org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface [CompositeTransformInfoInterface])
; Java interface
(defclass [java_inherited_overloads] TransformInterface [#* (java_bases DomDocumentMappingInterface CompositeTransformInfoInterface)]
  (defn getTypeId [self]
    (raise (NotImplementedError)))
  (defn setTransformDocumentInterface [self viewDocumentInterface]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (raise (NotImplementedError)))
  (defn getTransformDocumentInterface [self]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (raise (NotImplementedError)))
  (defn view [self]
    (raise (NotImplementedError))))

; from org.allbinary.logic.visual.transform.data.TransformDocumentInterface import TransformDocumentInterface

