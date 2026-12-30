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
; package org.allbinary.game.paint.help
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass UpdateMyFontProperties []
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.actionStringArray (. (StringUtil.getInstance) (getArrayInstance)))
    (setv self.keymappingBeginWidthArray (. (NullUtil.getInstance) NULL_INT_ARRAY))
    (setv self.actionStringDeltaXArray (. (NullUtil.getInstance) NULL_INT_ARRAY))
    (setv self.inputDeltaXArray (. (NullUtil.getInstance) NULL_INT_ARRAY_ARRAY))
    (setv self.sepArray (. (StringUtil.getInstance) ONE_EMPTY_STRING_ARRAY_OF_ARRAYS))
    (setv self.sepWidthArray (. (NullUtil.getInstance) NULL_INT_ARRAY_ARRAY))
    (when (not-in "charHeight" (vars self))
      (setv self.charHeight 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil

