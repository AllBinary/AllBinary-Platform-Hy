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
; package org.allbinary.input.automation.module.generic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass GenericProfileCaptureWorkerFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [#^ GenericProfile genericProfile]
    (import org.allbinary.input.automation.module.generic.SavedCaptureImagesWorker [SavedCaptureImagesWorker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType [GenericProfileDataWorkerType])
    (import org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType [SavedCaptureGenericProfileDataWorkerType])
    (import org.allbinary.input.media.image.capture.CaptureWorkerInterface [CaptureWorkerInterface])
    (import org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker [ScreenCaptureImagesWorker])
    (setv vector (genericProfile.getGenericProfileDataWorkerTypeVector))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv genericProfileDataWorkerType (vector.get index))
      (cond
        (is genericProfileDataWorkerType GenericProfileDataWorkerType.SCREEN_CAPTURE)
          (return (ScreenCaptureImagesWorker))
        (is genericProfileDataWorkerType GenericProfileDataWorkerType.SAVED_CAPTURE)
          (return (SavedCaptureImagesWorker genericProfileDataWorkerType))))
    (raise (Exception "No CaptureWorkerInterface specified in GenericProfile"))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile import GenericProfile
; from org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType import GenericProfileDataWorkerType
; from org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType import SavedCaptureGenericProfileDataWorkerType
; from org.allbinary.input.media.image.capture.CaptureWorkerInterface import CaptureWorkerInterface
; from org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker import ScreenCaptureImagesWorker

