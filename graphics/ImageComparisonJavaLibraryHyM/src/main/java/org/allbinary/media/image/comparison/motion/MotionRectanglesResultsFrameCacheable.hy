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
; package org.allbinary.media.image.comparison.motion
(import __future__ [annotations])
(import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
(defclass MotionRectanglesResultsFrameCacheable [CacheableInterface]
  (defn _init_fields [self]
    (when (not-in "motionRectangles" (vars self))
      (setv self.motionRectangles None))
    (when (not-in "frame" (vars self))
      (setv self.frame None))
    None)
  (defn __init__ [self motionRectangles frame]
    (__class__._init_fields self)
    (setv self.frame frame)
    (self.setMotionRectangles motionRectangles)
    None)
  (defn getKey [self]
    (return self.frame))
  (defn getMotionRectangles [self]
    (return self.motionRectangles))
  (defn setMotionRectangles [self motionRectangles]
    (setv self.motionRectangles motionRectangles)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))))
    (stringBuffer.append " Frame: ")
    (stringBuffer.append (str (self.getKey)))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker

