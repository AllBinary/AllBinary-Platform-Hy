; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media
(import __future__ [annotations])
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

