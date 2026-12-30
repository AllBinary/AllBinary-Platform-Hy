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
; package org.allbinary.image.gui
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.swing.ImageIcon import ImageIcon
(defclass [java_inherited_overloads] ImageIconUnique [ImageIcon]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "id" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "id" (vars self))
      (setv self.id 0))
    None)
  (defn __init__ [self #^ BufferedImage bufferedImage #^ int index]
    (__class__._java_defaults self)
    (. (super) (__init__ bufferedImage))
    (__class__._init_fields self)
    (self.setId index)
    None)
  (defn getId [self]
    (return self.id))
  (defn setId [self #^ int id]
    (setv self.id id)
    None))

; from java.awt.image.BufferedImage import BufferedImage

