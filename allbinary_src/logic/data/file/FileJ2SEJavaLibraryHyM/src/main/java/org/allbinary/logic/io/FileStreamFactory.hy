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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FileStreamFactory []
  (setv #^ object SINGLETON None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (= FileStreamFactory.SINGLETON (. (NullUtil.getInstance) NULL_OBJECT))
      (setv FileStreamFactory.SINGLETON (FileStreamFactory)))
    (return FileStreamFactory.SINGLETON))
  (defn __init__ [self]
    None)
  (defn getFileInputStreamInstance [self path fileName]
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv FILEABPATH (AbPath path fileName))
    (setv file (AbFile.createAbFileFromAbPath FILEABPATH))
    (return (AbFileInputStream.createFromAbFile file)))
  (defn getFileOutputStreamInstance [self path fileName]
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv FILEABPATH (AbPath path fileName))
    (setv file (AbFile.createAbFileFromAbPath FILEABPATH))
    (when (file.exists)
      (file.delete)
      (file.createNewFile))
    (return (AbFileOutputStream.createFromAbFile file)))
  (defn delete [self path fileName]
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

