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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass KeySpecFactory []
  (setv #^ KeySpecFactory instance None)
  (defn _init_fields [self]
    (setv self.DES "DES")
    (setv self.DESEDE "DESede")
    (setv self.BLOWFISH "Blowfish")
    None)
  (defn [staticmethod] getInstance_j0 []
    (return KeySpecFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j2 [self #^ str algorithm #^ (get list int) keyData]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv tsUtil (TsUtil.getInstance))
      (cond
        (= (- (> algorithm self.DES) (< algorithm self.DES)) 0)
          (return (DESKeySpec keyData))
        (= (- (> algorithm self.DESEDE) (< algorithm self.DESEDE)) 0)
          (return (DESedeKeySpec keyData))
        True
          (raise (RuntimeError)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)
        (raise (RuntimeError))))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.security.spec.KeySpec import KeySpec
; from javax.crypto.spec.DESKeySpec import DESKeySpec
; from javax.crypto.spec.DESedeKeySpec import DESedeKeySpec
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _KeySpecFactory_instance []
  (return (KeySpecFactory)))

(lazy_static KeySpecFactory "instance" _KeySpecFactory_instance)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import javax.crypto.spec.DESKeySpec [DESKeySpec])
(import javax.crypto.spec.DESedeKeySpec [DESedeKeySpec])

