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
; package org.allbinary.graphics.form.item.validation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.form.item.validation.TextFieldItemValidator [TextFieldItemValidator])
(defclass [java_inherited_overloads] PasswordValidator [TextFieldItemValidator]
  (defn __init__ [self textFieldItem min max allowOnEmpty]
    (import org.allbinary.graphics.form.item.ABTextFieldItem [ABTextFieldItem])
    (. (super) (__init__ textFieldItem min max allowOnEmpty))
    None))

; from org.allbinary.graphics.form.item.ABTextFieldItem import ABTextFieldItem

