; Generated Code Do Not Modify
; package org.apache.commons.fileupload
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FileItemUtil []
  (setv #^ FileItemUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.DEFAULT_CHARSET "ISO-8859-1")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return FileItemUtil.instance))
  (defn getString_j1_1 [self #^ (get list int) byteArray]
    (return (java_new_string byteArray self.DEFAULT_CHARSET)))
  (defn getString_j1_2 [self #^ FileItemStream fileItem]
    (return (str (self.getBytes fileItem) self.DEFAULT_CHARSET)))
  (defn getString [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (and (isinstance (get args 0) list) (or (= (len (get args 0)) 0) (not (isinstance (get (get args 0) 0) #(str float)))))))
      (return ((. (get __class__.__dict__ "getString_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getString_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getString_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getString #* args))))
  (defn getBytes [self #^ FileItemStream fileItem]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv streamUtil (StreamUtil.getInstance))
    (setv inputStream None)
    (setv outputStream None)
    (try
      (setv inputStream (fileItem.openStream))
      (setv outputStream (ByteArrayOutputStream))
      (if (java_predicate fileItem "isFormField")
        (self.logUtil.putF (+ "FileItemStream FieldName: " (if (is-not (setx _js (fileItem.getFieldName)) None) _js "null")) self "write()")
        (do
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Uploaded File FieldName: ")
          (stringBuffer.append (fileItem.getFieldName))
          (stringBuffer.append " name = ")
          (stringBuffer.append (fileItem.getName))
          (self.logUtil.putF (str stringBuffer) self "write()")))
      (setv outputStream (streamUtil.get inputStream outputStream (* [0] 16384)))
      (return (outputStream.toByteArray))
      (finally
        (streamUtil.close outputStream)
        (streamUtil.close inputStream)))
    None)
  (defn write [self #^ FileItem fileItem #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (fileItem.write (AbFileNativeUtil.get file))
    None))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.InputStream import InputStream
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.AbFileNativeUtil import AbFileNativeUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _FileItemUtil_instance []
  (return (FileItemUtil)))

(lazy_static FileItemUtil "instance" _FileItemUtil_instance)

