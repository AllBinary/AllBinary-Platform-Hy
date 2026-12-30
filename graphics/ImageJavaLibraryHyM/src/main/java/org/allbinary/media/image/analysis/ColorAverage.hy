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
; package org.allbinary.media.image.analysis
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass ColorAverage []
  (defn _init_fields [self]
    (when (not-in "avgRed" (vars self))
      (setv self.avgRed 0.0))
    (when (not-in "avgGreen" (vars self))
      (setv self.avgGreen 0.0))
    (when (not-in "avgBlue" (vars self))
      (setv self.avgBlue 0.0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (self.setAvgRed 0.0)
    (self.setAvgGreen 0.0)
    (self.setAvgBlue 0.0)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "getAvgRed(): ")
    (stringBuffer.appendfloat (self.getAvgRed))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append "getAvgRed(): ")
    (stringBuffer.appendfloat (self.getAvgRed))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append "getAvgGreen(): ")
    (stringBuffer.appendfloat (self.getAvgGreen))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getAvgRed [self]
    (return self.avgRed))
  (defn setAvgRed [self #^ float avgRed]
    (setv self.avgRed avgRed)
    None)
  (defn getAvgGreen [self]
    (return self.avgGreen))
  (defn setAvgGreen [self #^ float avgGreen]
    (setv self.avgGreen avgGreen)
    None)
  (defn getAvgBlue [self]
    (return self.avgBlue))
  (defn setAvgBlue [self #^ float avgBlue]
    (setv self.avgBlue avgBlue)
    None))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

