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
; package org.allbinary.media.image.filter
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
; from javax.swing.filechooser.FileFilter import FileFilter
;TWB - replace with file visitor version
(defclass [java_inherited_overloads] ImageFileFilter [FileFilter]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn accept [self #^ File f]
    (import java.io.File [File])
    (when (java_predicate f "isDirectory")
      (return True))
    (setv s (f.getName))
    (setv i (s.rfind "."))
    (when (and (> i 0) (< i (if (and (<= (setx _jw (- (len s) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (setv ext (. (java_substring s (if (and (<= (setx _jw (+ i 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (lower)))
      (when (or (java_equals ext "jpg") (java_equals ext "jpeg"))
        (return True)))
    (return False))
  (defn getDescription [self]
    (return "Accepts .jpg and .jpeg files")))

; from java.io.File import File

