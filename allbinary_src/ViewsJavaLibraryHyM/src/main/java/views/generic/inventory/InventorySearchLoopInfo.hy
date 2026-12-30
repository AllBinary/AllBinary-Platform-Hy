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
; package views.generic.inventory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass InventorySearchLoopInfo []
  (defn _init_fields [self]
    (setv self.lastPage (- 1))
    (setv self.currentPage (- 1))
    (setv self.numberOfResultsOnCurrentPage 0)
    (setv self.numberOfResults 0)
    (setv self.CURRENT "current: ")
    (setv self.NUM " num: ")
    (setv self.LAST " last: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.CURRENT)
    (stringBuffer.appendint self.currentPage)
    (stringBuffer.append self.NUM)
    (stringBuffer.appendint self.numberOfResults)
    (stringBuffer.append self.LAST)
    (stringBuffer.appendint self.lastPage)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker

