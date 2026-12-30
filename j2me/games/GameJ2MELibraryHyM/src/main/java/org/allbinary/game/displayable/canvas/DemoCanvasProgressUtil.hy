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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass DemoCanvasProgressUtil []
  (defn [staticmethod] showProgress [#^ DemoCanvas demoCanvas]
    (DemoCanvasProgressUtil.showProgressOptionallyInTheBackground demoCanvas False)
    None)
  (defn [staticmethod] showProgressOptionallyInTheBackground [#^ DemoCanvas demoCanvas #^ bool background]
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.paint.PaintableComposite [PaintableComposite])
    (import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (progressCanvas.startBackground background)
    (setv paintableArray (* [None] 2))
    (setv (get paintableArray 0) progressCanvas)
    (setv (get paintableArray 1) (demoCanvas.getDefaultPaintableInterface))
    (demoCanvas.setDefaultPaintableInterface (PaintableComposite paintableArray))
    (demoCanvas.setPaintableInterface (demoCanvas.getDefaultPaintableInterface))
    None))

; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.graphics.paint.PaintableComposite import PaintableComposite
; from org.allbinary.graphics.paint.PaintableInterface import PaintableInterface

