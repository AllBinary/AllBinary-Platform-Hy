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
; package tags
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import tags.CustomTagSupport [CustomTagSupport])
(defclass [java_inherited_overloads] CommandTag [CustomTagSupport]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "tagStrings" None))
    (. (vars self) (setdefault "command" None))
    None)
  (defn _init_fields [self]
    (setv self.tagStrings (TagStrings.getInstance))
    (when (not-in "command" (vars self))
      (setv self.command None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn setCommand [self #^ str command]
    (setv self.command command)
    None)
  (defn getCommand [self]
    (return self.command)))

(import tags.TagStrings [TagStrings])

