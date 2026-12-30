; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TrackedStrings []
  (setv #^ TrackedStrings instance None)
  (defn _init_fields [self]
    (setv self.TARGET_PATH_WINDOWS "\\target\\")
    (setv self.TARGET_PATH_UNIX "/target/")
    (setv self.HTML_TEMP "HTMLTemp")
    (setv self.APPLICATION "Application")
    (setv self.APP "\\app")
    (setv self.GIT_COMMAND "git")
    (setv self.CHANGE_DIRECTORY_OPTION "-C")
    (setv self.LIST_FILES_COMMAND "ls-files")
    (setv self.ERROR_UNMATCH_OPTION "--error-unmatch")
    (setv self.PATHSPEC_SEPARATOR "--")
    (setv self.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE "-z")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return TrackedStrings.instance)))

(defn _TrackedStrings_instance []
  (return (TrackedStrings)))

(lazy_static TrackedStrings "instance" _TrackedStrings_instance)

