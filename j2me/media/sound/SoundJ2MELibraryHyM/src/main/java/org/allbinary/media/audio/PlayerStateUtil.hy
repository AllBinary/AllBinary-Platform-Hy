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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PlayerStateUtil []
  (setv #^ PlayerStateUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.UNREALIZED "UNREALIZED")
    (setv self.REALIZED "REALIZED")
    (setv self.PREFETCHED "PREFETCHED")
    (setv self.STARTED "STARTED")
    (setv self.CLOSED "CLOSED")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PlayerStateUtil.instance))
  (defn convert [self #^ int state]
    (import javax.microedition.media.Player [Player])
    (cond
      (= state Player.UNREALIZED)
        (return self.UNREALIZED)
      (= state Player.REALIZED)
        (return self.REALIZED)
      (= state Player.PREFETCHED)
        (return self.PREFETCHED)
      (= state Player.STARTED)
        (return self.STARTED)
      (= state Player.CLOSED)
        (return self.CLOSED))
    (return self.commonStrings.UNKNOWN)))

; from javax.microedition.media.Player import Player
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _PlayerStateUtil_instance []
  (return (PlayerStateUtil)))

(lazy_static PlayerStateUtil "instance" _PlayerStateUtil_instance)

