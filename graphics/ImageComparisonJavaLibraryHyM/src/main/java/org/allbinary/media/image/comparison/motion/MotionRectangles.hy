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
(defclass MotionRectangles []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "rectangleVector" (vars self))
      (setv self.rectangleVector None))
    (when (not-in "imageComparisonResult" (vars self))
      (setv self.imageComparisonResult None))
    (setv self.MAX_PIXEL_DISTANCE_THRESHOLD 2)
    None)
  (defn __init__ [self #^ str name #^ ImageComparisonResult imageComparisonResult]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.media.image.comparison.ImageComparisonResult [ImageComparisonResult])
    (__class__._init_fields self)
    (setv self.name name)
    (self.setImageComparisonResult imageComparisonResult)
    (self.setVector (BasicArrayListD))
    None)
  (defn getVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.rectangleVector))
  (defn setVector [self #^ BasicArrayList rectangleVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.rectangleVector rectangleVector)
    None)
  (defn getName [self]
    (return self.name))
  (defn getImageComparisonResult [self]
    (import org.allbinary.media.image.comparison.ImageComparisonResult [ImageComparisonResult])
    (return self.imageComparisonResult))
  (defn setImageComparisonResult [self #^ ImageComparisonResult imageComparisonResult]
    (import org.allbinary.media.image.comparison.ImageComparisonResult [ImageComparisonResult])
    (setv self.imageComparisonResult imageComparisonResult)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.media.image.comparison.ImageComparisonResult import ImageComparisonResult

