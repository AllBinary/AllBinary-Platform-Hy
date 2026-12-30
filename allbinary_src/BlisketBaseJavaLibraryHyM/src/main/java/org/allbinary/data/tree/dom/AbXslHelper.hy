;
; AllBinary Open License Version 1
; Copyright (c) 2022 AllBinary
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
; package org.allbinary.data.tree.dom
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbXslHelper []
  (setv #^ AbXslHelper instance None)
  (defn [staticmethod] getInstance []
    (return AbXslHelper.instance))
  (defn translate_j2_1 [self #^ AbFile xslFile #^ AbFile xmlFile]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return ((if (= (. (type self) __name__) "AbXslHelper") (getattr self "translate_j2_3" self.translate) self.translate) (xslFile.getAbsolutePath) (xmlFile.getAbsolutePath))))
  (defn translate_j2_2 [self #^ AbPath xslPath #^ AbPath xmlPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return ((if (= (. (type self) __name__) "AbXslHelper") (getattr self "translate_j2_3" self.translate) self.translate) (xslPath.getPath) (xmlPath.getPath))))
  (defn translate_j2_3 [self #^ str xsltFilePath #^ str xmlFilePath]
    (import org.allbinary.data.tree.dom.XslHelper [XslHelper])
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (try
      (setv outputStream (ByteArrayOutputStream))
      (return (str (. (XslHelper.getInstance) (translate (StreamSource xsltFilePath) (StreamSource xmlFilePath) (StreamResult outputStream)))))
      (except [e Exception]
        (raise e)))
    None)
  (defn translate [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFile")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbFile")))))
      (return ((. (get __class__.__dict__ "translate_j2_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbPath")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbPath")))))
      (return ((. (get __class__.__dict__ "translate_j2_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "translate_j2_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "translate_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (translate #* args)))))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from javax.xml.transform.stream.StreamResult import StreamResult
; from javax.xml.transform.stream.StreamSource import StreamSource
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.path.AbPath import AbPath
(defn _AbXslHelper_instance []
  (return (AbXslHelper)))

(lazy_static AbXslHelper "instance" _AbXslHelper_instance)

