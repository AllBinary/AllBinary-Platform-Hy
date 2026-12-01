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
; package org.allbinary.input.motion.gesture.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MotionGestureConfigurationFactory []
  (setv #^ MotionGestureConfiguration config None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (return MotionGestureConfigurationFactory.config)))

(defn _MotionGestureConfigurationFactory_config []
  (import org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration [MotionGestureConfiguration])
  (return (MotionGestureConfiguration)))

(lazy_static MotionGestureConfigurationFactory "config" _MotionGestureConfigurationFactory_config)

