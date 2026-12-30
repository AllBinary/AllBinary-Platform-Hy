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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.apache.commons.fileupload.FileItem [FileItem])
(defclass AbFileItem [FileItem]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "fieldName" (vars self))
      (setv self.fieldName None))
    (when (not-in "byteArray" (vars self))
      (setv self.byteArray None))
    None)
  (defn __init__ [self #^ str name #^ str fieldName #^ (get list int) byteArray]
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.fieldName fieldName)
    (setv self.byteArray byteArray)
    None)
  (defn getInputStream [self]
    (import java.io.InputStream [InputStream])
    (raise (OSError self.commonStrings.NOT_IMPLEMENTED)))
  (defn getContentType [self]
    (return None))
  (defn getName [self]
    (return self.name))
  (defn isInMemory [self]
    (return True))
  (defn getSize [self]
    (return (len self.byteArray)))
  (defn get [self]
    (return self.byteArray))
  (defn getString_j1 [self #^ str encoding]
    (import java.io.UnsupportedEncodingException [UnsupportedEncodingException])
    (return (java_new_string self.byteArray encoding)))
  (defn getString_j0 [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.apache.commons.fileupload.FileItemUtil [FileItemUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return (. (FileItemUtil.getInstance) (getString self.byteArray)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getString" e))
        (return (. (StringUtil.getInstance) EMPTY_STRING))))
    None)
  (defn getString [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getString_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getString #* args))))
  (defn write_j1_1 [self #^ File file]
    (import java.io.File [File])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn write_j1_2 [self #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn write [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "File")))))
      (return ((. (get __class__.__dict__ "write_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "write_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "write_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (write #* args))))
  (defn delete [self]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED "delete()")
    None)
  (defn getFieldName [self]
    (return self.fieldName))
  (defn setFieldName [self #^ str name]
    (setv self.fieldName name)
    None)
  (defn isFormField [self]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (if (. (StringValidationUtil.getInstance) (isEmpty self.fieldName))
      (return False)
      (return True))
    None)
  (defn setFormField [self #^ bool state]
    None)
  (defn getOutputStream [self]
    (import java.io.OutputStream [OutputStream])
    (raise (OSError self.commonStrings.NOT_IMPLEMENTED)))
  (defn getHeaders [self]
    (import org.apache.commons.fileupload.FileItemHeaders [FileItemHeaders])
    (raise (RuntimeError self.commonStrings.NOT_IMPLEMENTED)))
  (defn setHeaders [self #^ FileItemHeaders fih]
    (import org.apache.commons.fileupload.FileItemHeaders [FileItemHeaders])
    (raise (RuntimeError self.commonStrings.NOT_IMPLEMENTED))))

; from java.io.File import File
; from java.io.IOException import IOException
; from java.io.InputStream import InputStream
; from java.io.OutputStream import OutputStream
; from java.io.UnsupportedEncodingException import UnsupportedEncodingException
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.apache.commons.fileupload.FileItemHeaders import FileItemHeaders
; from org.apache.commons.fileupload.FileItemUtil import FileItemUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

