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
; package org.allbinary.logic.visual.dhtml.html.head.meta
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass HtmlMetaAttributeData []
  (defn _init_fields [self]
    (when (not-in "id" (vars self))
      (setv self.id 0))
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self #^ int id #^ str value]
    (__class__._init_fields self)
    (setv self.name value)
    (setv self.id id)
    None)
  (defn equals [self #^ HtmlMetaAttributeData htmlMetaAttributeData]
    (if (= htmlMetaAttributeData.id self.id)
      (return True)
      (return False))
    None)
  (defn __eq__ [self #^ object other]
    (return (self.equals other)))
  (setv __hash__ object.__hash__)
  (defn toString [self]
    (return self.name))
  (defn __str__ [self]
    (return (self.toString))))


