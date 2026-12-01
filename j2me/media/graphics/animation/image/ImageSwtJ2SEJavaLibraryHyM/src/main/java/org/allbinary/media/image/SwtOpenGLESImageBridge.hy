; Generated Code Do Not Modify
; package org.allbinary.media.image
; Shares image operations between the SWT and OpenGL implementations. 
(import __future__ [annotations])
(defclass SwtOpenGLESImageBridge []
  (defn __init__ [self]
    None)
  (defn [staticmethod] addImage [util image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.opengles.OpenGLUtil [OpenGLUtil])
    (return (util.addImage image)))
  (defn [staticmethod] isCustomScaling [util image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLESImageExclusionUtil [OpenGLESImageExclusionUtil])
    (return (util.isCustomScaling image)))
  (defn [staticmethod] getOpenGLESImage [image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (return image))
  (defn [staticmethod] getBitmapImage [image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (return (image.openGLBitmap.getImage)))
  (defn [staticmethod] asImage [image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (return image)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.opengles.OpenGLUtil import OpenGLUtil
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
; from org.allbinary.image.opengles.OpenGLESImageExclusionUtil import OpenGLESImageExclusionUtil

