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
; package org.allbinary.graphics.j2me.workarea.tools
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.j2me.workarea.tools.PointsInterface [PointsInterface])
(defclass Points [PointsInterface]
  (defn _init_fields [self]
    (when (not-in "pointVector" (vars self))
      (setv self.pointVector None))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.pointVector (BasicArrayListD))
    None)
  (defn init [self]
    (self.pointVector.clear)
    None)
  (defn getPoints [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.pointVector))
  (defn addPoints [self #^ BasicArrayList vector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.pointVector.addAll2 vector)
    None)
  (defn isValid [self]
    (if (> (self.pointVector.size) 1)
      (return True)
      (return False))
    None)
  (defn getSize [self]
    (return (self.pointVector.size))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

