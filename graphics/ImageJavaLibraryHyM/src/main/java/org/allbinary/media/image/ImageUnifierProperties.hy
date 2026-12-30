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
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ImageUnifierProperties []
  (defn _init_fields [self]
    (when (not-in "rows" (vars self))
      (setv self.rows None))
    (when (not-in "columns" (vars self))
      (setv self.columns None))
    (when (not-in "imageUnifierCell" (vars self))
      (setv self.imageUnifierCell None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getWidth [self]
    (return (if (and (<= (setx _jw (* (int (self.getColumns)) (int (. (self.getImageUnifierCell) (getWidth))))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getHeight [self]
    (return (if (and (<= (setx _jw (* (int (self.getRows)) (int (. (self.getImageUnifierCell) (getHeight))))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getRows [self]
    (return self.rows))
  (defn setRows [self #^ int rows]
    (setv self.rows rows)
    None)
  (defn getColumns [self]
    (return self.columns))
  (defn setColumns [self #^ int columns]
    (setv self.columns columns)
    None)
  (defn getImageUnifierCell [self]
    (return self.imageUnifierCell))
  (defn setImageUnifierCell [self #^ ImageUnifierCell imageUnifierCell]
    (setv self.imageUnifierCell imageUnifierCell)
    None))


