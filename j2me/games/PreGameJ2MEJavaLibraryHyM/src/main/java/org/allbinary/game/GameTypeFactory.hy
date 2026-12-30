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
; package org.allbinary.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameTypeFactory []
  (setv #^ GameTypeFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.NULL_GAME_TYPE_ARRAY (* [None] 0))
    (setv self.NONE (GameType (. (StringUtil.getInstance) NULL_STRING)))
    (setv self.SINGLE_PLAYER (GameType "Single Player"))
    (setv self.MULTI_PLAYER (GameType "Multi Player"))
    (setv self.BOT (GameType "Artificial Player"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameTypeFactory.instance)))

; from org.allbinary.logic.string.StringUtil import StringUtil
(import org.allbinary.game.GameType [GameType])
(defn _GameTypeFactory_instance []
  (return (GameTypeFactory)))

(lazy_static GameTypeFactory "instance" _GameTypeFactory_instance)

