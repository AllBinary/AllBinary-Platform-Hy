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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TouchButtonsBuilderFactory []
  (setv #^ TouchButtonsBuilderFactory NO_TOUCH_BUTTON_BUILDER_FACTORY None)
  (defn getInstance [self]
    (import org.allbinary.input.motion.button.NoButtonsTouchInputFactory [NoButtonsTouchInputFactory])
    (return (NoButtonsTouchInputFactory.getInstance))))

(defn _TouchButtonsBuilderFactory_NO_TOUCH_BUTTON_BUILDER_FACTORY []
  (return (TouchButtonsBuilderFactory)))

(lazy_static TouchButtonsBuilderFactory "NO_TOUCH_BUTTON_BUILDER_FACTORY" _TouchButtonsBuilderFactory_NO_TOUCH_BUTTON_BUILDER_FACTORY)

