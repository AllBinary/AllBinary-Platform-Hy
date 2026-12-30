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
; package org.allbinary.logic.string
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass SpecialCharacterUtil []
  (defn [staticmethod] getHashMap []
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.math.MathData [MathData])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv commonPhoneStrings (CommonPhoneStrings.getInstance))
    (setv stringUtil (StringUtil.getInstance))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put "!" stringUtil.EMPTY_STRING)
    (hashMap.put "@" stringUtil.EMPTY_STRING)
    (hashMap.put commonPhoneStrings.POUND stringUtil.EMPTY_STRING)
    (hashMap.put "$" stringUtil.EMPTY_STRING)
    (hashMap.put "%" stringUtil.EMPTY_STRING)
    (hashMap.put "^" stringUtil.EMPTY_STRING)
    (hashMap.put commonSeps.AMPERSAND stringUtil.EMPTY_STRING)
    (hashMap.put commonPhoneStrings.STAR stringUtil.EMPTY_STRING)
    (hashMap.put commonSeps.PARENTHESIS_OPEN stringUtil.EMPTY_STRING)
    (hashMap.put commonSeps.PARENTHESIS_CLOSE stringUtil.EMPTY_STRING)
    (hashMap.put commonSeps.DASH stringUtil.EMPTY_STRING)
    (hashMap.put commonSeps.UNDERSCORE stringUtil.EMPTY_STRING)
    (hashMap.put (. (MathData.getInstance) PLUS) stringUtil.EMPTY_STRING)
    (hashMap.put commonSeps.EQUALS stringUtil.EMPTY_STRING)
    (hashMap.put "\\" stringUtil.EMPTY_STRING)
    (hashMap.put "|" stringUtil.EMPTY_STRING)
    (hashMap.put (. (AbPathData.getInstance) EXTENSION_SEP) stringUtil.EMPTY_STRING)
    (hashMap.put "," stringUtil.EMPTY_STRING)
    (hashMap.put "<" stringUtil.EMPTY_STRING)
    (hashMap.put ">" stringUtil.EMPTY_STRING)
    (hashMap.put "?" stringUtil.EMPTY_STRING)
    (hashMap.put (. (AbPathData.getInstance) SEPARATOR) stringUtil.EMPTY_STRING)
    (hashMap.put "~" stringUtil.EMPTY_STRING)
    (hashMap.put "`" stringUtil.EMPTY_STRING)
    (return hashMap)))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.math.MathData import MathData
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonSeps import CommonSeps

