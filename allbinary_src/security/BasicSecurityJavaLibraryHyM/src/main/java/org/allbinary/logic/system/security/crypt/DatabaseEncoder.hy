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
; package org.allbinary.logic.system.security.crypt
(import __future__ [annotations])
(import java.lang.JavaBoxes [Byte])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass DatabaseEncoder []
  (defn __init__ [self]
    None)
  (defn [staticmethod] encode [#^ (get list int) value]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv array value)
      (setv stringBuffer (StringMaker))
      (for [index (range 0 (len array))]
        (stringBuffer.append (str (int (get array index))))
        (when (< index (if (and (<= (setx _jw (- (len array) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (stringBuffer.append (. (CommonSeps.getInstance) SPACE))))
      (return (str stringBuffer))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE commonStrings.EXCEPTION "DatabaseEncoder" "decode" e)
        (return (. (StringUtil.getInstance) EMPTY_STRING))))
    None)
  (defn [staticmethod] decode [#^ str value]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.tokens.Tokenizer [Tokenizer])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (setv tokenizer (Tokenizer (. (CommonSeps.getInstance) SPACE)))
      (setv vector (tokenizer.getTokensFromString value (BasicArrayListD)))
      (setv size (vector.size))
      (setv decode (* [0] size))
      (setv byteOfData None)
      (for [index (range 0 size)]
        (setv byteOfData (get vector.objectArray index))
        (setv (get decode index) (Byte.parseByte byteOfData)))
      (return decode)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putSE commonStrings.EXCEPTION "DatabaseEncoder" "decode" e)
        (return (. (NullUtil.getInstance) NULL_BYTE_ARRAY))))
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.tokens.Tokenizer import Tokenizer
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

