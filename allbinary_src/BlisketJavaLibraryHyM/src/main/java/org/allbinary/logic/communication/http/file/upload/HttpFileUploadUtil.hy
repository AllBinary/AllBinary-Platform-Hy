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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HttpFileUploadUtil []
  (setv #^ HttpFileUploadUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return HttpFileUploadUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn isValid [self #^ object anyType]
    (import org.allbinary.logic.java.anyType.clazz.ClassUtil [ClassUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (when (and (is-not anyType None) (not (isinstance anyType str)))
      (if (isinstance anyType FileItem)
        (return True)
        (raise (Exception (+ "Object Not Instance Of FileItem but is: " (java_str (ClassUtil.viewAll anyType (. (CommonSeps.getInstance) NEW_LINE))))))))
    (return False))
  (defn [staticmethod] log_j1_1 [#^ FileItemStream fileItem]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.apache.commons.fileupload.FileItemStream [FileItemStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (setv stringBuffer (StringMaker))
    (setv commonSeps (CommonSeps.getInstance))
    (stringBuffer.append "FileItem Log:")
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append "Content Type:")
    (stringBuffer.append (fileItem.getContentType))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append "Field Name:")
    (stringBuffer.append (fileItem.getFieldName))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append "Name:")
    (stringBuffer.append (fileItem.getName))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append "Size:")
    (stringBuffer.append " Not Calculated Yet")
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTP))
      (logUtil.putF (str stringBuffer) (HttpFileUploadUtil.getInstance) "log()"))
    None)
  (defn [staticmethod] log_j1_2 [#^ FileItem fileItem]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (setv stringBuffer (StringMaker))
    (setv commonSeps (CommonSeps.getInstance))
    (stringBuffer.append "FileItem Log:")
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append "Content Type:")
    (stringBuffer.append (fileItem.getContentType))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append "Field Name:")
    (stringBuffer.append (fileItem.getFieldName))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append "Name:")
    (stringBuffer.append (fileItem.getName))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append "Size:")
    (stringBuffer.appendlong (int (fileItem.getSize)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (logUtil.putF (str stringBuffer) (HttpFileUploadUtil.getInstance) "log()"))
    None)
  (defn [staticmethod] log [#* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "FileItemStream")))))
      (return (HttpFileUploadUtil.log_j1_1 #* args)))
    (when (= (len args) 1)
      (return (HttpFileUploadUtil.log_j1_2 #* args)))
    (return ((getattr HttpFileUploadUtil (+ "log_j" (str (len args)))) #* args))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.anyType.clazz.ClassUtil import ClassUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.apache.commons.fileupload.FileItem import FileItem
; from org.apache.commons.fileupload.FileItemStream import FileItemStream
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _HttpFileUploadUtil_instance []
  (return (HttpFileUploadUtil)))

(lazy_static HttpFileUploadUtil "instance" _HttpFileUploadUtil_instance)

