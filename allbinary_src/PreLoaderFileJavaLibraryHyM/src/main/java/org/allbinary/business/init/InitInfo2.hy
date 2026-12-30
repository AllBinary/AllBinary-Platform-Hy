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
; package org.allbinary.business.init
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InitInfo2 []
  (setv #^ InitInfo2 instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (setv self.directory (Directory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return InitInfo2.instance))
  (defn isTestHtmlPathValid [self #^ AbPath value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "create_j1_1" self.directory.create) self.directory.create) value)))
  (defn isMainPathValid [self #^ AbPath value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "create_j1_1" self.directory.create) self.directory.create) value))))

; from org.allbinary.logic.io.file.directory.Directory import Directory
; from org.allbinary.logic.io.path.AbPath import AbPath
(defn _InitInfo2_instance []
  (return (InitInfo2)))

(lazy_static InitInfo2 "instance" _InitInfo2_instance)

