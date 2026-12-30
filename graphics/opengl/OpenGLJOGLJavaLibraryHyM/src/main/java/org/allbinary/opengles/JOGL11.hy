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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.microedition.khronos.opengles.GL11 [GL11])
(import org.allbinary.opengles.JOGL10 [JOGL10])
;JOGLEToKhronosGL11
(defclass [java_inherited_overloads] JOGL11 [#* (java_bases JOGL10 GL11)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gl11" None))
    None)
  (defn _init_fields [self]
    (when (not-in "gl11" (vars self))
      (setv self.gl11 None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args))
    None)
  (defn _constructor1 [self #^ GL gl]
    (__class__._java_defaults self)
    (import com.jogamp.opengl.GL [GL])
    (import com.jogamp.opengl.GL2 [GL2])
    (__class__._constructor2 self gl gl)
    None)
  (defn _constructor2 [self #^ GL gl #^ GL2 gl2]
    (__class__._java_defaults self)
    (import com.jogamp.opengl.GL [GL])
    (import com.jogamp.opengl.GL2 [GL2])
    (. (super) (__init__ gl gl2))
    (__class__._init_fields self)
    (setv self.gl11 (self.getJOGLGL))
    None)
  (defn glBindBuffer [self #^ int target #^ int buffer]
    (self.gl11.glBindBuffer target buffer)
    None)
  (defn glBufferData [self #^ int target #^ int size #^ Buffer data #^ int usage]
    (import java.nio.Buffer [Buffer])
    (self.gl11.glBufferData target size data usage)
    None)
  (defn glBufferSubData [self #^ int target #^ int offset #^ int size #^ Buffer data]
    (import java.nio.Buffer [Buffer])
    (self.gl11.glBufferSubData target offset size data)
    None)
  (defn glClipPlanef_j3 [self #^ int plane #^ (get list float) equation #^ int offset]
    (self.gl11.glClipPlanef plane equation offset)
    None)
  (defn glClipPlanef_j2 [self #^ int plane #^ FloatBuffer equation]
    (import java.nio.FloatBuffer [FloatBuffer])
    (self.gl11.glClipPlanef plane equation)
    None)
  (defn glClipPlanef [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glClipPlanef_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glClipPlanef #* args))))
  (defn glColor4ub [self #^ int red #^ int green #^ int blue #^ int alpha]
    (self.gl11.glColor4ub red green blue alpha)
    None)
  (defn glColorPointer [self #^ int size #^ int type_ #^ int stride #^ int offset]
    ((if (= (. (type self.gl11) __name__) "GL2") (getattr self.gl11 "glColorPointer_j4_2" self.gl11.glColorPointer) self.gl11.glColorPointer) size type_ stride offset)
    None)
  (defn glDeleteBuffers_j3 [self #^ int n #^ (get list int) buffers #^ int offset]
    (self.gl11.glDeleteBuffers n buffers offset)
    None)
  (defn glDeleteBuffers_j2 [self #^ int n #^ IntBuffer buffers]
    (import java.nio.IntBuffer [IntBuffer])
    (self.gl11.glDeleteBuffers n buffers)
    None)
  (defn glDeleteBuffers [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glDeleteBuffers_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glDeleteBuffers #* args))))
  (defn glDrawElements [self #^ int mode #^ int count #^ int type_ #^ int offset]
    ((getattr self.gl11 "glDrawElements_jsig_int_int_int_long" self.gl11.glDrawElements) mode count type_ offset)
    None)
  (defn glGenBuffers_j3 [self #^ int n #^ (get list int) buffers #^ int offset]
    (self.gl11.glGenBuffers n buffers offset)
    None)
  (defn glGenBuffers_j2 [self #^ int n #^ IntBuffer buffers]
    (import java.nio.IntBuffer [IntBuffer])
    (self.gl11.glGenBuffers n buffers)
    None)
  (defn glGenBuffers [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGenBuffers_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGenBuffers #* args))))
  (defn glGetBufferParameteriv_j4 [self #^ int target #^ int pname #^ (get list int) params #^ int offset]
    (self.gl11.glGetBufferParameteriv target pname params offset)
    None)
  (defn glGetBufferParameteriv_j3 [self #^ int target #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (self.gl11.glGetBufferParameteriv target pname params)
    None)
  (defn glGetBufferParameteriv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetBufferParameteriv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetBufferParameteriv #* args))))
  (defn glGetClipPlanef_j3 [self #^ int pname #^ (get list float) eqn #^ int offset]
    (self.gl11.glGetClipPlanef pname eqn offset)
    None)
  (defn glGetClipPlanef_j2 [self #^ int pname #^ FloatBuffer eqn]
    (import java.nio.FloatBuffer [FloatBuffer])
    (self.gl11.glGetClipPlanef pname eqn)
    None)
  (defn glGetClipPlanef [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetClipPlanef_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetClipPlanef #* args))))
  (defn glGetFloatv_j3 [self #^ int pname #^ (get list float) params #^ int offset]
    (self.gl11.glGetFloatv pname params offset)
    None)
  (defn glGetFloatv_j2 [self #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (self.gl11.glGetFloatv pname params)
    None)
  (defn glGetFloatv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetFloatv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetFloatv #* args))))
  (defn glGetLightfv_j4 [self #^ int light #^ int pname #^ (get list float) params #^ int offset]
    (self.gl11.glGetLightfv light pname params offset)
    None)
  (defn glGetLightfv_j3 [self #^ int light #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (self.gl11.glGetLightfv light pname params)
    None)
  (defn glGetLightfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetLightfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetLightfv #* args))))
  (defn glGetMaterialfv_j4 [self #^ int face #^ int pname #^ (get list float) params #^ int offset]
    (self.gl11.glGetMaterialfv face pname params offset)
    None)
  (defn glGetMaterialfv_j3 [self #^ int face #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (self.gl11.glGetMaterialfv face pname params)
    None)
  (defn glGetMaterialfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetMaterialfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetMaterialfv #* args))))
  (defn glGetTexEnviv_j4 [self #^ int env #^ int pname #^ (get list int) params #^ int offset]
    (self.gl11.glGetTexEnviv env pname params offset)
    None)
  (defn glGetTexEnviv_j3 [self #^ int env #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (self.gl11.glGetTexEnviv env pname params)
    None)
  (defn glGetTexEnviv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetTexEnviv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetTexEnviv #* args))))
  (defn glGetTexParameterfv_j4 [self #^ int target #^ int pname #^ (get list float) params #^ int offset]
    (self.gl11.glGetTexParameterfv target pname params offset)
    None)
  (defn glGetTexParameterfv_j3 [self #^ int target #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (self.gl11.glGetTexParameterfv target pname params)
    None)
  (defn glGetTexParameterfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetTexParameterfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetTexParameterfv #* args))))
  (defn glGetTexParameteriv_j4 [self #^ int target #^ int pname #^ (get list int) params #^ int offset]
    (self.gl11.glGetTexParameteriv target pname params offset)
    None)
  (defn glGetTexParameteriv_j3 [self #^ int target #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (self.gl11.glGetTexParameteriv target pname params)
    None)
  (defn glGetTexParameteriv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetTexParameteriv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetTexParameteriv #* args))))
  (defn glIsBuffer [self #^ int buffer]
    (return (self.gl11.glIsBuffer buffer)))
  (defn glIsEnabled [self #^ int cap]
    (return (self.gl11.glIsEnabled cap)))
  (defn glIsTexture [self #^ int texture]
    (return (self.gl11.glIsTexture texture)))
  (defn glNormalPointer [self #^ int type_ #^ int stride #^ int offset]
    ((if (= (. (type self.gl11) __name__) "GL2") (getattr self.gl11 "glNormalPointer_j3_2" self.gl11.glNormalPointer) self.gl11.glNormalPointer) type_ stride offset)
    None)
  (defn glPointParameterf [self #^ int pname #^ float param]
    (self.gl11.glPointParameterf pname param)
    None)
  (defn glPointParameterfv_j3 [self #^ int pname #^ (get list float) params #^ int offset]
    (self.gl11.glPointParameterfv pname params offset)
    None)
  (defn glPointParameterfv_j2 [self #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (self.gl11.glPointParameterfv pname params)
    None)
  (defn glPointParameterfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glPointParameterfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glPointParameterfv #* args))))
  (defn glTexCoordPointer [self #^ int size #^ int type_ #^ int stride #^ int offset]
    ((if (= (. (type self.gl11) __name__) "GL2") (getattr self.gl11 "glTexCoordPointer_j4_2" self.gl11.glTexCoordPointer) self.gl11.glTexCoordPointer) size type_ stride offset)
    None)
  (defn glTexEnvi [self #^ int target #^ int pname #^ int param]
    (self.gl11.glTexEnvi target pname param)
    None)
  (defn glTexEnviv_j4 [self #^ int target #^ int pname #^ (get list int) params #^ int offset]
    (self.gl11.glTexEnviv target pname params offset)
    None)
  (defn glTexEnviv_j3 [self #^ int target #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (self.gl11.glTexEnviv target pname params)
    None)
  (defn glTexEnviv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexEnviv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexEnviv #* args))))
  (defn glTexParameterfv_j4 [self #^ int target #^ int pname #^ (get list float) params #^ int offset]
    (self.gl11.glTexParameterfv target pname params offset)
    None)
  (defn glTexParameterfv_j3 [self #^ int target #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (self.gl11.glTexParameterfv target pname params)
    None)
  (defn glTexParameterfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexParameterfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexParameterfv #* args))))
  (defn glTexParameteri [self #^ int target #^ int pname #^ int param]
    (self.gl11.glTexParameteri target pname param)
    None)
  (defn glTexParameteriv_j4 [self #^ int target #^ int pname #^ (get list int) params #^ int offset]
    (self.gl11.glTexParameteriv target pname params offset)
    None)
  (defn glTexParameteriv_j3 [self #^ int target #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (self.gl11.glTexParameteriv target pname params)
    None)
  (defn glTexParameteriv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexParameteriv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexParameteriv #* args))))
  (defn glTexParameterxv [self #^ int target #^ int pname #^ (get list int) params #^ int offset]
    (self.gl11.glTexParameteriv target pname params offset)
    None)
  (defn glVertexPointer [self #^ int size #^ int type_ #^ int stride #^ int offset]
    ((if (= (. (type self.gl11) __name__) "GL2") (getattr self.gl11 "glVertexPointer_j4_2" self.gl11.glVertexPointer) self.gl11.glVertexPointer) size type_ stride offset)
    None))

; from com.jogamp.opengl.GL import GL
; from com.jogamp.opengl.GL2 import GL2
; from java.nio.Buffer import Buffer
; from java.nio.FloatBuffer import FloatBuffer
; from java.nio.IntBuffer import IntBuffer

