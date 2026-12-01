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
; package org.allbinary.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageTypeUtil []
  (setv #^ ImageTypeUtil SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.PNG "png")
    (setv self.JPG "jpg")
    (setv self.GIF "gif")
    (setv self.list_ (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (self.list_.add self.JPG)
    (self.list_.add self.GIF)
    (self.list_.add self.PNG)
    None)
  (defn isSupported [self mediaFileType]
    (setv mediaFileType (mediaFileType.lower))
    (for [index (range (- (self.list_.size) 1) (- 0 1) (- 1))]
      (setv name (self.list_.get index))
      (when (= (- (> mediaFileType name) (< mediaFileType name)) 0)
        (return True)))
    (return False))
  (defn [staticmethod] getInstance []
    (return ImageTypeUtil.SINGLETON)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _ImageTypeUtil_SINGLETON []
  (return (ImageTypeUtil)))

(lazy_static ImageTypeUtil "SINGLETON" _ImageTypeUtil_SINGLETON)

