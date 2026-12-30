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
; package org.allbinary.input.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InputImageType []
  (setv #^ HashMap hashMap None)
  (setv #^ BasicArrayList TYPE_VECTOR None)
  (setv #^ InputImageType CAPTURE None)
  (setv #^ InputImageType COMPARISON None)
  (setv #^ InputImageType MOTION None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "index" (vars self))
      (setv self.index 0))
    None)
  (defn __init__ [self #^ str name #^ int index]
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.index index)
    (InputImageType.TYPE_VECTOR.add self)
    (InputImageType.hashMap.put (self.getName) self)
    None)
  (defn toString [self]
    (return (+ "ImageType: " (if (is-not (setx _js (self.getName)) None) _js "null"))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getName [self]
    (return self.name))
  (defn [staticmethod] getInstance [#^ str imageTypeString]
    (return (InputImageType.hashMap.get imageTypeString)))
  (defn [staticmethod] getAllAsVector []
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return InputImageType.TYPE_VECTOR))
  (defn getIndex [self]
    (return self.index)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
(defn _InputImageType_hashMap []
  (import java.util.HashMap [HashMap])
  (import org.allbinary.logic.StdUtil [StdUtil])
  (return (. (StdUtil.getInstance) (createHashMap))))

(lazy_static InputImageType "hashMap" _InputImageType_hashMap)
(defn _InputImageType_TYPE_VECTOR []
  (import org.allbinary.util.BasicArrayList [BasicArrayList])
  (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
  (return (BasicArrayListD)))

(lazy_static InputImageType "TYPE_VECTOR" _InputImageType_TYPE_VECTOR)
(defn _InputImageType_CAPTURE []
  (return (InputImageType "Capture" 0)))

(lazy_static InputImageType "CAPTURE" _InputImageType_CAPTURE)
(defn _InputImageType_COMPARISON []
  (return (InputImageType "Comparison" 1)))

(lazy_static InputImageType "COMPARISON" _InputImageType_COMPARISON)
(defn _InputImageType_MOTION []
  (return (InputImageType "Motion" 2)))

(lazy_static InputImageType "MOTION" _InputImageType_MOTION)

