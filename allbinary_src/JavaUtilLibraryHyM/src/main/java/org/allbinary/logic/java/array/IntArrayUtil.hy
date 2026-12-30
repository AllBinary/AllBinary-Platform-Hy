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
; package org.allbinary.logic.java.array
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass IntArrayUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] toString_j1_1 [#^ (get list int) array]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (for [index (range 0 (len array))]
      (stringBuffer.appendint (get array index))
      (when (< index (len array))
        (stringBuffer.append ", ")))
    (return (str stringBuffer)))
  (defn [staticmethod] toString_j1_2 [#^ (get list (get list int)) array]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (for [index (range 0 (len array))]
      (stringBuffer.append "{")
      (for [index2 (range 0 (len (get array index)))]
        (stringBuffer.appendint (get (get array index) index2))
        (when (< index2 (if (and (<= (setx _jw (- (len (get array index)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (stringBuffer.append ", ")))
      (stringBuffer.append "}")
      (when (< index (if (and (<= (setx _jw (- (len array) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (stringBuffer.append ", \n")))
    (return (str stringBuffer)))
  (defn [staticmethod] toString_j1_3 [#^ (get list (get list (get list int))) array]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (for [index (range 0 (len array))]
      (stringBuffer.append "{")
      (for [index2 (range 0 (len (get array index)))]
        (stringBuffer.append "{")
        (for [index3 (range 0 (len (get (get array index) index2)))]
          (stringBuffer.appendint (get (get (get array index) index2) index3))
          (when (< index3 (if (and (<= (setx _jw (- (len (get (get array index) index2)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (stringBuffer.append ", ")))
        (stringBuffer.append "}")
        (when (< index2 (if (and (<= (setx _jw (- (len (get array index)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (stringBuffer.append ", ")))
      (stringBuffer.append "}")
      (when (< index (if (and (<= (setx _jw (- (len array) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (stringBuffer.append ", \n")))
    (return (str stringBuffer)))
  (defn [staticmethod] toString [#* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (and (isinstance (get args 0) list) (or (= (len (get args 0)) 0) (not (isinstance (get (get args 0) 0) #(str float)))))))
      (return (IntArrayUtil.toString_j1_1 #* args)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (isinstance (get args 0) list)))
      (return (IntArrayUtil.toString_j1_2 #* args)))
    (when (= (len args) 1)
      (return (IntArrayUtil.toString_j1_3 #* args)))
    (return ((getattr IntArrayUtil (+ "toString_j" (str (len args)))) #* args))))

; from org.allbinary.logic.string.StringMaker import StringMaker

