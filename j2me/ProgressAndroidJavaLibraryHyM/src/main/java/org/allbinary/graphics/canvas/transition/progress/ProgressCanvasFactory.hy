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
; package org.allbinary.graphics.canvas.transition.progress
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ProgressCanvasFactory []
  (setv #^ object PROGRESS_FORM_SCREEN None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar [AndroidBasicTitleProgressBar])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (is ProgressCanvasFactory.PROGRESS_FORM_SCREEN (. (NullUtil.getInstance) NULL_OBJECT))
      (setv ProgressCanvasFactory.PROGRESS_FORM_SCREEN (AndroidBasicTitleProgressBar (. (StringUtil.getInstance) EMPTY_STRING) (. (BasicColorFactory.getInstance) BLACK) (. (BasicColorFactory.getInstance) WHITE))))
    (return ProgressCanvasFactory.PROGRESS_FORM_SCREEN))
  (defn [staticmethod] getLazyInstance []
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
    (return (NullPaintable.getInstance))))

; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.PaintableInterface import PaintableInterface
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _ProgressCanvasFactory_PROGRESS_FORM_SCREEN []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static ProgressCanvasFactory "PROGRESS_FORM_SCREEN" _ProgressCanvasFactory_PROGRESS_FORM_SCREEN)

