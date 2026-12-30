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
; package org.allbinary.direction
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DirectionFactory []
  (setv #^ DirectionFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv self.NAME "DIRECTION")
    (setv self.LEFT (Direction (. (CommonPhoneStrings.getInstance) LEFT) "WEST" 0 1))
    (setv self.RIGHT (Direction (. (CommonPhoneStrings.getInstance) RIGHT) "EAST" 1 0))
    (setv self.DOWN (Direction (. (CommonPhoneStrings.getInstance) DOWN) "SOUTH" 2 0))
    (setv self.UP (Direction (. (CommonPhoneStrings.getInstance) UP) "NORTH" 3 0))
    (when (not-in "UP_LEFT" (vars self))
      (setv self.UP_LEFT None))
    (when (not-in "UP_RIGHT" (vars self))
      (setv self.UP_RIGHT None))
    (when (not-in "DOWN_LEFT" (vars self))
      (setv self.DOWN_LEFT None))
    (when (not-in "DOWN_RIGHT" (vars self))
      (setv self.DOWN_RIGHT None))
    (setv self.NOT_BORDERED_WITH (Direction "NOT_BORDERED_WITH" "NOT_BORDERED_WITH" 8 0))
    (setv self.NO_DIRECTION (Direction "NO_DIRECTION" "NO_DIRECTION" 9 0))
    (setv self.TOP (Direction "TOP" "TOP" 10 0))
    (setv self.BOTTOM (Direction "BOTTOM" "BOTTOM" 11 0))
    (setv self.ALL_DIRECTION (Direction "ALL_DIRECTION" "ALL_DIRECTION" 12 0))
    None)
  (defn [staticmethod] getInstance []
    (return DirectionFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (__class__._init_fields self)
    (setv stringBuffer (StringMaker))
    (setv commonSeps (CommonSeps.getInstance))
    (setv self.UP_LEFT (Direction "UP LEFT" (str (. (stringBuffer.append (self.UP.getOtherName)) (append commonSeps.SPACE) (append (self.LEFT.getOtherName)))) 4 0))
    (stringBuffer.delete 0 (stringBuffer.length))
    (setv self.UP_RIGHT (Direction "UP RIGHT" (str (. (stringBuffer.append (self.UP.getOtherName)) (append commonSeps.SPACE) (append (self.RIGHT.getOtherName)))) 5 0))
    (stringBuffer.delete 0 (stringBuffer.length))
    (setv self.DOWN_LEFT (Direction "DOWN LEFT" (str (. (stringBuffer.append (self.DOWN.getOtherName)) (append commonSeps.SPACE) (append (self.LEFT.getOtherName)))) 6 0))
    (stringBuffer.delete 0 (stringBuffer.length))
    (setv self.DOWN_RIGHT (Direction "DOWN RIGHT" (str (. (stringBuffer.append (self.DOWN.getOtherName)) (append commonSeps.SPACE) (append (self.RIGHT.getOtherName)))) 7 0))
    None))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonSeps import CommonSeps
(import org.allbinary.direction.Direction [Direction])
(defn _DirectionFactory_instance []
  (return (DirectionFactory)))

(lazy_static DirectionFactory "instance" _DirectionFactory_instance)

