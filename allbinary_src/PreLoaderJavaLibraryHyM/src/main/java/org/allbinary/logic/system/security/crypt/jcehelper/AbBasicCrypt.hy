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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.init.crypt.jcehelper.CryptInterface [CryptInterface])
(defclass AbBasicCrypt [CryptInterface]
  (defn _init_fields [self]
    (when (not-in "cipher" (vars self))
      (setv self.cipher None))
    (when (not-in "secretKey" (vars self))
      (setv self.secretKey None))
    (when (not-in "algorithm" (vars self))
      (setv self.algorithm None))
    (when (not-in "key" (vars self))
      (setv self.key None))
    None)
  (defn __init__ [self #^ str algorithm #^ str key]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (try
      (setv self.algorithm algorithm)
      (setv self.key (java_get_bytes key))
      (self.init)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE commonStrings.EXCEPTION self "AbCrypt(alg,key)" e)))
    None)
  (defn init [self]
    (import org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory [KeySpecFactory])
    (import java.security.Provider [Provider])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import com.sun.crypto.provider.SunJCE [SunJCE])
    (try
      (setv sunJce (SunJCE))
      (Security.addProvider sunJce)
      (setv keySpec (. (KeySpecFactory.getInstance) (getInstance self.algorithm self.key)))
      (setv keyFactory (SecretKeyFactory.getInstance self.algorithm))
      (setv self.secretKey (keyFactory.generateSecret keySpec))
      (setv self.cipher (Cipher.getInstance self.algorithm))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE "init Failed" self commonStrings.INIT e)))
    None)
  (defn encrypt [self #^ (get list int) array]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (self.cipher.init Cipher.ENCRYPT_MODE self.secretKey)
      (setv ivArray (self.secretKey.getEncoded))
      (setv encrypted (self.cipher.doFinal array))
      (setv result (* [0] (- (& (+ (len ivArray) (len encrypted) 0x80000000) 0xffffffff) 0x80000000)))
      (PreLogUtil.put (+ "ivArray Length: " (str (len ivArray))) self "encrypt")
      (for [index (range 0 (len ivArray))]
        (setv (get result index) (get ivArray index)))
      (for [index (range 0 (len encrypted))]
        (setv (get result (+ index (len ivArray))) (get encrypted index)))
      (return result)
      (except [e Exception]
        (PreLogUtil.putOE "Encrypt Failed" self "encrypt" e)
        (return None)))
    None)
  (defn decrypt [self #^ (get list int) array]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (self.cipher.init Cipher.DECRYPT_MODE self.secretKey)
      (setv ivArray (* [0] 8))
      (for [index (range 0 8)]
        (setv (get ivArray index) (get array index)))
      (PreLogUtil.put (+ "ivArray Length: " (str (len ivArray))) self "encrypt")
      (setv result (* [0] (- (& (+ (- (len array) (len ivArray)) 0x80000000) 0xffffffff) 0x80000000)))
      (for [index (range (len ivArray) (len array))]
        (setv (get result (- index (len ivArray))) (get array index)))
      (setv decrypted (self.cipher.doFinal result))
      (return result)
      (except [e Exception]
        (PreLogUtil.putOE "decrypt Failed" self "decrypt" e)
        (return None)))
    None))

; from java.security.Provider import Provider
; from java.security.Security import Security
; from java.security.spec.KeySpec import KeySpec
; from javax.crypto.Cipher import Cipher
; from javax.crypto.SecretKey import SecretKey
; from javax.crypto.SecretKeyFactory import SecretKeyFactory
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from com.sun.crypto.provider.SunJCE import SunJCE
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.security.Security [Security])
(import javax.crypto.Cipher [Cipher])
(import javax.crypto.SecretKeyFactory [SecretKeyFactory])

