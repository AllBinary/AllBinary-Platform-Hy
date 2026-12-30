; 
; To change this license header, choose License Headers in Project Properties. 
; To change this template file, choose Tools | Templates 
; and open the template in the editor.  
; Generated Code Do Not Modify
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImagePersistanceUtil []
  (setv #^ ImagePersistanceUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ImagePersistanceUtil.instance))
  (defn saveWithBatik [self #^ AbFile file #^ BufferedImage bufferedImage]
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.apache.batik.ext.awt.image.codec.png.PNGImageWriter [PNGImageWriter])
    (setv batikPNGImageWriter (PNGImageWriter))
    (setv fileOutputStream (AbFileOutputStream.createFromAbFile file))
    (try
      (batikPNGImageWriter.writeImage bufferedImage fileOutputStream)
      (finally
        (fileOutputStream.flush)
        (. (StreamUtil.getInstance) (close fileOutputStream))))
    (self.logUtil.putF (+ "Wrote Image: " (if (is-not (setx _js (file.getAbsolutePath)) None) _js "null")) self self.commonStrings.SAVE)
    None)
  (defn saveWithImageIO_j2_1 [self #^ str filePath #^ BufferedImage bufferedImage]
    (import java.io.File [File])
    ((if (= (. (type self) __name__) "ImagePersistanceUtil") (getattr self "saveWithImageIO_j2_2" self.saveWithImageIO) self.saveWithImageIO) (File filePath) bufferedImage)
    None)
  (defn saveWithImageIO_j2_2 [self #^ File file #^ BufferedImage bufferedImage]
    (import java.io.File [File])
    (import java.util.Iterator [Iterator])
    (setv writer None)
    (setv ios None)
    (try
      (setv iter (ImageIO.getImageWritersByFormatName "jpeg"))
      (when (not (java_predicate iter "hasNext"))
        (self.logUtil.putF "Unable to save image to jpeg file type." self self.commonStrings.SAVE)
        (return))
      (setv writer (iter.next))
      (setv ios (ImageIO.createImageOutputStream file))
      (writer.setOutput ios)
      (setv iwp (writer.getDefaultWriteParam))
      (iwp.setCompressionMode ImageWriteParam.MODE_EXPLICIT)
      (iwp.setCompressionQuality 0.95)
      (writer.write None (IIOImage bufferedImage None None) iwp)
      (self.logUtil.putF (+ "Wrote Image: " (if (is-not (setx _js (file.getAbsolutePath)) None) _js "null")) self self.commonStrings.SAVE)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.SAVE e))
      (finally
        (try
          (when (is-not ios None)
            (ios.flush)
            (try
              (when (is-not ios None)
                (self.logUtil.putF (str ios) ios self.commonStrings.CLOSE)
                (ios.close))
              (except [e Exception]
                (self.logUtil.put self.commonStrings.EXCEPTION ios self.commonStrings.CLOSE e))))
          (when (is-not writer None)
            (writer.dispose))
          (except [e2 OSError]
            (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.SAVE e2)))))
    None)
  (defn saveWithImageIO [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "BufferedImage")))))
      (return ((. (get __class__.__dict__ "saveWithImageIO_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "saveWithImageIO_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "saveWithImageIO_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (saveWithImageIO #* args)))))

; from java.awt.image.BufferedImage import BufferedImage
; from java.io.File import File
; from java.io.IOException import IOException
; from java.util.Iterator import Iterator
; from javax.imageio.IIOImage import IIOImage
; from javax.imageio.ImageIO import ImageIO
; from javax.imageio.ImageWriteParam import ImageWriteParam
; from javax.imageio.ImageWriter import ImageWriter
; from javax.imageio.stream.ImageOutputStream import ImageOutputStream
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbFileOutputStream import AbFileOutputStream
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.apache.batik.ext.awt.image.codec.png.PNGImageWriter import PNGImageWriter
(defn _ImagePersistanceUtil_instance []
  (return (ImagePersistanceUtil)))

(lazy_static ImagePersistanceUtil "instance" _ImagePersistanceUtil_instance)

