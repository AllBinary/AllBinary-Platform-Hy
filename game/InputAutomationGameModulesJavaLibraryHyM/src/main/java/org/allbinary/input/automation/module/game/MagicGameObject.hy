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
; package org.allbinary.input.automation.module.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.module.game.MeteredGameObject [MeteredGameObject])
(import org.allbinary.input.automation.module.game.MagicGameObjectInterface [MagicGameObjectInterface])
(defclass [java_inherited_overloads] MagicGameObject [#* (java_bases MeteredGameObject MagicGameObjectInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "MP_LABEL" None))
    None)
  (defn _init_fields [self]
    (setv self.MP_LABEL "MP:")
    None)
  (defn __init__ [self #^ (get list BufferedImage) bufferedImage #^ int minX #^ int maxX #^ int y]
    (__class__._java_defaults self)
    (. (super) (__init__ bufferedImage minX maxX y))
    (__class__._init_fields self)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append self.MP_LABEL)
    (stringBuffer.append (java_super_call (super) "toString"))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

