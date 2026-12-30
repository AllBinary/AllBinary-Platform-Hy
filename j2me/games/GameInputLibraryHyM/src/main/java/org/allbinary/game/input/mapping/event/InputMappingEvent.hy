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
; package org.allbinary.game.input.mapping.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] InputMappingEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "inputToGameKeyMapping" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (setv self.inputToGameKeyMapping (InputToGameKeyMapping.getNullInstance))
    None)
  (defn __init__ [self #^ object anyType]
    (__class__._java_defaults self)
    (. (super) (__init__ anyType))
    (__class__._init_fields self)
    None)
  (defn setInputToGameKeyMapping [self #^ InputToGameKeyMapping inputToGameKeyMapping]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (setv self.inputToGameKeyMapping inputToGameKeyMapping)
    None)
  (defn getInputToGameKeyMapping [self]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (return self.inputToGameKeyMapping)))

; from org.allbinary.game.input.mapping.InputToGameKeyMapping import InputToGameKeyMapping

