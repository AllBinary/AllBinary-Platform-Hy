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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CellPositionFactory []
  (setv #^ CellPositionFactory SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.NONE (CellPosition (- 1) (- 1) (- 1) (- 1)))
    (setv self.cellPositionArray (lfor _ (range 0) (* [None] 0)))
    (when (not-in "columns" (vars self))
      (setv self.columns 0))
    (when (not-in "rows" (vars self))
      (setv self.rows 0))
    None)
  (defn [staticmethod] getInstance []
    (return CellPositionFactory.SINGLETON))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self #^ int columns #^ int rows]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Init: columns: ")
    (stringBuffer.appendint columns)
    (stringBuffer.append " rows: ")
    (stringBuffer.appendint rows)
    (self.logUtil.putF (str stringBuffer) self commonStrings.INIT)
    (setv self.cellPositionArray (lfor _ (range columns) (* [None] rows)))
    (setv self.columns columns)
    (setv self.rows rows)
    (for [column (range 0 columns)]
      (for [row (range 0 rows)]
        (self.createInstance column row)))
    None)
  (defn getInstanceColRow [self #^ int i_column #^ int i_row]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (return (get (get self.cellPositionArray i_column) i_row))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put (str (. (StringMaker) (append "columns: ") (appendint (self.getColumns)) (append " rows: ") (appendint (self.getRows)) (append " col: ") (appendint i_column) (append " row: ") (appendint i_row))) self commonStrings.GET_INSTANCE e)
        (return self.NONE)))
    None)
  (defn createInstance [self #^ int i_column #^ int i_row]
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (setv cellPositionCanBeNull (get (get self.cellPositionArray i_column) i_row))
    (when (is cellPositionCanBeNull None)
      (setv cellPositionCanBeNull (CellPosition i_column i_row self.columns self.rows))
      (setv (get (get self.cellPositionArray i_column) i_row) cellPositionCanBeNull))
    (return cellPositionCanBeNull))
  (defn getColumns [self]
    (return self.columns))
  (defn getRows [self]
    (return self.rows)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.graphics.CellPosition [CellPosition])
(defn _CellPositionFactory_SINGLETON []
  (return (CellPositionFactory)))

(lazy_static CellPositionFactory "SINGLETON" _CellPositionFactory_SINGLETON)

