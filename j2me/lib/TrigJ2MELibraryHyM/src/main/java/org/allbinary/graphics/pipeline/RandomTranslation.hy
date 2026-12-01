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
; package org.allbinary.graphics.pipeline
(import __future__ [annotations])
(defclass RandomTranslation []
  (defn [staticmethod] getInstance [vector howMuch]
    (import org.allbinary.graphics.pipeline.BasicGraphicsPipeline [BasicGraphicsPipeline])
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv myRandomFactory (MyRandomFactory.getInstance))
    (setv x (- (myRandomFactory.getNextInt howMuch)))
    (setv y (myRandomFactory.getNextInt howMuch))
    (setv graphicsPipe (BasicGraphicsPipeline vector))
    (graphicsPipe.createMatrix)
    (graphicsPipe.translate x y)
    (return (graphicsPipe.getMatrix))))

; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.util.BasicArrayList import BasicArrayList

