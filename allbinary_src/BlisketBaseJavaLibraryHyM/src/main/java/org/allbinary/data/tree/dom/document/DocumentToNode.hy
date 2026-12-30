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
; package org.allbinary.data.tree.dom.document
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass DocumentToNode []
  (setv #^ str XMLROOT "<?xml version=\"1.0\" encoding=\"UTF-8\"?>")
  (setv #^ str XMLROOTSTART "<?xml")
  (setv #^ str XMLROOTEND "?>")
  (setv #^ str XMLJSPROOTSTART "<jsp:root")
  (setv #^ str XMLEND ">")
  (setv #^ str XMLJSPROOTENDSTART "</jsp:root")
  (defn __init__ [self]
    None)
  (defn [staticmethod] convertDocumentToNodeString [#^ str documentString]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (setv documentString (DocumentToNode.remove documentString DocumentToNode.XMLJSPROOTSTART DocumentToNode.XMLEND))
    (setv documentString (DocumentToNode.remove documentString DocumentToNode.XMLJSPROOTENDSTART DocumentToNode.XMLEND))
    (setv replaceXmlRoot (Replace DocumentToNode.XMLROOT (. (StringUtil.getInstance) EMPTY_STRING)))
    (return (replaceXmlRoot.all documentString)))
  (defn [staticmethod] removeXmlDefinitionFromDocumentString [#^ str documentString]
    (return (DocumentToNode.remove documentString DocumentToNode.XMLROOTSTART DocumentToNode.XMLROOTEND)))
  (defn [staticmethod] remove [#^ str documentString #^ str start #^ str end]
    (setv startIndex 0)
    (while (!= (setx startIndex (documentString.find start)) (- 1))
      (when (>= startIndex 0)
        (setv endIndex (java_index_of documentString end startIndex))
        (when (>= endIndex 0)
          (setv startString (java_substring documentString 0 startIndex))
          (setv resultString (java_substring documentString (if (and (<= (setx _jw (+ endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
          (return (+ (if (is-not startString None) startString "null") (if (is-not resultString None) resultString "null"))))))
    (return documentString)))

; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace

