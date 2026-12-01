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
(defclass GameFeatureImageCacheFactory []
  (defn [staticmethod] getInstance []
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (return (ImageCacheFactory.getInstance)))
  (defn [staticmethod] init []
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (ImageCacheFactory.init)
    None)
  (defn [staticmethod] releaseAll []
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (. (ImageCacheFactory.getInstance) (releaseAll))
    None))


