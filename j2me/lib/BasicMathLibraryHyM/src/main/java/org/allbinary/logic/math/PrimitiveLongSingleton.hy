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
; package org.allbinary.logic.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PrimitiveLongSingleton []
  (setv #^ PrimitiveLongSingleton instance None)
  (defn _init_fields [self]
    (setv self.UNK ["U" "n" "k"])
    (setv self.NUMBER_ARRAY [0 1 2 3 4 5 6 7 8 9])
    (setv self.NUMBER_CHAR_ARRAY ["0" "1" "2" "3" "4" "5" "6" "7" "8" "9"])
    (setv self.NUMBER_CHAR_ARRAYS [["0"] ["1"] ["2"] ["3"] ["4"] ["5"] ["6"] ["7"] ["8"] ["9"]])
    (setv self.ZERO [(get self.NUMBER_CHAR_ARRAY 0)])
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PrimitiveLongSingleton.instance))
  (defn getNumberFromChar [self numberAsChar]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv size (len self.NUMBER_CHAR_ARRAY))
    (for [index (range 0 size)]
      (when (= (get self.NUMBER_CHAR_ARRAY index) numberAsChar)
        (return (get self.NUMBER_ARRAY index))))
    (raise (Exception (str (. (StringMaker) (append "numberAsChar was not in array: ") (appendchar numberAsChar)))))))

; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _PrimitiveLongSingleton_instance []
  (return (PrimitiveLongSingleton)))

(lazy_static PrimitiveLongSingleton "instance" _PrimitiveLongSingleton_instance)

