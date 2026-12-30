; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.audio.Sound [Sound])
(defclass [java_inherited_overloads] NoSound [Sound]
  (setv #^ NoSound instance None)
  (defn [staticmethod] getInstance []
    (return NoSound.instance))
  (defn __init__ [self]
    (import org.allbinary.media.audio.NoPlayer [NoPlayer])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__ (. (StringUtil.getInstance) EMPTY_STRING)))
    (self.setPlayerP NoPlayer.NO_PLAYER)
    None))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _NoSound_instance []
  (return (NoSound)))

(lazy_static NoSound "instance" _NoSound_instance)

