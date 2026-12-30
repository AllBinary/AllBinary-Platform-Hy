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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.apache.commons.fileupload.FileUpload [FileUpload])
(defclass [java_inherited_overloads] AbFileUpload [FileUpload]
  (defn __init__ [self #^ FileItemFactory fileItemFactory]
    (import org.apache.commons.fileupload.FileItemFactory [FileItemFactory])
    (. (super) (__init__ fileItemFactory))
    None)
  (defn getItemIterator [self #^ HttpServletRequest request]
    (import org.apache.commons.fileupload.FileItemIterator [FileItemIterator])
    (import org.apache.commons.fileupload.FileUploadException [FileUploadException])
    (import org.apache.commons.fileupload.servlet.ServletRequestContext [ServletRequestContext])
    (return (java_super_call (super) "getItemIterator" (ServletRequestContext request)))))

; from java.io.IOException import IOException
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.apache.commons.fileupload.FileItemFactory import FileItemFactory
; from org.apache.commons.fileupload.FileItemIterator import FileItemIterator
; from org.apache.commons.fileupload.FileUploadException import FileUploadException
; from org.apache.commons.fileupload.servlet.ServletRequestContext import ServletRequestContext

