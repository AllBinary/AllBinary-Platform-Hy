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
; Java interface
(defclass AbFileInterface []
  (defn canRead [self]
    (raise (NotImplementedError)))
  (defn canWrite [self]
    (raise (NotImplementedError)))
  (defn createNewFile [self]
    (raise (NotImplementedError)))
  (defn delete [self]
    (raise (NotImplementedError)))
  (defn deleteOnExit [self]
    (raise (NotImplementedError)))
  (defn exists [self]
    (raise (NotImplementedError)))
  (defn getAbsolutePath [self]
    (raise (NotImplementedError)))
  (defn getCanonicalPath [self]
    (raise (NotImplementedError)))
  (defn getParent [self]
    (raise (NotImplementedError)))
  (defn getPath [self]
    (raise (NotImplementedError)))
  (defn isAbsolute [self]
    (raise (NotImplementedError)))
  (defn isDirectory [self]
    (raise (NotImplementedError)))
  (defn isFile [self]
    (raise (NotImplementedError)))
  (defn isHidden [self]
    (raise (NotImplementedError)))
  (defn lastModified [self]
    (raise (NotImplementedError)))
  (defn length [self]
    (raise (NotImplementedError)))
  (defn list_ [self]
    (raise (NotImplementedError)))
  (defn listWithFilter [self #^ FilenameFilter filter]
    (import java.io.FilenameFilter [FilenameFilter])
    (raise (NotImplementedError)))
  (defn mkdir [self]
    (raise (NotImplementedError)))
  (defn mkdirs [self]
    (raise (NotImplementedError)))
  (defn setLastModified [self #^ long time]
    (raise (NotImplementedError)))
  (defn setReadOnly [self]
    (raise (NotImplementedError)))
  (defn toString [self]
    (raise (NotImplementedError)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn toURI [self]
    (raise (NotImplementedError))))

; from java.io.FilenameFilter import FilenameFilter
; from java.io.IOException import IOException
; from java.net.URI import URI
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.net.URI [URI])

