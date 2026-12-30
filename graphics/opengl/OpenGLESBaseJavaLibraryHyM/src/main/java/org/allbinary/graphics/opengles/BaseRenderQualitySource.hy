; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.opengles.RenderQualitySource [RenderQualitySource])
; No demo is active unless the game supplies one. 
(defclass BaseRenderQualitySource [RenderQualitySource]
  (defn scene [self]
    (import org.allbinary.graphics.opengles.FrameQuality [FrameQuality])
    (return FrameQuality.NONE))
  (defn targetMs [self]
    (return 33)))


