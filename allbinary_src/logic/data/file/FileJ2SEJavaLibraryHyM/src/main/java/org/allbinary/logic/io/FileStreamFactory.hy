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
(defclass FileStreamFactory []
  (setv #^ object SINGLETON None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is FileStreamFactory.SINGLETON (. (NullUtil.getInstance) NULL_OBJECT))
      (setv FileStreamFactory.SINGLETON (FileStreamFactory)))
    (return FileStreamFactory.SINGLETON))
  (defn __init__ [self]
    None)
  (defn getFileInputStreamInstance [self #^ str path #^ str fileName]
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv FILEABPATH (AbPath path fileName))
    (setv file (AbFile.createAbFileFromAbPath FILEABPATH))
    (return (AbFileInputStream.createFromAbFile file)))
  (defn getFileOutputStreamInstance [self #^ str path #^ str fileName]
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv FILEABPATH (AbPath path fileName))
    (setv file (AbFile.createAbFileFromAbPath FILEABPATH))
    (when (file.exists)
      (file.delete)
      (file.createNewFile))
    (return (AbFileOutputStream.createFromAbFile file)))
  (defn delete [self #^ str path #^ str fileName]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv FILEABPATH (AbPath path fileName))
    (setv file (AbFile.createAbFileFromAbPath FILEABPATH))
    (file.delete)
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.path.AbPath import AbPath
(defn _FileStreamFactory_SINGLETON []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static FileStreamFactory "SINGLETON" _FileStreamFactory_SINGLETON)

