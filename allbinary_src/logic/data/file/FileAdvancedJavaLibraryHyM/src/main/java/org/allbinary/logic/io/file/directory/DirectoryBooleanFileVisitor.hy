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
; package org.allbinary.logic.io.file.directory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.visitor.VisitorInterface [VisitorInterface])
(defclass DirectoryBooleanFileVisitor [VisitorInterface]
  (defn __init__ [self]
    None)
  (defn visit_j1_1 [self #^ object anyType]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return ((if (= (. (type self) __name__) "DirectoryBooleanFileVisitor") (getattr self "visit_j1_2" self.visit) self.visit) anyType)))
  (defn visit_j1_2 [self #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (when (java_predicate file "isDirectory")
      (return True))
    (return False))
  (defn visit [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFile")))))
      (return ((. (get __class__.__dict__ "visit_j1_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "visit_j1_1") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "visit_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (visit #* args)))))

; from org.allbinary.logic.io.file.AbFile import AbFile

