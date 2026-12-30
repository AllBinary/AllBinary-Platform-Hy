; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass LayerUtil []
  (setv #^ str HASHTABLE "Hashtable: ")
  (defn [staticmethod] toString [#^ (get ABHashtable #(object object)) hashtable #^ int x #^ int y #^ int z]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv commonSeps (CommonSeps.getInstance))
    (setv positionStrings (PositionStrings.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append LayerUtil.HASHTABLE)
    (stringBuffer.append (. (StringUtil.getInstance) (toString hashtable)))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append positionStrings.X_LABEL)
    (stringBuffer.appendint x)
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append positionStrings.Y_LABEL)
    (stringBuffer.appendint y)
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append positionStrings.Z_LABEL)
    (stringBuffer.appendint z)
    (return (str stringBuffer))))

; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.util.ABHashtable import ABHashtable

