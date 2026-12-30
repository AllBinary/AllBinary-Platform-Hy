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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import math)
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass TouchButtonLocationHelper []
  (defn _init_fields [self]
    (when (not-in "totalColumns" (vars self))
      (setv self.totalColumns 0))
    (when (not-in "totalRows" (vars self))
      (setv self.totalRows 0))
    (when (not-in "columnsRemainder" (vars self))
      (setv self.columnsRemainder 0))
    (when (not-in "rowsRemainder" (vars self))
      (setv self.rowsRemainder 0))
    (when (not-in "columnsRemainderHalf" (vars self))
      (setv self.columnsRemainderHalf 0))
    (when (not-in "rowsRemainderHalf" (vars self))
      (setv self.rowsRemainderHalf 0))
    None)
  (defn __init__ [self]
    (import org.allbinary.input.motion.button.CommonButtons [CommonButtons])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (__class__._init_fields self)
    (setv buttonSize (. (CommonButtons.getInstance) STANDARD_BUTTON_SIZE))
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv self.totalColumns (java_round (if (float buttonSize) (/ (float (displayInfo.getLastWidth)) (float buttonSize)) (java_fdiv (float (displayInfo.getLastWidth)) (float buttonSize))) 32))
    (setv self.totalRows (java_round (if (float buttonSize) (/ (float (displayInfo.getLastHeight)) (float buttonSize)) (java_fdiv (float (displayInfo.getLastHeight)) (float buttonSize))) 32))
    (setv self.columnsRemainder (% (displayInfo.getLastWidth) buttonSize))
    (setv self.columnsRemainderHalf (>> (int self.columnsRemainder) (& (int 1) 31)))
    (setv self.rowsRemainder (% (displayInfo.getLastHeight) buttonSize))
    (setv self.rowsRemainderHalf (>> (int self.rowsRemainder) (& (int 1) 31)))
    None)
  (defn getTotalColumns [self]
    (return self.totalColumns))
  (defn getTotalRows [self]
    (return self.totalRows))
  (defn getColumnsRemainder [self]
    (return self.columnsRemainder))
  (defn getRowsRemainder [self]
    (return self.rowsRemainder))
  (defn getColumnsRemainderHalf [self]
    (return self.columnsRemainderHalf))
  (defn getRowsRemainderHalf [self]
    (return self.rowsRemainderHalf))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "totalColumns: ")
    (stringBuffer.appendint self.totalColumns)
    (stringBuffer.append " totalRows: ")
    (stringBuffer.appendint self.totalRows)
    (stringBuffer.append " columnsRemainder: ")
    (stringBuffer.appendint self.columnsRemainder)
    (stringBuffer.append " rowsRemainder: ")
    (stringBuffer.appendint self.rowsRemainder)
    (stringBuffer.append " columnsRemainderHalf: ")
    (stringBuffer.appendint self.columnsRemainderHalf)
    (stringBuffer.append " rowsRemainderHalf: ")
    (stringBuffer.appendint self.rowsRemainderHalf)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.logic.string.StringMaker import StringMaker

