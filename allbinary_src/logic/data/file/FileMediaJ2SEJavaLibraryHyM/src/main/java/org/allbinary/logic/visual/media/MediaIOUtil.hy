; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MediaIOUtil []
  (setv #^ MediaIOUtil instance None)
  (defn [staticmethod] getInstance []
    (return MediaIOUtil.instance))
  (defn getReaderFormatNames [self]
    (return (ImageIO.getReaderFormatNames)))
  (defn getWriterFormatNames [self]
    (return (ImageIO.getWriterFormatNames))))

; from javax.imageio.ImageIO import ImageIO
(defn _MediaIOUtil_instance []
  (return (MediaIOUtil)))

(lazy_static MediaIOUtil "instance" _MediaIOUtil_instance)

