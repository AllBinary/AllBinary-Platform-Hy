; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ImageIOUtil []
  (defn [staticmethod] read [#^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (return (ImageIO.read (AbFileNativeUtil.get file))))
  (defn [staticmethod] write [#^ RenderedImage renderedImage #^ str name #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (return (ImageIO.write renderedImage name (AbFileNativeUtil.get file)))))

; from java.awt.image.BufferedImage import BufferedImage
; from java.awt.image.RenderedImage import RenderedImage
; from javax.imageio.ImageIO import ImageIO
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.AbFileNativeUtil import AbFileNativeUtil

