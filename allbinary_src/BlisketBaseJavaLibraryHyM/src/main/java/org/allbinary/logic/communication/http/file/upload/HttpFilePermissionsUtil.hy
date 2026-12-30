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
; package org.allbinary.logic.communication.http.file.upload
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HttpFilePermissionsUtil []
  (setv #^ HttpFilePermissionsUtil instance None)
  (defn [staticmethod] getInstance []
    (return HttpFilePermissionsUtil.instance))
  (defn create [self #^ AbPath path]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv file (AbFile.createAbFileFromAbPath path))
    (when (not (java_predicate file "isFile"))
      (file.createNewFile))
    None))

; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.path.AbPath import AbPath
(defn _HttpFilePermissionsUtil_instance []
  (return (HttpFilePermissionsUtil)))

(lazy_static HttpFilePermissionsUtil "instance" _HttpFilePermissionsUtil_instance)

