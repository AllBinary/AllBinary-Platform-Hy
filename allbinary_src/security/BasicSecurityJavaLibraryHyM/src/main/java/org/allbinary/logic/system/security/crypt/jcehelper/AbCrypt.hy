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
(defclass AbCrypt [CryptInterface]
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (setv self.tsUtil (TsUtil.getInstance))
    (setv self.secretComposite BaseSecretComposite.NULL_SECRET_COMPOSITE)
    (when (not-in "algorithm" (vars self))
      (setv self.algorithm None))
    None)
  (defn __init__ [self #^ str algorithm]
    (__class__._init_fields self)
    (setv self.algorithm algorithm)
    None)
  (defn init [self #^ str keyAsString]
    (import org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory [KeySpecFactory])
    (import org.allbinary.logic.system.security.crypt.jcehelper.SecretComposite [SecretComposite])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.bouncycastle.jce.provider.BouncyCastleProvider [BouncyCastleProvider])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (try
        (Security.addProvider (BouncyCastleProvider))
        (except [e Exception]
          (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.INIT e)))
      (setv key (self.tsUtil.getByteArray keyAsString))
      (setv keySpec (. (KeySpecFactory.getInstance) (getInstance self.algorithm key)))
      (setv keyFactory (SecretKeyFactory.getInstance self.algorithm))
      (setv secretKey (keyFactory.generateSecret keySpec))
      (setv cipher (Cipher.getInstance self.algorithm))
      (setv self.secretComposite (SecretComposite secretKey cipher key))
      (except [e Exception]
        (PreLogUtil.putOE "init Failed" self commonStrings.INIT e)))
    None)
  (defn encrypt [self #^ (get list int) array]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (return (self.secretComposite.encrypt array))
      (except [e Exception]
        (PreLogUtil.putOE "Encrypt Failed" self "encrypt" e)
        (return (. (NullUtil.getInstance) NULL_BYTE_ARRAY))))
    None)
  (defn decrypt [self #^ (get list int) array]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (return (self.secretComposite.decrypt array))
      (except [e Exception]
        (PreLogUtil.putOE "decrypt Failed" self "decrypt" e)
        (return (. (NullUtil.getInstance) NULL_BYTE_ARRAY))))
    None))

; from java.security.Security import Security
; from java.security.spec.KeySpec import KeySpec
; from javax.crypto.Cipher import Cipher
; from javax.crypto.SecretKey import SecretKey
; from javax.crypto.SecretKeyFactory import SecretKeyFactory
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.bouncycastle.jce.provider.BouncyCastleProvider import BouncyCastleProvider
(import org.allbinary.logic.system.security.crypt.jcehelper.BaseSecretComposite [BaseSecretComposite])
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.security.Security [Security])
(import javax.crypto.Cipher [Cipher])
(import javax.crypto.SecretKeyFactory [SecretKeyFactory])

