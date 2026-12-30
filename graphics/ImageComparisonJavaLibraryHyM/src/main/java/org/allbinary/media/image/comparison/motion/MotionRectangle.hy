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
; package org.allbinary.media.image.comparison.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass MotionRectangle [object]
  (defn _init_fields [self]
    (when (not-in "rectangle" (vars self))
      (setv self.rectangle None))
    (when (not-in "pixelDeltaVector" (vars self))
      (setv self.pixelDeltaVector None))
    None)
  (defn __init__ [self #^ Rectangle rectangle]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (self.setRectangle rectangle)
    (self.setPixelDeltaVector (BasicArrayListD))
    None)
  (defn getRectangle [self]
    (return self.rectangle))
  (defn setRectangle [self #^ Rectangle rectangle]
    (setv self.rectangle rectangle)
    None)
  (defn getPixelDeltaVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.pixelDeltaVector))
  (defn setPixelDeltaVector [self #^ BasicArrayList pixelDeltaVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.pixelDeltaVector pixelDeltaVector)
    None)
  (defn clone [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv motionRectangle (MotionRectangle (. (self.getRectangle) (clone))))
    (motionRectangle.setPixelDeltaVector (. (self.getPixelDeltaVector) (clone)))
    (return motionRectangle)))

; from java.awt.Rectangle import Rectangle
; from java.util.Vector import Vector
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

