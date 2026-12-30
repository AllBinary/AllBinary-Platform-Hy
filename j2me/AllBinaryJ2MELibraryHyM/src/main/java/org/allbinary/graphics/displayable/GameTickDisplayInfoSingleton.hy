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
; package org.allbinary.graphics.displayable
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameTickDisplayInfoSingleton []
  (setv #^ GameTickDisplayInfoSingleton instance None)
  (defn _init_fields [self]
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv self.lastWidth (self.displayInfoSingleton.getLastWidth))
    (setv self.lastHeight (self.displayInfoSingleton.getLastHeight))
    (setv self.lastHalfWidth (self.displayInfoSingleton.getLastHalfWidth))
    (setv self.lastHalfHeight (self.displayInfoSingleton.getLastHalfHeight))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameTickDisplayInfoSingleton.instance))
  (defn update [self]
    (setv self.lastWidth (self.displayInfoSingleton.getLastWidth))
    (setv self.lastHeight (self.displayInfoSingleton.getLastHeight))
    (setv self.lastHalfWidth (self.displayInfoSingleton.getLastHalfWidth))
    (setv self.lastHalfHeight (self.displayInfoSingleton.getLastHalfHeight))
    None)
  (defn getLastWidth [self]
    (return self.lastWidth))
  (defn getLastHeight [self]
    (return self.lastHeight))
  (defn getLastHalfWidth [self]
    (return self.lastHalfWidth))
  (defn getLastHalfHeight [self]
    (return self.lastHalfHeight)))

(import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
(defn _GameTickDisplayInfoSingleton_instance []
  (return (GameTickDisplayInfoSingleton)))

(lazy_static GameTickDisplayInfoSingleton "instance" _GameTickDisplayInfoSingleton_instance)

