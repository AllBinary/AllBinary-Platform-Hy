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
; package org.allbinary.game.input.mapping
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass GameInputMapping []
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.gameKey GameKey.NULL_GAME_KEY)
    None)
  (defn __init__ [self #^ str name #^ GameKey gameKey]
    (import org.allbinary.game.input.GameKey [GameKey])
    (__class__._init_fields self)
    (self.setName name)
    (self.setGameKey gameKey)
    None)
  (defn setGameKey [self #^ GameKey gameKey]
    (import org.allbinary.game.input.GameKey [GameKey])
    (setv self.gameKey gameKey)
    None)
  (defn getGameKey [self]
    (import org.allbinary.game.input.GameKey [GameKey])
    (return self.gameKey))
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn getName [self]
    (return self.name)))

; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.logic.string.StringUtil import StringUtil

