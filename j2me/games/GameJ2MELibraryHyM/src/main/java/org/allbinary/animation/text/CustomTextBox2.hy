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
; package org.allbinary.animation.text
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.item.CustomTextBox [CustomTextBox])
(defclass [java_inherited_overloads] CustomTextBox2 [CustomTextBox]
  (defn __init__ [self #^ CommandListener cmdListener #^ str label #^ str text #^ int maxSize #^ int constraints #^ Font font #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ cmdListener label text maxSize constraints font backgroundBasicColor foregroundBasicColor))
    (. (self.getTextFieldItem) (setFocus True))
    None))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Font import Font
; from org.allbinary.graphics.color.BasicColor import BasicColor

