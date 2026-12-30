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
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.graph.V [V])
(defclass [java_inherited_overloads] CellPosition [V]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "id" 0))
    (. (vars self) (setdefault "column" 0))
    (. (vars self) (setdefault "row" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "id" (vars self))
      (setv self.id 0))
    (when (not-in "column" (vars self))
      (setv self.column 0))
    (when (not-in "row" (vars self))
      (setv self.row 0))
    None)
  (defn __init__ [self #^ int column #^ int row #^ int columns #^ int rows]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.column column)
    (setv self.row row)
    (setv self.id (if (and (<= (setx _jw (+ (* row columns) column)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn getColumn [self]
    (return self.column))
  (defn getRow [self]
    (return self.row))
  (defn toString [self]
    (return (CellPosition.toStringColRow (self.getColumn) (self.getRow))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn [staticmethod] toStringCellPosition [#^ CellPosition basicGeographicMapCellPosition]
    (return (CellPosition.toStringColRow (basicGeographicMapCellPosition.getColumn) (basicGeographicMapCellPosition.getRow))))
  (defn [staticmethod] toStringColRow [#^ int i_column #^ int i_row]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (setv commonSeps (CommonSeps.getInstance))
    (stringBuffer.append commonSeps.PARENTHESIS_OPEN)
    (stringBuffer.appendint i_column)
    (stringBuffer.append commonSeps.COMMA)
    (stringBuffer.appendint i_row)
    (stringBuffer.append commonSeps.PARENTHESIS_CLOSE)
    (return (str stringBuffer)))
  (defn getId [self]
    (return self.id)))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

