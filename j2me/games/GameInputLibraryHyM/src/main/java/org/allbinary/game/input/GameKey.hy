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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.Input [Input])
(defclass [java_inherited_overloads] GameKey [Input]
  (setv #^ GameKey NULL_GAME_KEY None)
  (defn __init__ [self key name]
    (. (super) (__init__ key name))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append "GameKey ") (append (java_super_call (super) "toString"))))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _GameKey_NULL_GAME_KEY []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (GameKey (- 1) (. (StringUtil.getInstance) NULL_STRING))))

(lazy_static GameKey "NULL_GAME_KEY" _GameKey_NULL_GAME_KEY)

