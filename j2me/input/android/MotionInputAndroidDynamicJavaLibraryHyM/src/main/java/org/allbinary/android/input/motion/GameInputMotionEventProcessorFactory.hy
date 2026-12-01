;
; AllBinary Open License Version 1
; Copyright (c) 2009 AllBinary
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
; package org.allbinary.android.input.motion
(import __future__ [annotations])
(defclass GameInputMotionEventProcessorFactory []
  (defn [staticmethod] getInstance []
    (import org.allbinary.android.AndroidInfoFactory [AndroidInfoFactory])
    (import org.allbinary.android.input.motion.api1.GameInputMotionEventProcessorAPI1 [GameInputMotionEventProcessorAPI1])
    (import org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5 [GameInputMotionEventProcessorAPI5])
    (setv SDK_VERSION (. (AndroidInfoFactory.getInstance) (getVersion)))
    (if (<= SDK_VERSION 4)
      (return (GameInputMotionEventProcessorAPI1.getInstance))
      (return (GameInputMotionEventProcessorAPI5.getInstance)))
    None))

; from org.allbinary.android.AndroidInfoFactory import AndroidInfoFactory
; from org.allbinary.android.input.motion.api1.GameInputMotionEventProcessorAPI1 import GameInputMotionEventProcessorAPI1
; from org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5 import GameInputMotionEventProcessorAPI5

