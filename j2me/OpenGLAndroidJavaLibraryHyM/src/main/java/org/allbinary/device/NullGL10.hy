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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import javax.microedition.khronos.opengles.GL10 [GL10])
(defclass NullGL10 [GL10]
  (setv #^ NullGL10 NULL_GL10 None)
  (defn glActiveTexture [self #^ int texture]
    (return))
  (defn glAlphaFunc [self #^ int func #^ float ref]
    (return))
  (defn glAlphaFuncx [self #^ int func #^ int ref]
    None)
  (defn glBindTexture [self #^ int target #^ int texture]
    (return))
  (defn glBlendFunc [self #^ int sfactor #^ int dfactor]
    (return))
  (defn glClear [self #^ int mask]
    (return))
  (defn glClearColor [self #^ float red #^ float green #^ float blue #^ float alpha]
    (return))
  (defn glClearColorx [self #^ int red #^ int green #^ int blue #^ int alpha]
    None)
  (defn glClearDepthf [self #^ float depth]
    (return))
  (defn glClearDepthx [self #^ int depth]
    None)
  (defn glClearStencil [self #^ int s]
    (return))
  (defn glClientActiveTexture [self #^ int texture]
    (return))
  (defn glColor4f [self #^ float red #^ float green #^ float blue #^ float alpha]
    (return))
  (defn glColor4x [self #^ int red #^ int green #^ int blue #^ int alpha]
    None)
  (defn glColorMask [self #^ bool red #^ bool green #^ bool blue #^ bool alpha]
    (return))
  (defn glColorPointer [self #^ int size #^ int type_ #^ int stride #^ Buffer pointer]
    (import java.nio.Buffer [Buffer])
    (return))
  (defn glCompressedTexImage2D [self #^ int target #^ int level #^ int internalformat #^ int width #^ int height #^ int border #^ int imageSize #^ Buffer data]
    (import java.nio.Buffer [Buffer])
    (return))
  (defn glCompressedTexSubImage2D [self #^ int target #^ int level #^ int xoffset #^ int yoffset #^ int width #^ int height #^ int format #^ int imageSize #^ Buffer data]
    (import java.nio.Buffer [Buffer])
    (return))
  (defn glCopyTexImage2D [self #^ int target #^ int level #^ int internalformat #^ int x #^ int y #^ int width #^ int height #^ int border]
    (return))
  (defn glCopyTexSubImage2D [self #^ int target #^ int level #^ int xoffset #^ int yoffset #^ int x #^ int y #^ int width #^ int height]
    (return))
  (defn glCullFace [self #^ int mode]
    (return))
  (defn glDeleteTextures_j3 [self #^ int n #^ (get list int) textures #^ int offset]
    (return))
  (defn glDeleteTextures_j2 [self #^ int n #^ IntBuffer textures]
    (import java.nio.IntBuffer [IntBuffer])
    (return))
  (defn glDeleteTextures [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glDeleteTextures_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glDeleteTextures #* args))))
  (defn glDepthFunc [self #^ int func]
    (return))
  (defn glDepthMask [self #^ bool flag]
    (return))
  (defn glDepthRangef [self #^ float zNear #^ float zFar]
    (return))
  (defn glDepthRangex [self #^ int zNear #^ int zFar]
    None)
  (defn glDisable [self #^ int cap]
    (return))
  (defn glDisableClientState [self #^ int array]
    (return))
  (defn glDrawArrays [self #^ int mode #^ int first #^ int count]
    (return))
  (defn glDrawElements [self #^ int mode #^ int count #^ int type_ #^ Buffer indices]
    (import java.nio.Buffer [Buffer])
    (return))
  (defn glEnable [self #^ int cap]
    (return))
  (defn glEnableClientState [self #^ int array]
    (return))
  (defn glFinish [self]
    (return))
  (defn glFlush [self]
    (return))
  (defn glFogf [self #^ int pname #^ float param]
    (return))
  (defn glFogfv_j3 [self #^ int pname #^ (get list float) params #^ int offset]
    (return))
  (defn glFogfv_j2 [self #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (return))
  (defn glFogfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glFogfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glFogfv #* args))))
  (defn glFogx [self #^ int pname #^ int param]
    None)
  (defn glFogxv_j3 [self #^ int pname #^ (get list int) params #^ int offset]
    None)
  (defn glFogxv_j2 [self #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    None)
  (defn glFogxv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glFogxv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glFogxv #* args))))
  (defn glFrontFace [self #^ int mode]
    (return))
  (defn glFrustumf [self #^ float left #^ float right #^ float bottom #^ float top #^ float zNear #^ float zFar]
    (return))
  (defn glFrustumx [self #^ int left #^ int right #^ int bottom #^ int top #^ int zNear #^ int zFar]
    None)
  (defn glGenTextures_j3 [self #^ int n #^ (get list int) textures #^ int offset]
    (return))
  (defn glGenTextures_j2 [self #^ int n #^ IntBuffer textures]
    (import java.nio.IntBuffer [IntBuffer])
    (return))
  (defn glGenTextures [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGenTextures_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGenTextures #* args))))
  (defn glGetError [self]
    (return 0))
  (defn glGetIntegerv_j3 [self #^ int pname #^ (get list int) params #^ int offset]
    (return))
  (defn glGetIntegerv_j2 [self #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (return))
  (defn glGetIntegerv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetIntegerv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetIntegerv #* args))))
  (defn glGetString [self #^ int name]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn glHint [self #^ int target #^ int mode]
    (return))
  (defn glLightModelf [self #^ int pname #^ float param]
    (return))
  (defn glLightModelfv_j3 [self #^ int pname #^ (get list float) params #^ int offset]
    (return))
  (defn glLightModelfv_j2 [self #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (return))
  (defn glLightModelfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightModelfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightModelfv #* args))))
  (defn glLightModelx [self #^ int pname #^ int param]
    None)
  (defn glLightModelxv_j3 [self #^ int pname #^ (get list int) params #^ int offset]
    None)
  (defn glLightModelxv_j2 [self #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    None)
  (defn glLightModelxv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightModelxv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightModelxv #* args))))
  (defn glLightf [self #^ int light #^ int pname #^ float param]
    (return))
  (defn glLightfv_j4 [self #^ int light #^ int pname #^ (get list float) params #^ int offset]
    (return))
  (defn glLightfv_j3 [self #^ int light #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (return))
  (defn glLightfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightfv #* args))))
  (defn glLightx [self #^ int light #^ int pname #^ int param]
    None)
  (defn glLightxv_j4 [self #^ int light #^ int pname #^ (get list int) params #^ int offset]
    None)
  (defn glLightxv_j3 [self #^ int light #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    None)
  (defn glLightxv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightxv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightxv #* args))))
  (defn glLineWidth [self #^ float width]
    (return))
  (defn glLineWidthx [self #^ int width]
    None)
  (defn glLoadIdentity [self]
    (return))
  (defn glLoadMatrixf_j2 [self #^ (get list float) m #^ int offset]
    (return))
  (defn glLoadMatrixf_j1 [self #^ FloatBuffer m]
    (import java.nio.FloatBuffer [FloatBuffer])
    (return))
  (defn glLoadMatrixf [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLoadMatrixf_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLoadMatrixf #* args))))
  (defn glLoadMatrixx_j2 [self #^ (get list int) m #^ int offset]
    None)
  (defn glLoadMatrixx_j1 [self #^ IntBuffer m]
    (import java.nio.IntBuffer [IntBuffer])
    None)
  (defn glLoadMatrixx [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLoadMatrixx_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLoadMatrixx #* args))))
  (defn glLogicOp [self #^ int opcode]
    (return))
  (defn glMaterialf [self #^ int face #^ int pname #^ float param]
    (return))
  (defn glMaterialfv_j4 [self #^ int face #^ int pname #^ (get list float) params #^ int offset]
    (return))
  (defn glMaterialfv_j3 [self #^ int face #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (return))
  (defn glMaterialfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMaterialfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMaterialfv #* args))))
  (defn glMaterialx [self #^ int face #^ int pname #^ int param]
    None)
  (defn glMaterialxv_j4 [self #^ int face #^ int pname #^ (get list int) params #^ int offset]
    None)
  (defn glMaterialxv_j3 [self #^ int face #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    None)
  (defn glMaterialxv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMaterialxv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMaterialxv #* args))))
  (defn glMatrixMode [self #^ int mode]
    (return))
  (defn glMultMatrixf_j2 [self #^ (get list float) m #^ int offset]
    (return))
  (defn glMultMatrixf_j1 [self #^ FloatBuffer m]
    (import java.nio.FloatBuffer [FloatBuffer])
    (return))
  (defn glMultMatrixf [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMultMatrixf_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMultMatrixf #* args))))
  (defn glMultMatrixx_j2 [self #^ (get list int) m #^ int offset]
    None)
  (defn glMultMatrixx_j1 [self #^ IntBuffer m]
    (import java.nio.IntBuffer [IntBuffer])
    None)
  (defn glMultMatrixx [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMultMatrixx_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMultMatrixx #* args))))
  (defn glMultiTexCoord4f [self #^ int target #^ float s #^ float t #^ float r #^ float q]
    (return))
  (defn glMultiTexCoord4x [self #^ int target #^ int s #^ int t #^ int r #^ int q]
    None)
  (defn glNormal3f [self #^ float nx #^ float ny #^ float nz]
    (return))
  (defn glNormal3x [self #^ int nx #^ int ny #^ int nz]
    None)
  (defn glNormalPointer [self #^ int type_ #^ int stride #^ Buffer pointer]
    (import java.nio.Buffer [Buffer])
    (return))
  (defn glOrthof [self #^ float left #^ float right #^ float bottom #^ float top #^ float zNear #^ float zFar]
    (return))
  (defn glOrthox [self #^ int left #^ int right #^ int bottom #^ int top #^ int zNear #^ int zFar]
    None)
  (defn glPixelStorei [self #^ int pname #^ int param]
    (return))
  (defn glPointSize [self #^ float size]
    (return))
  (defn glPointSizex [self #^ int size]
    None)
  (defn glPolygonOffset [self #^ float factor #^ float units]
    (return))
  (defn glPolygonOffsetx [self #^ int factor #^ int units]
    None)
  (defn glPopMatrix [self]
    (return))
  (defn glPushMatrix [self]
    (return))
  (defn glReadPixels [self #^ int x #^ int y #^ int width #^ int height #^ int format #^ int type_ #^ Buffer pixels]
    (import java.nio.Buffer [Buffer])
    (return))
  (defn glRotatef [self #^ float angle #^ float x #^ float y #^ float z]
    (return))
  (defn glRotatex [self #^ int angle #^ int x #^ int y #^ int z]
    (return))
  (defn glSampleCoverage [self #^ float value #^ bool invert]
    (return))
  (defn glSampleCoveragex [self #^ int value #^ bool invert]
    None)
  (defn glScalef [self #^ float x #^ float y #^ float z]
    (return))
  (defn glScalex [self #^ int x #^ int y #^ int z]
    (return))
  (defn glScissor [self #^ int x #^ int y #^ int width #^ int height]
    (return))
  (defn glShadeModel [self #^ int mode]
    (return))
  (defn glStencilFunc [self #^ int func #^ int ref #^ int mask]
    (return))
  (defn glStencilMask [self #^ int mask]
    (return))
  (defn glStencilOp [self #^ int fail #^ int zfail #^ int zpass]
    (return))
  (defn glTexCoordPointer [self #^ int size #^ int type_ #^ int stride #^ Buffer pointer]
    (import java.nio.Buffer [Buffer])
    (return))
  (defn glTexEnvf [self #^ int target #^ int pname #^ float param]
    (return))
  (defn glTexEnvfv_j4 [self #^ int target #^ int pname #^ (get list float) params #^ int offset]
    (return))
  (defn glTexEnvfv_j3 [self #^ int target #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (return))
  (defn glTexEnvfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexEnvfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexEnvfv #* args))))
  (defn glTexEnvx [self #^ int target #^ int pname #^ int param]
    None)
  (defn glTexEnvxv_j4 [self #^ int target #^ int pname #^ (get list int) params #^ int offset]
    None)
  (defn glTexEnvxv_j3 [self #^ int target #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    None)
  (defn glTexEnvxv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexEnvxv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexEnvxv #* args))))
  (defn glTexImage2D [self #^ int target #^ int level #^ int internalformat #^ int width #^ int height #^ int border #^ int format #^ int type_ #^ Buffer pixels]
    (import java.nio.Buffer [Buffer])
    (return))
  (defn glTexParameterf [self #^ int target #^ int pname #^ float param]
    (return))
  (defn glTexParameterx [self #^ int target #^ int pname #^ int param]
    None)
  (defn glTexSubImage2D [self #^ int target #^ int level #^ int xoffset #^ int yoffset #^ int width #^ int height #^ int format #^ int type_ #^ Buffer pixels]
    (import java.nio.Buffer [Buffer])
    (return))
  (defn glTranslatef [self #^ float x #^ float y #^ float z]
    (return))
  (defn glTranslatex [self #^ int x #^ int y #^ int z]
    None)
  (defn glVertexPointer [self #^ int size #^ int type_ #^ int stride #^ Buffer pointer]
    (import java.nio.Buffer [Buffer])
    (return))
  (defn glViewport [self #^ int x #^ int y #^ int width #^ int height]
    (return)))

; from java.nio.Buffer import Buffer
; from java.nio.FloatBuffer import FloatBuffer
; from java.nio.IntBuffer import IntBuffer
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _NullGL10_NULL_GL10 []
  (return (NullGL10)))

(lazy_static NullGL10 "NULL_GL10" _NullGL10_NULL_GL10)

