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
; package org.allbinary.logic.java.number
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass LongUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] fillIn [#^ str end]
    (import org.allbinary.logic.java.number.LongData [LongData])
    (import org.allbinary.logic.java.number.LongData [LongData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv frameStringBuffer (StringMaker))
    (when (< (frameStringBuffer.length) LongData.MAX_LONG_LENGTH)
      (setv commonPhoneStrings (CommonPhoneStrings.getInstance))
      (setv size (if (and (<= (setx _jw (- LongData.MAX_LONG_LENGTH (frameStringBuffer.length))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (for [index (range 0 size)]
        (frameStringBuffer.append commonPhoneStrings.ZERO)))
    (frameStringBuffer.append end)
    (return (str frameStringBuffer))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings

