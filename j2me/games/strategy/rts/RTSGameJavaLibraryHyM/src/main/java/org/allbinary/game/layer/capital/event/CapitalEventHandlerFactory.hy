; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer.capital.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.capital.event.CapitalEventHandler [CapitalEventHandler])
(defclass CapitalEventHandlerFactory []
  (setv #^ (get list CapitalEventHandler) capitalEventHandlerArray (* [None] 10))
  (defn [staticmethod] _static_init []
    (for [index (range (if (and (<= (setx _jw (- (len CapitalEventHandlerFactory.capitalEventHandlerArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (CapitalEventHandlerFactory.capitalEventHandlerArray.__setitem__ index (CapitalEventHandler)))
    None)
  (defn [staticmethod] getInstance [#^ Group groupInterface]
    (import org.allbinary.game.identification.Group [Group])
    (setv groupId (int (groupInterface.getGroupId)))
    (return (get CapitalEventHandlerFactory.capitalEventHandlerArray groupId)))
  (defn [staticmethod] removeAll []
    (for [index (range (if (and (<= (setx _jw (- (len CapitalEventHandlerFactory.capitalEventHandlerArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (. (get CapitalEventHandlerFactory.capitalEventHandlerArray index) (removeAllListeners)))
    None))

; from org.allbinary.game.identification.Group import Group
(CapitalEventHandlerFactory._static_init)

