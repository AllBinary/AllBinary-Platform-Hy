; Generated Code Do Not Modify
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Shares image operations between the SWT and OpenGL implementations. 
(defclass SwtOpenGLESImageBridge []
  (defn __init__ [self]
    None)
  (defn [staticmethod] addImage [#^ OpenGLUtil util #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.opengles.OpenGLUtil [OpenGLUtil])
    (return (util.addImage image)))
  (defn [staticmethod] isCustomScaling [#^ OpenGLESImageExclusionUtil util #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLESImageExclusionUtil [OpenGLESImageExclusionUtil])
    (return (util.isCustomScaling image)))
  (defn [staticmethod] getOpenGLESImage [#^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (return image))
  (defn [staticmethod] getBitmapImage [#^ OpenGLESImage image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (return (image.openGLBitmap.getImage)))
  (defn [staticmethod] asImage [#^ OpenGLESImage image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (return image)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.opengles.OpenGLUtil import OpenGLUtil
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
; from org.allbinary.image.opengles.OpenGLESImageExclusionUtil import OpenGLESImageExclusionUtil

