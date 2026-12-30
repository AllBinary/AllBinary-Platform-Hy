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
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CommandFormColors []
  (setv #^ CommandFormColors instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (setv self.textBasicColor (. (BasicColorFactory.getInstance) NULL_COLOR))
    (setv self.buttonBasicColor (. (BasicColorFactory.getInstance) NULL_COLOR))
    (setv self.selectedButtonBasicColor (. (BasicColorFactory.getInstance) NULL_COLOR))
    None)
  (defn [staticmethod] getInstance []
    (return CommandFormColors.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn set [self #^ BasicColor textBasicColor #^ BasicColor buttonBasicColor #^ BasicColor selectedButtonBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.textBasicColor textBasicColor)
    (setv self.buttonBasicColor buttonBasicColor)
    (setv self.selectedButtonBasicColor selectedButtonBasicColor)
    None)
  (defn isSet [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (return (is-not self.textBasicColor (. (BasicColorFactory.getInstance) NULL_COLOR))))
  (defn getTextBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.textBasicColor))
  (defn getButtonBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.buttonBasicColor))
  (defn getSelectedButtonBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.selectedButtonBasicColor)))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
(defn _CommandFormColors_instance []
  (return (CommandFormColors)))

(lazy_static CommandFormColors "instance" _CommandFormColors_instance)

