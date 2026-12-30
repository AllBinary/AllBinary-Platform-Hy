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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.motion.button.TouchButtonResource [TouchButtonResource])
(defclass [java_inherited_overloads] TouchButtonGenericActionResource [TouchButtonResource]
  (setv #^ TouchButtonResource instance None)
  (defn [staticmethod] getInstance []
    (return TouchButtonGenericActionResource.instance))
  (defn __init__ [self]
    (. (super) (__init__ "/touch_button_generic_action_64_by_64.png" "/touch_button_generic_action_hint_64_by_64.png"))
    None))

(defn _TouchButtonGenericActionResource_instance []
  (return (TouchButtonGenericActionResource)))

(lazy_static TouchButtonGenericActionResource "instance" _TouchButtonGenericActionResource_instance)

