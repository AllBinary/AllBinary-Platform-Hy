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
; package org.allbinary.logic.io.file.filter
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BasicFileFilterUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [#^ str extension]
    (import org.allbinary.logic.io.file.filter.VisitorFileFilter [VisitorFileFilter])
    (import org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor [IncludeFileExtensionsBooleanFileVisitor])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (vector.add extension)
    (setv includeFileExtensionsBooleanFileVisitor (IncludeFileExtensionsBooleanFileVisitor vector))
    (return (VisitorFileFilter includeFileExtensionsBooleanFileVisitor))))

; from java.io.FileFilter import FileFilter
; from org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor import IncludeFileExtensionsBooleanFileVisitor
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

