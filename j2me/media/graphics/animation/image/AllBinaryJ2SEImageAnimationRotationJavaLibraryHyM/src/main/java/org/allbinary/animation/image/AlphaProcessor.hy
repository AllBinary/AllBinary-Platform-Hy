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
; package org.allbinary.animation.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.animation.image.ModifierBaseProcessor [ModifierBaseProcessor])
(defclass [java_inherited_overloads] AlphaProcessor [ModifierBaseProcessor]
  (setv #^ AlphaProcessor instanceC None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return AlphaProcessor.instanceC))
  (defn updateAlpha [self #^ ImageModifierUtil imageModifierUtil #^ Image originalImage #^ Image imageToShow #^ int index #^ int alpha]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.media.image.ImageModifierUtil [ImageModifierUtil])
    (imageModifierUtil.setAlpha originalImage imageToShow index alpha)
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.media.image.ImageModifierUtil import ImageModifierUtil
(defn _AlphaProcessor_instanceC []
  (return (AlphaProcessor)))

(lazy_static AlphaProcessor "instanceC" _AlphaProcessor_instanceC)

