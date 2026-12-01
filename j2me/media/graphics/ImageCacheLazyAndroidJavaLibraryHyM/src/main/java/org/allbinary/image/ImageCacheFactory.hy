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
(defclass ImageCacheFactory []
  (setv #^ ImageCache IMAGE_CACHE None)
  (defn [staticmethod] getInstance []
    (return ImageCacheFactory.IMAGE_CACHE))
  (defn [staticmethod] init []
    None))

(defn _ImageCacheFactory_IMAGE_CACHE []
  (import org.allbinary.image.ImageCache [ImageCache])
  (return (ImageCache)))

(lazy_static ImageCacheFactory "IMAGE_CACHE" _ImageCacheFactory_IMAGE_CACHE)

