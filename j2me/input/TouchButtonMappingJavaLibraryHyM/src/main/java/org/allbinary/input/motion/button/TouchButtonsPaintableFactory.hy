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
(defclass TouchButtonsPaintableFactory []
  (defn [staticmethod] getInstance [basicColor]
    (import org.allbinary.input.motion.button.TouchButtonsPaintable [TouchButtonsPaintable])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return (TouchButtonsPaintable basicColor))))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.paint.Paintable import Paintable

