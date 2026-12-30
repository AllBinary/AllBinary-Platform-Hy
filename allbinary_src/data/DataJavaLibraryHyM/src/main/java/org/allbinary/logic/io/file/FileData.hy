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
; package org.allbinary.logic.io.file
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FileData []
  (setv #^ FileData instance None)
  (defn _init_fields [self]
    (setv self.NAME "FILE_NAME")
    (setv self.ISFILE "FILE_ISFILE")
    (setv self.ISDIRECTORY "FILE_ISDIRECTORY")
    (setv self.ISHIDDEN "FILE_ISHIDDEN")
    (setv self.ISABSOLUTE "FILE_ISABSOLUTE")
    (setv self.ROOT_NAME "FILE_ROOT_NAME")
    (setv self.PATH "FILE_PATH")
    (setv self.ABSOLUTE_PATH "FILE_ABSOLUTE_PATH")
    (setv self.CANONICAL_PATH "FILE_CANONICAL_PATH")
    (setv self.PARENT "FILE_PARENT")
    (setv self.MINLEN 1)
    (setv self.MAXLEN 120)
    (setv self.MAXIMAGEFILESIZE 1048576)
    (setv self.MINIMAGEFILESIZE 32)
    (setv self.MAXDOWNLOADABLEFILESIZE (* 1048576 20))
    (setv self.MINDOWNLOADABLEFILESIZE 1)
    None)
  (defn [staticmethod] getInstance []
    (return FileData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _FileData_instance []
  (return (FileData)))

(lazy_static FileData "instance" _FileData_instance)

