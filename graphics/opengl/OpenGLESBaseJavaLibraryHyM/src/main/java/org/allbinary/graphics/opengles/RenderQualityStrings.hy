; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RenderQualityStrings []
  (setv #^ RenderQualityStrings INSTANCE None)
  (defn _init_fields [self]
    (setv self.JOGL "JOGL")
    (setv self.DETAIL "detail")
    (setv self.CAMERA_BACK "cameraBack")
    (setv self.CAR_GLOW "carGlow")
    (setv self.SAMPLER "myTexture")
    (setv self.LIGHT_POSITION "lightPos")
    (setv self.LIGHT_COLOR "lightColor")
    (setv self.CAMERA_POSITION "cameraPos")
    (setv self.DIMENSION_SEPARATOR "x")
    (setv self.BEGIN_METHOD "begin")
    (setv self.LINKED_PROGRAM " linked=true program=")
    (setv self.SHADER_LABEL " shader=")
    (setv self.CREATE_METHOD "create")
    (setv self.LINK_FAILURE "Failed to link ")
    (setv self.ES3_REQUIRED "Expected an ES 3 context, got major version ")
    (setv self.LEGACY_CACHED " quality=Legacy cached=true")
    (setv self.AUTOMATIC_METHOD "automatic")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return RenderQualityStrings.INSTANCE)))

(defn _RenderQualityStrings_INSTANCE []
  (return (RenderQualityStrings)))

(lazy_static RenderQualityStrings "INSTANCE" _RenderQualityStrings_INSTANCE)

