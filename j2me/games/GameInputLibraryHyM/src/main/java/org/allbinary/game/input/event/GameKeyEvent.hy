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
; package org.allbinary.game.input.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] GameKeyEvent [AllBinaryEventObject]
  (setv #^ GameKeyEvent NONE None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "sourceId" 0))
    (. (vars self) (setdefault "repeated" False))
    (. (vars self) (setdefault "key" 0))
    (. (vars self) (setdefault "gameActionKey" 0))
    (. (vars self) (setdefault "originalKey" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "sourceId" (vars self))
      (setv self.sourceId 0))
    (when (not-in "repeated" (vars self))
      (setv self.repeated False))
    (when (not-in "key" (vars self))
      (setv self.key 0))
    (when (not-in "gameActionKey" (vars self))
      (setv self.gameActionKey 0))
    (when (not-in "originalKey" (vars self))
      (setv self.originalKey 0))
    None)
  (defn [staticmethod] createEvent [#^ object anyType #^ int sourceId #^ int key]
    (return (GameKeyEvent anyType sourceId 0 0 key False)))
  (defn __init__ [self #^ object anyType #^ int sourceId #^ int originalKey #^ int gameActionKey #^ int key #^ bool repeated]
    (__class__._java_defaults self)
    (. (super) (__init__ anyType))
    (__class__._init_fields self)
    (setv self.sourceId sourceId)
    (self.setOriginalKey originalKey)
    (setv self.key key)
    (self.setGameActionKey gameActionKey)
    (self.setRepeatEvents repeated)
    None)
  (defn init [self #^ object anyType]
    (self.setSource anyType)
    None)
  (defn setRepeatEvents [self #^ bool repeated]
    (setv self.repeated repeated)
    None)
  (defn hasRepeatEvents [self]
    (return self.repeated))
  (defn getKey [self]
    (return self.key))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "\nKey: ")
    (stringBuffer.appendint (self.getKey))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getOriginalKey [self]
    (return self.originalKey))
  (defn setOriginalKey [self #^ int originalKey]
    (setv self.originalKey originalKey)
    None)
  (defn getGameActionKey [self]
    (return self.gameActionKey))
  (defn setGameActionKey [self #^ int gameActionKey]
    (setv self.gameActionKey gameActionKey)
    None)
  (defn getSourceId [self]
    (return self.sourceId)))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _GameKeyEvent_NONE []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (GameKeyEvent (. (NullUtil.getInstance) NULL_OBJECT) (- 1) (- 1) (- 1) (- 1) False)))

(lazy_static GameKeyEvent "NONE" _GameKeyEvent_NONE)

