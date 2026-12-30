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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from java.io.FileFilter import FileFilter
(defclass VisitorFileFilter [FileFilter]
  (defn _init_fields [self]
    (when (not-in "booleanVisitorInterface" (vars self))
      (setv self.booleanVisitorInterface None))
    None)
  (defn __init__ [self #^ VisitorInterface booleanVisitorInterface]
    (import org.allbinary.logic.util.visitor.VisitorInterface [VisitorInterface])
    (__class__._init_fields self)
    (setv self.booleanVisitorInterface booleanVisitorInterface)
    None)
  (defn accept_j1_1 [self #^ File file]
    (import java.io.File [File])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileWrapperUtil [FileWrapperUtil])
    (setv abFile (FileWrapperUtil.wrapFile file))
    (setv isFileAcceptable (self.booleanVisitorInterface.visit abFile))
    (return (or isFileAcceptable (java_predicate file "isDirectory"))))
  (defn accept_j1_2 [self #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (setv isFileAcceptable (self.booleanVisitorInterface.visit file))
    (return (or isFileAcceptable (java_predicate file "isDirectory"))))
  (defn accept [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "File")))))
      (return ((. (get __class__.__dict__ "accept_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "accept_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "accept_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (accept #* args)))))

; from java.io.File import File
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileWrapperUtil import FileWrapperUtil
; from org.allbinary.logic.util.visitor.VisitorInterface import VisitorInterface

