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
; package org.allbinary.logic.system.security.crypt
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass WeakCrypt []
  (setv #^ (get list str) keys ["qwres6qewrupoi1132790jfahleavi89398" "143uk32lngf8675gt1tv9214uvt924ut9u9" "12kvjlvlkv11445v12951v512v9m51295v1" "gampipoiupg4g43y5u238tu2485u20u0932" "a93u5uu02s2d2g3259u4395u409u093u9vu" "nlkxzj90je3mln9l8l89qjf0j3v50j23r9j" "2lk5fn5j23nr8f0233vq35n23jn58vhy843" "9q24334m598t092tkn2iv0982456n425j9g" "5m9uvmt9436243m5v34g09d43i52ki35g99" "n123lr1iubiu2br32lv32rbu23b32ub2rlb" "va0u0iovji2ojpvj2oij22poiu4ov2uv28v" "bkk80gn2v9uc902340ut209pcup0u09utc9" "mn32m32neee23c42fn32nf3mf2n3fn2m3fm" "zcxpozo3423voizupovsijevnv3n33o33n3" "v0345324thv93h03893893vh893v8h3vhzz" "v8na898v8wyef9ty39yv98yaw39yeeyf8ye" "45zd36d34jg09434hfshp8uj9sy8s7cyr78" "b098yy0908vdvh983b2lb327980a76s5e5e" "v90y9v9p8y3r98pagsdgsagyr6y3985yhfh" "vblkzhhzp8yvzi8u4t9856456zy3rv8a388" "da7696023rgf28dssfa98asd879hg32hewe" "afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf" "4gijvqo8vq984hv984hj5j3511h832hf833"])
  (setv #^ int KEYMAX None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt [AbCrypt])
    (import org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory [KeySpecFactory])
    (setv self.tsUtil (TsUtil.getInstance))
    (setv self.abCrypt (AbCrypt (. (KeySpecFactory.getInstance) DES)))
    None)
  (defn __init__ [self #^ int key]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (try
      (self.abCrypt.init (get WeakCrypt.keys key))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE commonStrings.EXCEPTION self "SuperCrypt(key)" e)))
    None)
  (defn encrypt [self #^ str value]
    (import org.allbinary.logic.system.security.crypt.DatabaseEncoder [DatabaseEncoder])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (setv crypted (self.abCrypt.encrypt (self.tsUtil.getByteArray value)))
      (return (DatabaseEncoder.encode crypted))
      (except [e Exception]
        (PreLogUtil.putOE "Encrypt Failed" self "encrypt" e)
        (return (. (StringUtil.getInstance) EMPTY_STRING))))
    None)
  (defn decrypt [self #^ str value]
    (import org.allbinary.logic.system.security.crypt.DatabaseEncoder [DatabaseEncoder])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (setv decrypted (self.abCrypt.decrypt (DatabaseEncoder.decode value)))
      (return (java_new_string decrypted))
      (except [e Exception]
        (PreLogUtil.putOE "decrypt Failed" self "decrypt" e)
        (return (. (StringUtil.getInstance) EMPTY_STRING))))
    None))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt import AbCrypt
; from org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory import KeySpecFactory
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _WeakCrypt_KEYMAX []
  (return (len WeakCrypt.keys)))

(lazy_static WeakCrypt "KEYMAX" _WeakCrypt_KEYMAX)

