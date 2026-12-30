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
; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass LogoImageFileUtil []
  (defn _init_fields [self]
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (setv self.directory (Directory.getInstance))
    (when (not-in "fileName" (vars self))
      (setv self.fileName None))
    (when (not-in "imageFileAbPath" (vars self))
      (setv self.imageFileAbPath None))
    None)
  (defn __init__ [self #^ AbPath imageAbPath #^ str imageFile]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (__class__._init_fields self)
    (setv self.fileName imageFile)
    (setv self.imageFileAbPath imageAbPath)
    None)
  (defn saveFiles [self #^ FileItem fileItem]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileUtil [FileUtil])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (when (is self.fileName None)
      (raise (Exception "Image File Name Was Null")))
    (when (not ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "create_j1_1" self.directory.create) self.directory.create) self.imageFileAbPath))
      (raise (Exception "Unable to save file to non creatable directory")))
    (setv originalImageFile (AbFile.createAbFile (+ (if (is-not (setx _js (str self.imageFileAbPath)) None) _js "null") (if (is-not self.fileName None) self.fileName "null"))))
    (originalImageFile.createNewFile)
    (. (FileUtil.getInstance) (write (ByteArrayInputStream (fileItem.get)) originalImageFile))
    None))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileUtil import FileUtil
; from org.allbinary.logic.io.file.directory.Directory import Directory
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.apache.commons.fileupload.FileItem import FileItem

