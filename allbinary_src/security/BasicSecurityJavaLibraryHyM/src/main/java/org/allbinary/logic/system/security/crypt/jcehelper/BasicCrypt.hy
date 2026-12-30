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
; package org.allbinary.logic.system.security.crypt.jcehelper
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.init.crypt.jcehelper.CryptInterface [CryptInterface])
(defclass BasicCrypt [CryptInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.java.byteutil.ByteUtil [ByteUtil])
    (setv self.byteUtil (ByteUtil.getInstance))
    (when (not-in "key" (vars self))
      (setv self.key None))
    None)
  (defn __init__ [self #^ str keyAsString]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (setv key (. (NullUtil.getInstance) NULL_BYTE_ARRAY))
    (try
      (setv key (. (TsUtil.getInstance) (getByteArray keyAsString)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE commonStrings.EXCEPTION self "AbCrypt(alg,key)" e)))
    (setv self.key key)
    None)
  (defn encrypt [self #^ (get list int) array]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (return (self.mutilate array))
      (except [e Exception]
        (PreLogUtil.putOE "Encrypt Failed" self "encrypt" e)
        (return (. (NullUtil.getInstance) NULL_BYTE_ARRAY))))
    None)
  (defn decrypt [self #^ (get list int) array]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (return (self.mutilate array))
      (except [e Exception]
        (PreLogUtil.putOE "decrypt Failed" self "decrypt" e)
        (return (. (NullUtil.getInstance) NULL_BYTE_ARRAY))))
    None)
  (defn mutilate [self #^ (get list int) array]
    (setv value 0)
    (for [index (range 0 (len self.key))]
      (setv value (get self.key index))
      (setv array (self.byteUtil.xor array value)))
    (return array)))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.java.byteutil.ByteUtil import ByteUtil
; from org.allbinary.string.CommonStrings import CommonStrings

