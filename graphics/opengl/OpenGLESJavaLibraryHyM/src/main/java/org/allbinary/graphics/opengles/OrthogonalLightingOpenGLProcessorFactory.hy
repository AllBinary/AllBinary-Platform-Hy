; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OrthogonalLightingOpenGLProcessorFactory []
  (setv #^ OrthogonalLightingOpenGLProcessorFactory instance None)
  (defn _init_fields [self]
    (setv self.sceneLightingOrthogonalModeOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.sceneLightsOrthogonalModeOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return OrthogonalLightingOpenGLProcessorFactory.instance)))

(import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory [NullOpenGLProcessorFactory])
(defn _OrthogonalLightingOpenGLProcessorFactory_instance []
  (return (OrthogonalLightingOpenGLProcessorFactory)))

(lazy_static OrthogonalLightingOpenGLProcessorFactory "instance" _OrthogonalLightingOpenGLProcessorFactory_instance)

