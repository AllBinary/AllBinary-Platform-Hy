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
; package org.allbinary.media.image.cache
(import __future__ [annotations])
(import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
(defclass BufferedImageFrameCacheable [CacheableInterface]
  (defn _init_fields [self]
    (when (not-in "frame" (vars self))
      (setv self.frame None))
    (when (not-in "bufferedImage" (vars self))
      (setv self.bufferedImage None))
    None)
  (defn __init__ [self bufferedImage frame]
    (__class__._init_fields self)
    (setv self.frame frame)
    (self.setBufferedImage bufferedImage)
    None)
  (defn getKey [self]
    (return self.frame))
  (defn getBufferedImage [self]
    (return self.bufferedImage))
  (defn setBufferedImage [self bufferedImage]
    (setv self.bufferedImage bufferedImage)
    None)
  (defn getFrame [self]
    (return self.frame))
  (defn setFrame [self frame]
    (setv self.frame frame)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))))
    (stringBuffer.append " Frame: ")
    (stringBuffer.appendlong (self.getFrame))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.logic.string.StringMaker import StringMaker

