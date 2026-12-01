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
(defclass TouchButtonsPaintableCompositeFactory []
  (defn [staticmethod] getInstance [inputMappingInterface basicColor]
    (import org.allbinary.input.motion.button.TouchButtonsPaintableComposite [TouchButtonsPaintableComposite])
    (import org.allbinary.game.input.mapping.InputMappingInterface [InputMappingInterface])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.paint.ProcessPaintable [ProcessPaintable])
    (return (TouchButtonsPaintableComposite inputMappingInterface basicColor))))

; from org.allbinary.game.input.mapping.InputMappingInterface import InputMappingInterface
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.paint.ProcessPaintable import ProcessPaintable

