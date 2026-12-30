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
; package org.allbinary.game.identification
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicGroupFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (setv self.NAME "GROUP_NAME")
    (setv self.NO_SUCH_GROUP "No Such Group: ")
    (setv self.GOOD (Group "Good Guys" (- (% (+ (int 0) 32768) 65536) 32768)))
    (setv self.ENEMY (Group "Bad Guys" (- (% (+ (int 1) 32768) 65536) 32768)))
    (setv self.ENEMY_ON_LEVEL (Group "Bad Guys on Level" (- (% (+ (int 2) 32768) 65536) 32768)))
    (setv self.NONE (Group "Not On A Team" (- (% (+ (int 3) 32768) 65536) 32768)))
    (setv self.GOOD_ARRAY [self.GOOD])
    (setv self.ENEMY_ARRAY [self.ENEMY])
    (setv self.ENEMY_ON_LEVEL_ARRAY [self.ENEMY self.ENEMY_ON_LEVEL])
    (setv self.NONE_ARRAY [self.NONE])
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is BasicGroupFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv BasicGroupFactory.instance (BasicGroupFactory)))
    (return BasicGroupFactory.instance)))

; from org.allbinary.logic.NullUtil import NullUtil
(import org.allbinary.game.identification.Group [Group])
(defn _BasicGroupFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static BasicGroupFactory "instance" _BasicGroupFactory_instance)

