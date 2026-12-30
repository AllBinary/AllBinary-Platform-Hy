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
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.audio.BasicPlayer [BasicPlayer])
(defclass [java_inherited_overloads] NoPlayer [BasicPlayer]
  (setv #^ NoPlayer NO_PLAYER None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn close [self]
    None)
  (defn getContentType [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) NULL_STRING)))
  (defn getControl [self #^ str controlType]
    (import org.allbinary.media.audio.NullControl [NullControl])
    (import javax.microedition.media.Control [Control])
    (return (NullControl)))
  (defn getControls [self]
    (import javax.microedition.media.Control [Control])
    (return (* [None] 0))))

; from javax.microedition.media.Control import Control
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _NoPlayer_NO_PLAYER []
  (return (NoPlayer)))

(lazy_static NoPlayer "NO_PLAYER" _NoPlayer_NO_PLAYER)

