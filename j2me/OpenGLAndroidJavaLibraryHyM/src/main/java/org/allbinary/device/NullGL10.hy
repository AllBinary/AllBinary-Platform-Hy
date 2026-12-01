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
; package org.allbinary.device
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import javax.microedition.khronos.opengles.GL10 [GL10])
(defclass NullGL10 [GL10]
  (setv #^ NullGL10 NULL_GL10 None)
  (defn glActiveTexture [self texture]
    (return))
  (defn glAlphaFunc [self func ref]
    (return))
  (defn glAlphaFuncx [self func ref]
    None)
  (defn glBindTexture [self target texture]
    (return))
  (defn glBlendFunc [self sfactor dfactor]
    (return))
  (defn glClear [self mask]
    (return))
  (defn glClearColor [self red green blue alpha]
    (return))
  (defn glClearColorx [self red green blue alpha]
    None)
  (defn glClearDepthf [self depth]
    (return))
  (defn glClearDepthx [self depth]
    None)
  (defn glClearStencil [self s]
    (return))
  (defn glClientActiveTexture [self texture]
    (return))
  (defn glColor4f [self red green blue alpha]
    (return))
  (defn glColor4x [self red green blue alpha]
    None)
  (defn glColorMask [self red green blue alpha]
    (return))
  (defn glColorPointer [self size type_ stride pointer]
    (return))
  (defn glCompressedTexImage2D [self target level internalformat width height border imageSize data]
    (return))
  (defn glCompressedTexSubImage2D [self target level xoffset yoffset width height format imageSize data]
    (return))
  (defn glCopyTexImage2D [self target level internalformat x y width height border]
    (return))
  (defn glCopyTexSubImage2D [self target level xoffset yoffset x y width height]
    (return))
  (defn glCullFace [self mode]
    (return))
  (defn glDeleteTextures_j3 [self n textures offset]
    (return))
  (defn glDeleteTextures_j2 [self n textures]
    (return))
  (defn glDeleteTextures [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glDeleteTextures_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glDeleteTextures #* args))))
  (defn glDepthFunc [self func]
    (return))
  (defn glDepthMask [self flag]
    (return))
  (defn glDepthRangef [self zNear zFar]
    (return))
  (defn glDepthRangex [self zNear zFar]
    None)
  (defn glDisable [self cap]
    (return))
  (defn glDisableClientState [self array]
    (return))
  (defn glDrawArrays [self mode first count]
    (return))
  (defn glDrawElements [self mode count type_ indices]
    (return))
  (defn glEnable [self cap]
    (return))
  (defn glEnableClientState [self array]
    (return))
  (defn glFinish [self]
    (return))
  (defn glFlush [self]
    (return))
  (defn glFogf [self pname param]
    (return))
  (defn glFogfv_j3 [self pname params offset]
    (return))
  (defn glFogfv_j2 [self pname params]
    (return))
  (defn glFogfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glFogfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glFogfv #* args))))
  (defn glFogx [self pname param]
    None)
  (defn glFogxv_j3 [self pname params offset]
    None)
  (defn glFogxv_j2 [self pname params]
    None)
  (defn glFogxv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glFogxv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glFogxv #* args))))
  (defn glFrontFace [self mode]
    (return))
  (defn glFrustumf [self left right bottom top zNear zFar]
    (return))
  (defn glFrustumx [self left right bottom top zNear zFar]
    None)
  (defn glGenTextures_j3 [self n textures offset]
    (return))
  (defn glGenTextures_j2 [self n textures]
    (return))
  (defn glGenTextures [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGenTextures_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGenTextures #* args))))
  (defn glGetError [self]
    (return 0))
  (defn glGetIntegerv_j3 [self pname params offset]
    (return))
  (defn glGetIntegerv_j2 [self pname params]
    (return))
  (defn glGetIntegerv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetIntegerv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetIntegerv #* args))))
  (defn glGetString [self name]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn glHint [self target mode]
    (return))
  (defn glLightModelf [self pname param]
    (return))
  (defn glLightModelfv_j3 [self pname params offset]
    (return))
  (defn glLightModelfv_j2 [self pname params]
    (return))
  (defn glLightModelfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightModelfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightModelfv #* args))))
  (defn glLightModelx [self pname param]
    None)
  (defn glLightModelxv_j3 [self pname params offset]
    None)
  (defn glLightModelxv_j2 [self pname params]
    None)
  (defn glLightModelxv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightModelxv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightModelxv #* args))))
  (defn glLightf [self light pname param]
    (return))
  (defn glLightfv_j4 [self light pname params offset]
    (return))
  (defn glLightfv_j3 [self light pname params]
    (return))
  (defn glLightfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightfv #* args))))
  (defn glLightx [self light pname param]
    None)
  (defn glLightxv_j4 [self light pname params offset]
    None)
  (defn glLightxv_j3 [self light pname params]
    None)
  (defn glLightxv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightxv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightxv #* args))))
  (defn glLineWidth [self width]
    (return))
  (defn glLineWidthx [self width]
    None)
  (defn glLoadIdentity [self]
    (return))
  (defn glLoadMatrixf_j2 [self m offset]
    (return))
  (defn glLoadMatrixf_j1 [self m]
    (return))
  (defn glLoadMatrixf [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLoadMatrixf_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLoadMatrixf #* args))))
  (defn glLoadMatrixx_j2 [self m offset]
    None)
  (defn glLoadMatrixx_j1 [self m]
    None)
  (defn glLoadMatrixx [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLoadMatrixx_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLoadMatrixx #* args))))
  (defn glLogicOp [self opcode]
    (return))
  (defn glMaterialf [self face pname param]
    (return))
  (defn glMaterialfv_j4 [self face pname params offset]
    (return))
  (defn glMaterialfv_j3 [self face pname params]
    (return))
  (defn glMaterialfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMaterialfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMaterialfv #* args))))
  (defn glMaterialx [self face pname param]
    None)
  (defn glMaterialxv_j4 [self face pname params offset]
    None)
  (defn glMaterialxv_j3 [self face pname params]
    None)
  (defn glMaterialxv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMaterialxv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMaterialxv #* args))))
  (defn glMatrixMode [self mode]
    (return))
  (defn glMultMatrixf_j2 [self m offset]
    (return))
  (defn glMultMatrixf_j1 [self m]
    (return))
  (defn glMultMatrixf [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMultMatrixf_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMultMatrixf #* args))))
  (defn glMultMatrixx_j2 [self m offset]
    None)
  (defn glMultMatrixx_j1 [self m]
    None)
  (defn glMultMatrixx [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMultMatrixx_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMultMatrixx #* args))))
  (defn glMultiTexCoord4f [self target s t r q]
    (return))
  (defn glMultiTexCoord4x [self target s t r q]
    None)
  (defn glNormal3f [self nx ny nz]
    (return))
  (defn glNormal3x [self nx ny nz]
    None)
  (defn glNormalPointer [self type_ stride pointer]
    (return))
  (defn glOrthof [self left right bottom top zNear zFar]
    (return))
  (defn glOrthox [self left right bottom top zNear zFar]
    None)
  (defn glPixelStorei [self pname param]
    (return))
  (defn glPointSize [self size]
    (return))
  (defn glPointSizex [self size]
    None)
  (defn glPolygonOffset [self factor units]
    (return))
  (defn glPolygonOffsetx [self factor units]
    None)
  (defn glPopMatrix [self]
    (return))
  (defn glPushMatrix [self]
    (return))
  (defn glReadPixels [self x y width height format type_ pixels]
    (return))
  (defn glRotatef [self angle x y z]
    (return))
  (defn glRotatex [self angle x y z]
    (return))
  (defn glSampleCoverage [self value invert]
    (return))
  (defn glSampleCoveragex [self value invert]
    None)
  (defn glScalef [self x y z]
    (return))
  (defn glScalex [self x y z]
    (return))
  (defn glScissor [self x y width height]
    (return))
  (defn glShadeModel [self mode]
    (return))
  (defn glStencilFunc [self func ref mask]
    (return))
  (defn glStencilMask [self mask]
    (return))
  (defn glStencilOp [self fail zfail zpass]
    (return))
  (defn glTexCoordPointer [self size type_ stride pointer]
    (return))
  (defn glTexEnvf [self target pname param]
    (return))
  (defn glTexEnvfv_j4 [self target pname params offset]
    (return))
  (defn glTexEnvfv_j3 [self target pname params]
    (return))
  (defn glTexEnvfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexEnvfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexEnvfv #* args))))
  (defn glTexEnvx [self target pname param]
    None)
  (defn glTexEnvxv_j4 [self target pname params offset]
    None)
  (defn glTexEnvxv_j3 [self target pname params]
    None)
  (defn glTexEnvxv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexEnvxv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexEnvxv #* args))))
  (defn glTexImage2D [self target level internalformat width height border format type_ pixels]
    (return))
  (defn glTexParameterf [self target pname param]
    (return))
  (defn glTexParameterx [self target pname param]
    None)
  (defn glTexSubImage2D [self target level xoffset yoffset width height format type_ pixels]
    (return))
  (defn glTranslatef [self x y z]
    (return))
  (defn glTranslatex [self x y z]
    None)
  (defn glVertexPointer [self size type_ stride pointer]
    (return))
  (defn glViewport [self x y width height]
    (return)))

; from java.nio.Buffer import Buffer
; from java.nio.FloatBuffer import FloatBuffer
; from java.nio.IntBuffer import IntBuffer
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _NullGL10_NULL_GL10 []
  (return (NullGL10)))

(lazy_static NullGL10 "NULL_GL10" _NullGL10_NULL_GL10)

