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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DataOutputStreamFactory []
  (setv #^ DataOutputStreamFactory instance None)
  (defn [staticmethod] getInstance_j0 []
    (return DataOutputStreamFactory.instance))
  (defn getInstanceForAbFile [self #^ AbFile file]
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (setv idFileOutputStream (AbFileOutputStream.createFromAbFile file))
    (setv idOutData (AbDataOutputStream idFileOutputStream))
    (return idOutData))
  (defn getInstance_j2 [self #^ str filePath #^ str fileName]
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (setv fileStreamFactory (FileStreamFactory.getInstance))
    (setv fileOutputStream (fileStreamFactory.getFileOutputStreamInstance filePath fileName))
    (setv idOutData (AbDataOutputStream fileOutputStream))
    (return idOutData))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.logic.io.file.AbFile import AbFile
(defn _DataOutputStreamFactory_instance []
  (return (DataOutputStreamFactory)))

(lazy_static DataOutputStreamFactory "instance" _DataOutputStreamFactory_instance)

