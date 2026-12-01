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
; package org.allbinary.opengles
(import __future__ [annotations])
(import javax.microedition.khronos.opengles.GL10 [GL10])
;JOGLEToKhronosGL10
(defclass JOGL10 [GL10]
  (defn _init_fields [self]
    (setv self.RED "red: ")
    (setv self.GREEN " green: ")
    (setv self.BLUE " blue: ")
    (setv self.ALPHA " alpha: ")
    (setv self.PNAME "pname: ")
    (setv self._PNAME " pname: ")
    (setv self.PARAM " param: ")
    (setv self.PARAMS " params: ")
    (setv self.LIGHT "light: ")
    (setv self.FACE "face: ")
    (setv self.TARGET "target: ")
    (when (not-in "gl10" (vars self))
      (setv self.gl10 None))
    (when (not-in "glu" (vars self))
      (setv self.glu None))
    (when (not-in "GL_LINE" (vars self))
      (setv self.GL_LINE 0))
    (when (not-in "GL_QUAD_STRIP" (vars self))
      (setv self.GL_QUAD_STRIP 0))
    None)
  (defn __init__ [self gl gl2]
    (import com.jogamp.opengl.glu.GLU [GLU])
    (import com.jogamp.opengl.GL [GL])
    (import com.jogamp.opengl.GL2 [GL2])
    (__class__._init_fields self)
    (setv self.gl10 gl2)
    (setv self.glu (GLU.createGLU self.gl10))
    (setv self.GL_LINE GL2.GL_LINE)
    (setv self.GL_QUAD_STRIP GL2.GL_QUAD_STRIP)
    None)
  (defn getJOGLGL [self]
    (import com.jogamp.opengl.GL2 [GL2])
    (return self.gl10))
  (defn glActiveTexture [self texture]
    (self.gl10.glActiveTexture texture)
    None)
  (defn glAlphaFunc [self func ref]
    (self.gl10.glAlphaFunc func ref)
    None)
  (defn glBindTexture [self target texture]
    (self.gl10.glBindTexture target texture)
    None)
  (defn glBlendFunc [self sfactor dfactor]
    (self.gl10.glBlendFunc sfactor dfactor)
    None)
  (defn glClear [self mask]
    (self.gl10.glClear mask)
    None)
  (defn glClearColor [self red green blue alpha]
    (self.gl10.glClearColor red green blue alpha)
    None)
  (defn glClearDepthf [self depth]
    (self.gl10.glClearDepthf depth)
    None)
  (defn glClearStencil [self s]
    (self.gl10.glClearStencil s)
    None)
  (defn glClientActiveTexture [self texture]
    (self.gl10.glClientActiveTexture texture)
    None)
  (defn glColor4f [self red green blue alpha]
    (self.gl10.glColor4f red green blue alpha)
    None)
  (defn glColorMask [self red green blue alpha]
    (self.gl10.glColorMask red green blue alpha)
    None)
  (defn glColorPointer [self size type_ stride pointer]
    (self.gl10.glColorPointer size type_ stride pointer)
    None)
  (defn glCompressedTexImage2D [self target level internalformat width height border imageSize data]
    (self.gl10.glCompressedTexImage2D target level internalformat width height border imageSize data)
    None)
  (defn glCompressedTexSubImage2D [self target level xoffset yoffset width height format imageSize data]
    (self.gl10.glCompressedTexSubImage2D target level xoffset yoffset width height format imageSize data)
    None)
  (defn glCopyTexImage2D [self target level internalformat x y width height border]
    (self.gl10.glCopyTexImage2D target level internalformat x y width height border)
    None)
  (defn glCopyTexSubImage2D [self target level xoffset yoffset x y width height]
    (self.gl10.glCopyTexSubImage2D target level xoffset yoffset x y width height)
    None)
  (defn glCullFace [self mode]
    (self.gl10.glCullFace mode)
    None)
  (defn glDeleteTextures_j3 [self n textures offset]
    (self.gl10.glDeleteTextures n textures offset)
    None)
  (defn glDeleteTextures_j2 [self n textures]
    (self.gl10.glDeleteTextures n textures)
    None)
  (defn glDeleteTextures [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glDeleteTextures_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glDeleteTextures #* args))))
  (defn glDepthFunc [self func]
    (self.gl10.glDepthFunc func)
    None)
  (defn glDepthMask [self flag]
    (self.gl10.glDepthMask flag)
    None)
  (defn glDepthRangef [self zNear zFar]
    (self.gl10.glDepthRangef zNear zFar)
    None)
  (defn glDisable [self cap]
    (self.gl10.glDisable cap)
    None)
  (defn glDisableClientState [self array]
    (self.gl10.glDisableClientState array)
    None)
  (defn glDrawArrays [self mode first count]
    (self.gl10.glDrawArrays mode first count)
    None)
  (defn glDrawElements [self mode count type_ indices]
    (self.gl10.glDrawElements mode count type_ indices)
    None)
  (defn glEnable [self cap]
    (self.gl10.glEnable cap)
    None)
  (defn glEnableClientState [self array]
    (self.gl10.glEnableClientState array)
    None)
  (defn glFinish [self]
    (self.gl10.glFinish)
    None)
  (defn glFlush [self]
    (self.gl10.glFlush)
    None)
  (defn glFogf [self pname param]
    (self.gl10.glFogf pname param)
    None)
  (defn glFogfv_j3 [self pname params offset]
    (self.gl10.glFogfv pname params offset)
    None)
  (defn glFogfv_j2 [self pname params]
    (self.gl10.glFogfv pname params)
    None)
  (defn glFogfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glFogfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glFogfv #* args))))
  (defn glFrontFace [self mode]
    (self.gl10.glFrontFace mode)
    None)
  (defn glFrustumf [self left right bottom top zNear zFar]
    (self.gl10.glFrustumf left right bottom top zNear zFar)
    None)
  (defn glGenTextures_j3 [self n textures offset]
    (self.gl10.glGenTextures n textures offset)
    None)
  (defn glGenTextures_j2 [self n textures]
    (self.gl10.glGenTextures n textures)
    None)
  (defn glGenTextures [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGenTextures_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGenTextures #* args))))
  (defn glGetError [self]
    (return (self.gl10.glGetError)))
  (defn glGetIntegerv_j3 [self pname params offset]
    (self.gl10.glGetIntegerv pname params offset)
    None)
  (defn glGetIntegerv_j2 [self pname params]
    (self.gl10.glGetIntegerv pname params)
    None)
  (defn glGetIntegerv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetIntegerv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetIntegerv #* args))))
  (defn glGetString [self name]
    (return (self.gl10.glGetString name)))
  (defn glHint [self target mode]
    (self.gl10.glHint target mode)
    None)
  (defn glLightModelf [self pname param]
    (self.gl10.glLightModelf pname param)
    None)
  (defn glLightModelfv_j3 [self pname params offset]
    (self.gl10.glLightModelfv pname params offset)
    None)
  (defn glLightModelfv_j2 [self pname params]
    (self.gl10.glLightModelfv pname params)
    None)
  (defn glLightModelfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightModelfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightModelfv #* args))))
  (defn glLightf [self light pname param]
    (self.gl10.glLightf light pname param)
    None)
  (defn glLightfv_j4 [self light pname params offset]
    (self.gl10.glLightfv light pname params offset)
    None)
  (defn glLightfv_j3 [self light pname params]
    (self.gl10.glLightfv light pname params)
    None)
  (defn glLightfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightfv #* args))))
  (defn glLineWidth [self width]
    (self.gl10.glLineWidth width)
    None)
  (defn glLoadIdentity [self]
    (self.gl10.glLoadIdentity)
    None)
  (defn glLoadMatrixf_j2 [self m offset]
    (self.gl10.glLoadMatrixf m offset)
    None)
  (defn glLoadMatrixf_j1 [self m]
    (self.gl10.glLoadMatrixf m)
    None)
  (defn glLoadMatrixf [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLoadMatrixf_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLoadMatrixf #* args))))
  (defn glLogicOp [self opcode]
    (self.gl10.glLogicOp opcode)
    None)
  (defn glMaterialf [self face pname param]
    (self.gl10.glMaterialf face pname param)
    None)
  (defn glMaterialfv_j4 [self face pname params offset]
    (self.gl10.glMaterialfv face pname params offset)
    None)
  (defn glMaterialfv_j3 [self face pname params]
    (self.gl10.glMaterialfv face pname params)
    None)
  (defn glMaterialfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMaterialfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMaterialfv #* args))))
  (defn glMatrixMode [self mode]
    (self.gl10.glMatrixMode mode)
    None)
  (defn glMultMatrixf_j2 [self m offset]
    (self.gl10.glMultMatrixf m offset)
    None)
  (defn glMultMatrixf_j1 [self m]
    (self.gl10.glMultMatrixf m)
    None)
  (defn glMultMatrixf [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMultMatrixf_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMultMatrixf #* args))))
  (defn glMultiTexCoord4f [self target s t r q]
    (self.gl10.glMultiTexCoord4f target s t r q)
    None)
  (defn glNormal3f [self nx ny nz]
    (self.gl10.glNormal3f nx ny nz)
    None)
  (defn glNormalPointer [self type_ stride pointer]
    (self.gl10.glNormalPointer type_ stride pointer)
    None)
  (defn glOrthof [self left right bottom top zNear zFar]
    (self.gl10.glOrthof left right bottom top zNear zFar)
    None)
  (defn glPixelStorei [self pname param]
    (self.gl10.glPixelStorei pname param)
    None)
  (defn glPointSize [self size]
    (self.gl10.glPointSize size)
    None)
  (defn glPolygonOffset [self factor units]
    (self.gl10.glPolygonOffset factor units)
    None)
  (defn glPopMatrix [self]
    (self.gl10.glPopMatrix)
    None)
  (defn glPushMatrix [self]
    (self.gl10.glPushMatrix)
    None)
  (defn glReadPixels [self x y width height format type_ pixels]
    (self.gl10.glReadPixels x y width height format type_ pixels)
    None)
  (defn glRotatef [self angle x y z]
    (self.gl10.glRotatef angle x y z)
    None)
  (defn glRotatex [self angle x y z]
    (self.gl10.glRotatef angle x y z)
    None)
  (defn glSampleCoverage [self value invert]
    (self.gl10.glSampleCoverage value invert)
    None)
  (defn glScalef [self x y z]
    (self.gl10.glScalef x y z)
    None)
  (defn glScalex [self x y z]
    (self.gl10.glScalef x y z)
    None)
  (defn glScissor [self x y width height]
    (self.gl10.glScissor x y width height)
    None)
  (defn glShadeModel [self mode]
    (self.gl10.glShadeModel mode)
    None)
  (defn glStencilFunc [self func ref mask]
    (self.gl10.glStencilFunc func ref mask)
    None)
  (defn glStencilMask [self mask]
    (self.gl10.glStencilMask mask)
    None)
  (defn glStencilOp [self fail zfail zpass]
    (self.gl10.glStencilOp fail zfail zpass)
    None)
  (defn glTexCoordPointer [self size type_ stride pointer]
    (self.gl10.glTexCoordPointer size type_ stride pointer)
    None)
  (defn glTexEnvf [self target pname param]
    (self.gl10.glTexEnvf target pname param)
    None)
  (defn glTexEnvfv_j4 [self target pname params offset]
    (self.gl10.glTexEnvfv target pname params offset)
    None)
  (defn glTexEnvfv_j3 [self target pname params]
    (self.gl10.glTexEnvfv target pname params)
    None)
  (defn glTexEnvfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexEnvfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexEnvfv #* args))))
  (defn glTexImage2D [self target level internalformat width height border format type_ pixels]
    (self.gl10.glTexImage2D target level internalformat width height border format type_ pixels)
    None)
  (defn glTexParameterf [self target pname param]
    (self.gl10.glTexParameterf target pname param)
    None)
  (defn glTexParameteri [self target pname param]
    (self.gl10.glTexParameteri target pname param)
    None)
  (defn glTexSubImage2D [self target level xoffset yoffset width height format type_ pixels]
    (self.gl10.glTexSubImage2D target level xoffset yoffset width height format type_ pixels)
    None)
  (defn glTranslatef [self x y z]
    (self.gl10.glTranslatef x y z)
    None)
  (defn glVertexPointer [self size type_ stride pointer]
    (self.gl10.glVertexPointer size type_ stride pointer)
    None)
  (defn glViewport [self x y width height]
    (self.gl10.glViewport x y width height)
    None)
  (defn glBegin [self i]
    (self.gl10.glBegin i)
    None)
  (defn glEnd [self]
    (self.gl10.glEnd)
    None)
  (defn glVertex3f [self f f2 f3]
    (self.gl10.glVertex3f f f2 f3)
    None)
  (defn glPolygonMode [self i i1]
    (self.gl10.glPolygonMode i i1)
    None))

; from com.jogamp.opengl.glu.GLU import GLU
; from com.jogamp.opengl.GL import GL
; from com.jogamp.opengl.GL2 import GL2
; from java.nio.Buffer import Buffer
; from java.nio.FloatBuffer import FloatBuffer
; from java.nio.IntBuffer import IntBuffer

