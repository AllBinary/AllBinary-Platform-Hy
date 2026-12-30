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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PartnerIdentifierFileUtil []
  (setv #^ PartnerIdentifierFileUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.FILE_NAME "partner.txt")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PartnerIdentifierFileUtil.instance))
  (defn get [self]
    (import java.io.InputStream [InputStream])
    (import java.io.InputStreamReader [InputStreamReader])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv resourceUtil (ResourceUtil.getInstance))
      (setv inputStream (resourceUtil.getResourceAsStream self.FILE_NAME))
      (setv inputStreamReader (InputStreamReader inputStream))
      (setv chars (* ["\x00"] 30))
      (setv size (inputStreamReader.read chars))
      (setv partnerString (. (StringUtil.getInstance) EMPTY_STRING))
      (when (> size 0)
        (setv partnerString (. "" (join (cut chars 0 (+ 0 size) None)))))
      (inputStreamReader.close)
      (return partnerString)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET e)
        (return (. (StringUtil.getInstance) NULL_STRING))))
    None))

; from java.io.InputStream import InputStream
; from java.io.InputStreamReader import InputStreamReader
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _PartnerIdentifierFileUtil_instance []
  (return (PartnerIdentifierFileUtil)))

(lazy_static PartnerIdentifierFileUtil "instance" _PartnerIdentifierFileUtil_instance)

