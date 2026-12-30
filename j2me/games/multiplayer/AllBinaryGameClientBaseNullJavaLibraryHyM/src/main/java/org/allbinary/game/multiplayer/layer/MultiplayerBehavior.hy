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
; package org.allbinary.game.multiplayer.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MultiplayerBehavior []
  (setv #^ MultiplayerBehavior NULL_MULTIPLAYER_BEHAVIOR None)
  (defn __init__ [self #^ str username]
    None)
  (defn startTick [self]
    None)
  (defn endTick [self]
    None)
  (defn getApproximateElapsed [self]
    (return 0)))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIOR []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (MultiplayerBehavior (. (StringUtil.getInstance) EMPTY_STRING))))

(lazy_static MultiplayerBehavior "NULL_MULTIPLAYER_BEHAVIOR" _MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIOR)

