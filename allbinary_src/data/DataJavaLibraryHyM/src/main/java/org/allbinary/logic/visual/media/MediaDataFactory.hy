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
; package org.allbinary.logic.visual.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MediaDataFactory []
  (setv #^ MediaDataFactory instance None)
  (defn _init_fields [self]
    (setv self.AVI (MediaData "avi"))
    (setv self.BMP (MediaData "bmp"))
    (setv self.CEL (MediaData "cel"))
    (setv self.FITS (MediaData "fits"))
    (setv self.FLI (MediaData "fli"))
    (setv self.GBR (MediaData "gbr"))
    (setv self.GIF (MediaData "gif"))
    (setv self.GIH (MediaData "gih"))
    (setv self.JPG (MediaData "jpg"))
    (setv self.PIX (MediaData "pix"))
    (setv self.PNG (MediaData "png"))
    (setv self.PNM (MediaData "pnm"))
    (setv self.PSD (MediaData "psd"))
    (setv self.PSP (MediaData "psp"))
    (setv self.PS (MediaData "ps"))
    (setv self.SGI (MediaData "SGI"))
    (setv self.SWF (MediaData "swf"))
    (setv self.TGA (MediaData "tga"))
    (setv self.TIFF (MediaData "tiff"))
    (setv self.WMF (MediaData "wmf"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return MediaDataFactory.instance)))

(import org.allbinary.logic.visual.media.MediaData [MediaData])
(defn _MediaDataFactory_instance []
  (return (MediaDataFactory)))

(lazy_static MediaDataFactory "instance" _MediaDataFactory_instance)

