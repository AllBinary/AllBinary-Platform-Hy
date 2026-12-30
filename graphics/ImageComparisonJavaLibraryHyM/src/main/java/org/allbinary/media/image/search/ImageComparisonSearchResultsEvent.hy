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
; package org.allbinary.media.image.search
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] ImageComparisonSearchResultsEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "imageComparisonSearch" None))
    None)
  (defn _init_fields [self]
    (when (not-in "imageComparisonSearch" (vars self))
      (setv self.imageComparisonSearch None))
    None)
  (defn __init__ [self #^ object anyType #^ ImageComparisonSearch imageComparisonSearch]
    (__class__._java_defaults self)
    (. (super) (__init__ anyType))
    (__class__._init_fields self)
    (self.setImageComparisonSearch imageComparisonSearch)
    None)
  (defn getImageComparisonSearch [self]
    (return self.imageComparisonSearch))
  (defn setImageComparisonSearch [self #^ ImageComparisonSearch imageComparisonSearch]
    (setv self.imageComparisonSearch imageComparisonSearch)
    None))


