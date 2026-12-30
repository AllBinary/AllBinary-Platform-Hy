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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CurrentlyPressedTouchButtonSingleton []
  (setv #^ CurrentlyPressedTouchButtonSingleton instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (return CurrentlyPressedTouchButtonSingleton.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn size [self]
    (return (self.list_.size)))
  (defn removeAt [self #^ int index]
    (return (self.list_.removeAt index)))
  (defn remove [self #^ TouchButtonInput touchButtonInput]
    (return (self.list_.remove touchButtonInput)))
  (defn get [self #^ int index]
    (return (get self.list_.objectArray index)))
  (defn contains [self #^ TouchButtonInput touchButtonInput]
    (return (self.list_.contains touchButtonInput)))
  (defn add [self #^ TouchButtonInput touchButtonInput]
    (self.list_.add touchButtonInput)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _CurrentlyPressedTouchButtonSingleton_instance []
  (return (CurrentlyPressedTouchButtonSingleton)))

(lazy_static CurrentlyPressedTouchButtonSingleton "instance" _CurrentlyPressedTouchButtonSingleton_instance)

