; 
; AllBinary Open License Version 1 
; Copyright (c) 2007 AllBinary 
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
; package org.allbinary.game.input.resource
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.motion.button.TouchButtonResource [TouchButtonResource])
(defclass [java_inherited_overloads] TouchButtonDowngradeResource [TouchButtonResource]
  (setv #^ TouchButtonResource instance None)
  (defn [staticmethod] getInstance []
    (return TouchButtonDowngradeResource.instance))
  (defn __init__ [self]
    (. (super) (__init__ "/touch_button_downgrade_64_by_64.png" "/touch_button_downgrade_hint_64_by_64.png"))
    None))

; from org.allbinary.input.motion.button.TouchButtonBlankResource import TouchButtonBlankResource
(defn _TouchButtonDowngradeResource_instance []
  (return (TouchButtonDowngradeResource)))

(lazy_static TouchButtonDowngradeResource "instance" _TouchButtonDowngradeResource_instance)

