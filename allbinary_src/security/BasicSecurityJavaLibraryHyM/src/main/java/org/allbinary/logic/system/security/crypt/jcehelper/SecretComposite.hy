; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.system.security.crypt.jcehelper.BaseSecretComposite [BaseSecretComposite])
(defclass [java_inherited_overloads] SecretComposite [BaseSecretComposite]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "byteUtil" None))
    (. (vars self) (setdefault "cipher" None))
    (. (vars self) (setdefault "secretKey" None))
    (. (vars self) (setdefault "key" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.java.byteutil.ByteUtil [ByteUtil])
    (setv self.byteUtil (ByteUtil.getInstance))
    (when (not-in "cipher" (vars self))
      (setv self.cipher None))
    (when (not-in "secretKey" (vars self))
      (setv self.secretKey None))
    (when (not-in "key" (vars self))
      (setv self.key None))
    None)
  (defn __init__ [self #^ SecretKey secretKey #^ Cipher cipher #^ (get list int) key]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.secretKey secretKey)
    (setv self.cipher cipher)
    (setv self.key key)
    None)
  (defn encrypt [self #^ (get list int) array]
    (setv array (self.mutilate array))
    (self.cipher.init Cipher.ENCRYPT_MODE self.secretKey)
    (return (self.cipher.doFinal array)))
  (defn decrypt [self #^ (get list int) array]
    (self.cipher.init Cipher.DECRYPT_MODE self.secretKey)
    (return (self.mutilate (self.cipher.doFinal array))))
  (defn mutilate [self #^ (get list int) array]
    (for [index (range 0 (len self.key))]
      (setv value (get self.key index))
      (when (and (< value 8) (> value 0))
        (setv array (self.byteUtil.xorByte array value))))
    (return array)))

; from javax.crypto.Cipher import Cipher
; from javax.crypto.SecretKey import SecretKey
; from org.allbinary.logic.java.byteutil.ByteUtil import ByteUtil
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import javax.crypto.Cipher [Cipher])

