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
; package org.allbinary.logic.system.security.licensing.registration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RegistrationConfiguration []
  (setv #^ RegistrationConfiguration SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.registrationCode "No Registration Code")
    (setv self.NAME "registrationid")
    (setv self.FILE "Registration.dat")
    None)
  (defn __init__ [self]
    (import org.allbinary.logic.io.file.FileFactory [FileFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (try
      (if (. (FileFactory.getInstance) (isFile self.FILE))
        (self.read)
        (self.write))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    None)
  (defn [staticmethod] getInstance []
    (return RegistrationConfiguration.SINGLETON))
  (defn read [self]
    (import java.io.DataInputStream [DataInputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv fileInputStreamFactory (FileStreamFactory.getInstance))
    (setv fileInputStream (fileInputStreamFactory.getFileInputStreamInstance (. (StringUtil.getInstance) EMPTY_STRING) self.FILE))
    (setv dataInputStream (DataInputStream fileInputStream))
    (self.setRegistrationCode (dataInputStream.readUTF))
    (PreLogUtil.put (str (. (StringMaker) (append "Read Configuration: ") (append (str self)))) self "read")
    None)
  (defn write [self]
    (import java.io.OutputStream [OutputStream])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv dataOutputStream None)
    (try
      (self.logUtil.putF (str (. (StringMaker) (append "Write Configuration: ") (append (str self)))) self "write")
      (setv fileInputStreamFactory (FileStreamFactory.getInstance))
      (setv fileOutputStream (fileInputStreamFactory.getFileOutputStreamInstance (. (StringUtil.getInstance) EMPTY_STRING) self.FILE))
      (setv dataOutputStream (AbDataOutputStream fileOutputStream))
      (dataOutputStream.writeUTF (self.getRegistrationCode))
      (dataOutputStream.flush)
      (finally
        (. (StreamUtil.getInstance) (close dataOutputStream))))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append "Registration Code: ") (append (self.getRegistrationCode))))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn setRegistrationCode [self #^ str registrationCode]
    (setv self.registrationCode registrationCode)
    None)
  (defn getRegistrationCode [self]
    (return self.registrationCode)))

; from java.io.DataInputStream import DataInputStream
; from java.io.InputStream import InputStream
; from java.io.OutputStream import OutputStream
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.FileStreamFactory import FileStreamFactory
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.FileFactory import FileFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
(defn _RegistrationConfiguration_SINGLETON []
  (return (RegistrationConfiguration)))

(lazy_static RegistrationConfiguration "SINGLETON" _RegistrationConfiguration_SINGLETON)

