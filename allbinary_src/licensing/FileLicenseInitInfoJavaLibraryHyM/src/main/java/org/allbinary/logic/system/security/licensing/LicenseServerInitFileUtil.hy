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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass LicenseServerInitFileUtil []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.file.SimpleFileUtil [SimpleFileUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.NULL_OUTPUT_STREAM (SimpleFileUtil.nullOutputStream))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self]
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.logic.io.file.FileFactory [FileFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (setv filePath (. (LicenseInitInfoUtil.getInstance) INITFILENAME))
      (. (LicenseInitInfoUtil.getInstance) (setFilePath (. (StringUtil.getInstance) EMPTY_STRING)))
      (if (. (FileFactory.getInstance) (isFile filePath))
        (self.logUtil.putF "Using Existing License File" self self.commonStrings.INIT)
        (self.write))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)))
    None)
  (defn write [self]
    (import java.io.InputStream [InputStream])
    (import java.io.OutputStream [OutputStream])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv fileOutputStream self.NULL_OUTPUT_STREAM)
    (try
      (setv resourceUtil (ResourceUtil.getInstance))
      (setv filePath (. (LicenseInitInfoUtil.getInstance) INITFILENAME))
      (setv inputStream (resourceUtil.getResourceAsStream filePath))
      (self.logUtil.putF "Writing Default License File" self self.commonStrings.INIT)
      (setv fileStreamFactory (FileStreamFactory.getInstance))
      (setv fileOutputStream (fileStreamFactory.getFileOutputStreamInstance (. (StringUtil.getInstance) EMPTY_STRING) filePath))
      (setv b 0)
      (setv index 0)
      (while True
        (setv b (inputStream.read))
        (when (= b (- 1))
          (break))
        ((if (= (. (type fileOutputStream) __name__) "OutputStream") (getattr fileOutputStream "write_j1_1" fileOutputStream.write) fileOutputStream.write) b)
        (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
      (self.logUtil.putF (+ "Wrote Bytes: " (str index)) self self.commonStrings.INIT)
      (fileOutputStream.flush)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT e))
      (finally
        (. (StreamUtil.getInstance) (close fileOutputStream))))
    None))

; from java.io.InputStream import InputStream
; from java.io.OutputStream import OutputStream
; from org.allbinary.business.init.LicenseInitInfoUtil import LicenseInitInfoUtil
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.FileStreamFactory import FileStreamFactory
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.FileFactory import FileFactory
; from org.allbinary.logic.io.file.SimpleFileUtil import SimpleFileUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings

