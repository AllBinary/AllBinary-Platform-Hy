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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbFileUploadFactory []
  (setv #^ AbFileUploadFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return AbFileUploadFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getFileItemStreamList [self #^ HttpServletRequest httpServletRequest]
    (import org.allbinary.logic.communication.http.file.upload.AbFileUpload [AbFileUpload])
    (import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil [HttpFileUploadUtil])
    (import org.allbinary.logic.communication.http.file.upload.AbFileItem [AbFileItem])
    (import java.util.ArrayList [ArrayList])
    (import java.util.List [List])
    (import org.allbinary.logic.communication.http.AbFileItemFactory [AbFileItemFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.apache.commons.fileupload.FileItemIterator [FileItemIterator])
    (import org.apache.commons.fileupload.FileItemStream [FileItemStream])
    (import org.apache.commons.fileupload.FileItemUtil [FileItemUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv fileUpload (AbFileUpload (AbFileItemFactory)))
      (setv iterator ((getattr fileUpload "getItemIterator_jsig_HttpServletRequest" fileUpload.getItemIterator) httpServletRequest))
      (setv items (ArrayList))
      (while (java_predicate iterator "hasNext")
        (setv fileItemStream (iterator.next))
        ((getattr HttpFileUploadUtil "log_j1_1" HttpFileUploadUtil.log) fileItemStream)
        (setv fileItem (AbFileItem (fileItemStream.getName) (fileItemStream.getFieldName) (. (FileItemUtil.getInstance) (getBytes fileItemStream))))
        (items.add fileItem))
      (return items)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self "get()" e))
        (raise e)))
    None)
  (defn getFileItemList [self #^ HttpServletRequest httpServletRequest]
    (import org.allbinary.logic.communication.http.file.upload.AbFileUpload [AbFileUpload])
    (import java.util.List [List])
    (import org.allbinary.logic.communication.http.AbFileItemFactory [AbFileItemFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv abFileUpload (AbFileUpload (AbFileItemFactory)))
      (return ((if (= (. (type abFileUpload) __name__) "AbFileUpload") (getattr abFileUpload "parseRequest_j1_1" abFileUpload.parseRequest) abFileUpload.parseRequest) httpServletRequest))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPERROR))
          (self.logUtil.put commonStrings.EXCEPTION self "get()" e))
        (raise e)))
    None))

; from java.util.ArrayList import ArrayList
; from java.util.List import List
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.logic.communication.http.AbFileItemFactory import AbFileItemFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.apache.commons.fileupload.FileItemIterator import FileItemIterator
; from org.apache.commons.fileupload.FileItemStream import FileItemStream
; from org.apache.commons.fileupload.FileItemUtil import FileItemUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _AbFileUploadFactory_instance []
  (return (AbFileUploadFactory)))

(lazy_static AbFileUploadFactory "instance" _AbFileUploadFactory_instance)

