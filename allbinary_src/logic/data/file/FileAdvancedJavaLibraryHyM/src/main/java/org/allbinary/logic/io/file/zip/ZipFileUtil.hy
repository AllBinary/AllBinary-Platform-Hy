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
; package org.allbinary.logic.io.file.zip
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ZipFileUtil []
  (setv #^ ZipFileUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ZipFileUtil.instance))
  (defn create [self #^ str outFilename #^ BasicArrayList fileBasicArrayList]
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv zipFile (AbFile.createAbFile outFilename))
      (when (zipFile.exists)
        (zipFile.delete))
      (zipFile.createNewFile)
      (setv outputStream (ZipOutputStream (AbFileOutputStream.createFromAbFile zipFile)))
      (setv streamUtil (StreamUtil.getInstance))
      (setv stringBuffer (StringMaker))
      (setv byteArray (* [0] 16384))
      (setv fileInputStream None)
      (setv size (fileBasicArrayList.size))
      (setv current 0)
      (for [i (range 0 size)]
        (setv file (fileBasicArrayList.get i))
        (cond
          (java_predicate file "isDirectory")
            None
          (java_predicate file "isFile")
            (do
              (stringBuffer.delete 0 (stringBuffer.length))
              (stringBuffer.appendint current)
              (stringBuffer.append " Creating Zip File Entry: ")
              (stringBuffer.append (file.getPath))
              (self.logUtil.putF (str stringBuffer) self "create()")
              (try
                (setv fileInputStream (AbFileInputStream.createFromAbFile file))
                (outputStream.putNextEntry (ZipEntry (file.getPath)))
                (streamUtil.get fileInputStream outputStream byteArray)
                (outputStream.closeEntry)
                (streamUtil.close fileInputStream)
                (except [e Exception]
                  (self.logUtil.putF (+ "Skipping File (Probably Local): " (if (is-not (setx _js (file.getPath)) None) _js "null")) self "create()")))))
        (setv current (if (!= current 2147483647) (+ current 1) (- 2147483648))))
      (streamUtil.close outputStream)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "create" e)))
    None)
  (defn unzip [self #^ str path #^ AbFile zipFile #^ str fileName]
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileUtil [FileUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv buffer (* [0] 16384))
    (setv inputStream None)
    (try
      (setv inputStream (ZipInputStream (AbFileInputStream.createFromAbFile zipFile)))
      (setv zipEntry None)
      (setv stringBuffer (StringMaker))
      (setv fileUtil (FileUtil.getInstance))
      (while (is-not (setx zipEntry (inputStream.getNextEntry)) None)
        (setv entryName (zipEntry.getName))
        (if (java_predicate zipEntry "isDirectory")
          None
          (do
            (setv entryFile (AbFile.createAbFile (+ (if (is-not path None) path "null") (if (is-not entryName None) entryName "null"))))
            (stringBuffer.delete 0 (stringBuffer.length))
            (stringBuffer.append "ZipEntry Name: ")
            (stringBuffer.append entryName)
            (stringBuffer.append " isFile: ")
            (stringBuffer.appendboolean (java_predicate entryFile "isFile"))
            (stringBuffer.append " isDirectory: ")
            (stringBuffer.appendboolean (java_predicate entryFile "isDirectory"))
            (stringBuffer.append " getParent: ")
            (stringBuffer.append (entryFile.getParent))
            (self.logUtil.putF (str stringBuffer) self "unzip")
            (setv dataOutputStream (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile entryFile)))
            (fileUtil.write inputStream dataOutputStream buffer)))
        (inputStream.closeEntry))
      (finally
        (. (StreamUtil.getInstance) (close inputStream))))
    None))

; from java.util.zip.ZipEntry import ZipEntry
; from java.util.zip.ZipInputStream import ZipInputStream
; from java.util.zip.ZipOutputStream import ZipOutputStream
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.AbFileInputStream import AbFileInputStream
; from org.allbinary.logic.io.AbFileOutputStream import AbFileOutputStream
; from org.allbinary.logic.io.DataOutputStreamFactory import DataOutputStreamFactory
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileUtil import FileUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _ZipFileUtil_instance []
  (return (ZipFileUtil)))

(lazy_static ZipFileUtil "instance" _ZipFileUtil_instance)

