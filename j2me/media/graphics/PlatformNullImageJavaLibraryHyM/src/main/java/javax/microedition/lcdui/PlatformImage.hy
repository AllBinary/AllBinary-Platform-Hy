; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package javax.microedition.lcdui
;PlatformNullImageJavaLibrary
(import __future__ [annotations])
(defclass PlatformImage []
  (defn getImage [self graphicsSurface2]
    (import javax.microedition.lcdui.NullImage [NullImage])
    (return NullImage.NULL_IMAGE))
  (defn getSurfaceWidth [self graphicsSurface2 width]
    (return width))
  (defn getSurfaceHeight [self graphicsSurface2 height]
    (return height))
  (defn getWidth [self image width]
    (return width))
  (defn getHeight [self image height]
    (return height))
  (defn getGraphics [self graphicsSurface width height image]
    (raise (RuntimeError)))
  (defn drawImage [self image x y anchor g2 g]
    None)
  (defn drawRegion [self image x_src y_src width height transform x_dst y_dst anchor g]
    None)
  (defn getRGB [self argb offset scanlength x y width height image]
    None)
  (defn setRGB [self argb offset scanlength x y width height image]
    None)
  (defn getData [self image]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (. (NullUtil.getInstance) NULL_INT_ARRAY))))

; from org.allbinary.logic.NullUtil import NullUtil

