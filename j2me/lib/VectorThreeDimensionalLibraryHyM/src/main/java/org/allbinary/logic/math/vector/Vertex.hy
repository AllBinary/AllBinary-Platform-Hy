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
; package org.allbinary.logic.math.vector
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass Vertex []
  (defn _init_fields [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (setv self.x (BasicDecimal 0))
    (setv self.y (BasicDecimal 0))
    (setv self.z (BasicDecimal 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (setv positionStrings (PositionStrings.getInstance))
    (stringBuffer.append positionStrings.X_LABEL)
    (stringBuffer.append (str self.x))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append positionStrings.Y_LABEL)
    (stringBuffer.append (str self.y))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append positionStrings.Z_LABEL)
    (stringBuffer.append (str self.z))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.string.CommonSeps import CommonSeps

