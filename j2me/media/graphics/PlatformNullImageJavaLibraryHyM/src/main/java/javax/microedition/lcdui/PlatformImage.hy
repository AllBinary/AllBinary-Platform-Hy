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
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
;PlatformNullImageJavaLibrary
(defclass PlatformImage []
  (defn getImage [self #^ object graphicsSurface2]
    (import javax.microedition.lcdui.NullImage [NullImage])
    (return NullImage.NULL_IMAGE))
  (defn getSurfaceWidth [self #^ object graphicsSurface2 #^ int width]
    (return width))
  (defn getSurfaceHeight [self #^ object graphicsSurface2 #^ int height]
    (return height))
  (defn getWidth [self #^ Image image #^ int width]
    (return width))
  (defn getHeight [self #^ Image image #^ int height]
    (return height))
  (defn getGraphics [self #^ object graphicsSurface #^ int width #^ int height #^ Image image]
    (raise (RuntimeError)))
  (defn drawImage [self #^ Image image #^ int x #^ int y #^ int anchor #^ Graphics g2 #^ object g]
    None)
  (defn drawRegion [self #^ Image image #^ int x_src #^ int y_src #^ int width #^ int height #^ int transform #^ int x_dst #^ int y_dst #^ int anchor #^ Graphics g]
    None)
  (defn getRGB [self #^ (get list int) argb #^ int offset #^ int scanlength #^ int x #^ int y #^ int width #^ int height #^ Image image]
    None)
  (defn setRGB [self #^ (get list int) argb #^ int offset #^ int scanlength #^ int x #^ int y #^ int width #^ int height #^ Image image]
    None)
  (defn getData [self #^ Image image]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (. (NullUtil.getInstance) NULL_INT_ARRAY))))

; from org.allbinary.logic.NullUtil import NullUtil

