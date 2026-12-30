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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameKeyMappingFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (setv self.intKeyToGameKey (* [None] (. (InputFactory.getInstance) MAX)))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is GameKeyMappingFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GameKeyMappingFactory.instance (GameKeyMappingFactory)))
    (return GameKeyMappingFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (__class__._init_fields self)
    (setv gameKeyFactory (GameKeyFactory.getInstance))
    (self.setGameKey gameKeyFactory.NONE)
    (self.setGameKey gameKeyFactory.UP)
    (self.setGameKey gameKeyFactory.DOWN)
    (self.setGameKey gameKeyFactory.LEFT)
    (self.setGameKey gameKeyFactory.RIGHT)
    (self.setGameKey gameKeyFactory.KEY_POUND)
    (self.setGameKey gameKeyFactory.KEY_STAR)
    (self.setGameKey gameKeyFactory.KEY_NUM0)
    (self.setGameKey gameKeyFactory.KEY_NUM1)
    (self.setGameKey gameKeyFactory.KEY_NUM2)
    (self.setGameKey gameKeyFactory.KEY_NUM3)
    (self.setGameKey gameKeyFactory.KEY_NUM4)
    (self.setGameKey gameKeyFactory.KEY_NUM5)
    (self.setGameKey gameKeyFactory.KEY_NUM6)
    (self.setGameKey gameKeyFactory.KEY_NUM7)
    (self.setGameKey gameKeyFactory.KEY_NUM8)
    (self.setGameKey gameKeyFactory.KEY_NUM9)
    (self.setGameKey gameKeyFactory.GAME_A)
    (self.setGameKey gameKeyFactory.GAME_B)
    (self.setGameKey gameKeyFactory.GAME_C)
    (self.setGameKey gameKeyFactory.GAME_D)
    (self.setGameKey gameKeyFactory.FIRE)
    (self.setGameKey gameKeyFactory.LEVEL_DOWN)
    (self.setGameKey gameKeyFactory.LEVEL_UP)
    None)
  (defn getGameKey [self #^ int key]
    (return (get self.intKeyToGameKey key)))
  (defn setGameKey [self #^ GameKey gameKey]
    (setv (get self.intKeyToGameKey (gameKey.getId)) gameKey)
    None))

; from org.allbinary.logic.NullUtil import NullUtil
(import org.allbinary.game.input.InputFactory [InputFactory])
(defn _GameKeyMappingFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GameKeyMappingFactory "instance" _GameKeyMappingFactory_instance)

