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
; package org.allbinary.input.automation.module
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass TestInputAutomationWorker []
  (defn _init_fields [self]
    (when (not-in "captureWorker" (vars self))
      (setv self.captureWorker None))
    (when (not-in "imageComparisonWorker" (vars self))
      (setv self.imageComparisonWorker None))
    (when (not-in "motionRectanglesWorker" (vars self))
      (setv self.motionRectanglesWorker None))
    (when (not-in "changedPixelsImageComparisonResultsWorker" (vars self))
      (setv self.changedPixelsImageComparisonResultsWorker None))
    (when (not-in "saveMotionRectanglesAsImagesWorker" (vars self))
      (setv self.saveMotionRectanglesAsImagesWorker None))
    (when (not-in "moveMouseToFirstMotionRectanglesResultsWorker" (vars self))
      (setv self.moveMouseToFirstMotionRectanglesResultsWorker None))
    None)
  (defn __init__ [self]
    (import org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker [ScreenCaptureImagesWorker])
    (import org.allbinary.media.image.comparison.SaveImageComparisonWorker [SaveImageComparisonWorker])
    (import org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker [SaveMotionRectanglesResultsWorker])
    (import org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker [TestInputForMotionRectanglesResultsWorker])
    (__class__._init_fields self)
    (setv self.captureWorker (ScreenCaptureImagesWorker))
    (setv self.changedPixelsImageComparisonResultsWorker (SaveImageComparisonWorker))
    (setv self.saveMotionRectanglesAsImagesWorker (SaveMotionRectanglesResultsWorker))
    (setv self.moveMouseToFirstMotionRectanglesResultsWorker (TestInputForMotionRectanglesResultsWorker))
    (self.motionRectanglesWorker.addListenerInterface self.saveMotionRectanglesAsImagesWorker)
    (self.motionRectanglesWorker.addListenerInterface self.moveMouseToFirstMotionRectanglesResultsWorker)
    (self.imageComparisonWorker.addListenerInterface self.changedPixelsImageComparisonResultsWorker)
    (self.imageComparisonWorker.addListenerInterface self.motionRectanglesWorker)
    (self.captureWorker.addListenerInterface self.imageComparisonWorker)
    None))

; from org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker import ScreenCaptureImagesWorker
; from org.allbinary.media.image.comparison.ImageComparisonWorker import ImageComparisonWorker
; from org.allbinary.media.image.comparison.SaveImageComparisonWorker import SaveImageComparisonWorker
; from org.allbinary.media.image.comparison.motion.MotionRectanglesWorker import MotionRectanglesWorker
; from org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker import SaveMotionRectanglesResultsWorker
; from org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker import TestInputForMotionRectanglesResultsWorker

