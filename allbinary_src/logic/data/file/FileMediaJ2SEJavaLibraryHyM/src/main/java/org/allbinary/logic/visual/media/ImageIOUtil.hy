; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media
(import __future__ [annotations])
(defclass ImageIOUtil []
  (defn [staticmethod] read [file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (return (ImageIO.read (AbFileNativeUtil.get file))))
  (defn [staticmethod] write [renderedImage name file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (return (ImageIO.write renderedImage name (AbFileNativeUtil.get file)))))

; from java.awt.image.BufferedImage import BufferedImage
; from java.awt.image.RenderedImage import RenderedImage
; from javax.imageio.ImageIO import ImageIO
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.AbFileNativeUtil import AbFileNativeUtil

