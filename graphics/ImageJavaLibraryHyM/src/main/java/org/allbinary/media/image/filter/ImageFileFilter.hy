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
; from javax.swing.filechooser.FileFilter import FileFilter
;TWB - replace with file visitor version
(defclass [java_inherited_overloads] ImageFileFilter [FileFilter]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn accept [self f]
    (import java.io.File [File])
    (when (java_predicate f "isDirectory")
      (return True))
    (setv s (f.getName))
    (setv i (s.rfind "."))
    (when (and (> i 0) (< i (- (len s) 1)))
      (setv ext (. (cut s (+ i 1) None None) (lower)))
      (when (or (java_equals ext "jpg") (java_equals ext "jpeg"))
        (return True)))
    (return False))
  (defn getDescription [self]
    (return "Accepts .jpg and .jpeg files")))

; from java.io.File import File

