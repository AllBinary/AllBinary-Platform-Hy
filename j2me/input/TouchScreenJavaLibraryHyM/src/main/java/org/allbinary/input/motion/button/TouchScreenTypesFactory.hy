; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TouchScreenTypesFactory []
  (setv #^ TouchScreenTypesFactory instance None)
  (defn _init_fields [self]
    (setv self.FINGER (TouchScreenType "Finger"))
    (setv self.NOTOUCH (TouchScreenType "No Touch"))
    (setv self.STYLUS (TouchScreenType "Stylus"))
    (setv self.UNDEFINED (TouchScreenType "Undefined"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return TouchScreenTypesFactory.instance)))

(import org.allbinary.input.motion.button.TouchScreenType [TouchScreenType])
(defn _TouchScreenTypesFactory_instance []
  (return (TouchScreenTypesFactory)))

(lazy_static TouchScreenTypesFactory "instance" _TouchScreenTypesFactory_instance)

