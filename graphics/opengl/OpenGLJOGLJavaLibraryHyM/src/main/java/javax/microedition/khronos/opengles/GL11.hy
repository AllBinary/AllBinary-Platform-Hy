; Generated Code Do Not Modify
; package javax.microedition.khronos.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import javax.microedition.khronos.opengles.GL10 [GL10])
; Java interface
(defclass [java_inherited_overloads] GL11 [GL10]
  (setv #^ int GL_ACTIVE_TEXTURE 34016)
  (setv #^ int GL_ADD_SIGNED 34164)
  (setv #^ int GL_ALPHA_SCALE 3356)
  (setv #^ int GL_ALPHA_TEST_FUNC 3009)
  (setv #^ int GL_ALPHA_TEST_REF 3010)
  (setv #^ int GL_ARRAY_BUFFER 34962)
  (setv #^ int GL_ARRAY_BUFFER_BINDING 34964)
  (setv #^ int GL_BLEND_DST 3040)
  (setv #^ int GL_BLEND_SRC 3041)
  (setv #^ int GL_BUFFER_ACCESS 35003)
  (setv #^ int GL_BUFFER_SIZE 34660)
  (setv #^ int GL_BUFFER_USAGE 34661)
  (setv #^ int GL_CLIENT_ACTIVE_TEXTURE 34017)
  (setv #^ int GL_CLIP_PLANE0 12288)
  (setv #^ int GL_CLIP_PLANE1 12289)
  (setv #^ int GL_CLIP_PLANE2 12290)
  (setv #^ int GL_CLIP_PLANE3 12291)
  (setv #^ int GL_CLIP_PLANE4 12292)
  (setv #^ int GL_CLIP_PLANE5 12293)
  (setv #^ int GL_COLOR_ARRAY_BUFFER_BINDING 34968)
  (setv #^ int GL_COLOR_ARRAY_POINTER 32912)
  (setv #^ int GL_COLOR_ARRAY_SIZE 32897)
  (setv #^ int GL_COLOR_ARRAY_STRIDE 32899)
  (setv #^ int GL_COLOR_ARRAY_TYPE 32898)
  (setv #^ int GL_COLOR_CLEAR_VALUE 3106)
  (setv #^ int GL_COLOR_WRITEMASK 3107)
  (setv #^ int GL_COMBINE 34160)
  (setv #^ int GL_COMBINE_ALPHA 34162)
  (setv #^ int GL_COMBINE_RGB 34161)
  (setv #^ int GL_CONSTANT 34166)
  (setv #^ int GL_COORD_REPLACE_OES 34914)
  (setv #^ int GL_CULL_FACE_MODE 2885)
  (setv #^ int GL_CURRENT_COLOR 2816)
  (setv #^ int GL_CURRENT_NORMAL 2818)
  (setv #^ int GL_CURRENT_TEXTURE_COORDS 2819)
  (setv #^ int GL_DEPTH_CLEAR_VALUE 2931)
  (setv #^ int GL_DEPTH_FUNC 2932)
  (setv #^ int GL_DEPTH_RANGE 2928)
  (setv #^ int GL_DEPTH_WRITEMASK 2930)
  (setv #^ int GL_DOT3_RGB 34478)
  (setv #^ int GL_DOT3_RGBA 34479)
  (setv #^ int GL_DYNAMIC_DRAW 35048)
  (setv #^ int GL_ELEMENT_ARRAY_BUFFER 34963)
  (setv #^ int GL_ELEMENT_ARRAY_BUFFER_BINDING 34965)
  (setv #^ int GL_FRONT_FACE 2886)
  (setv #^ int GL_GENERATE_MIPMAP 33169)
  (setv #^ int GL_GENERATE_MIPMAP_HINT 33170)
  (setv #^ int GL_INTERPOLATE 34165)
  (setv #^ int GL_LINE_WIDTH 2849)
  (setv #^ int GL_LOGIC_OP_MODE 3056)
  (setv #^ int GL_MATRIX_MODE 2976)
  (setv #^ int GL_MAX_CLIP_PLANES 3378)
  (setv #^ int GL_MODELVIEW_MATRIX 2982)
  (setv #^ int GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES 35213)
  (setv #^ int GL_MODELVIEW_STACK_DEPTH 2979)
  (setv #^ int GL_NORMAL_ARRAY_BUFFER_BINDING 34967)
  (setv #^ int GL_NORMAL_ARRAY_POINTER 32911)
  (setv #^ int GL_NORMAL_ARRAY_STRIDE 32895)
  (setv #^ int GL_NORMAL_ARRAY_TYPE 32894)
  (setv #^ int GL_OPERAND0_ALPHA 34200)
  (setv #^ int GL_OPERAND0_RGB 34192)
  (setv #^ int GL_OPERAND1_ALPHA 34201)
  (setv #^ int GL_OPERAND1_RGB 34193)
  (setv #^ int GL_OPERAND2_ALPHA 34202)
  (setv #^ int GL_OPERAND2_RGB 34194)
  (setv #^ int GL_POINT_DISTANCE_ATTENUATION 33065)
  (setv #^ int GL_POINT_FADE_THRESHOLD_SIZE 33064)
  (setv #^ int GL_POINT_SIZE 2833)
  (setv #^ int GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES 35743)
  (setv #^ int GL_POINT_SIZE_ARRAY_OES 35740)
  (setv #^ int GL_POINT_SIZE_ARRAY_POINTER_OES 35212)
  (setv #^ int GL_POINT_SIZE_ARRAY_STRIDE_OES 35211)
  (setv #^ int GL_POINT_SIZE_ARRAY_TYPE_OES 35210)
  (setv #^ int GL_POINT_SIZE_MAX 33063)
  (setv #^ int GL_POINT_SIZE_MIN 33062)
  (setv #^ int GL_POINT_SPRITE_OES 34913)
  (setv #^ int GL_POLYGON_OFFSET_FACTOR 32824)
  (setv #^ int GL_POLYGON_OFFSET_UNITS 10752)
  (setv #^ int GL_PREVIOUS 34168)
  (setv #^ int GL_PRIMARY_COLOR 34167)
  (setv #^ int GL_PROJECTION_MATRIX 2983)
  (setv #^ int GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES 35214)
  (setv #^ int GL_PROJECTION_STACK_DEPTH 2980)
  (setv #^ int GL_RGB_SCALE 34163)
  (setv #^ int GL_SAMPLE_BUFFERS 32936)
  (setv #^ int GL_SAMPLE_COVERAGE_INVERT 32939)
  (setv #^ int GL_SAMPLE_COVERAGE_VALUE 32938)
  (setv #^ int GL_SAMPLES 32937)
  (setv #^ int GL_SCISSOR_BOX 3088)
  (setv #^ int GL_SHADE_MODEL 2900)
  (setv #^ int GL_SRC0_ALPHA 34184)
  (setv #^ int GL_SRC0_RGB 34176)
  (setv #^ int GL_SRC1_ALPHA 34185)
  (setv #^ int GL_SRC1_RGB 34177)
  (setv #^ int GL_SRC2_ALPHA 34186)
  (setv #^ int GL_SRC2_RGB 34178)
  (setv #^ int GL_STATIC_DRAW 35044)
  (setv #^ int GL_STENCIL_CLEAR_VALUE 2961)
  (setv #^ int GL_STENCIL_FAIL 2964)
  (setv #^ int GL_STENCIL_FUNC 2962)
  (setv #^ int GL_STENCIL_PASS_DEPTH_FAIL 2965)
  (setv #^ int GL_STENCIL_PASS_DEPTH_PASS 2966)
  (setv #^ int GL_STENCIL_REF 2967)
  (setv #^ int GL_STENCIL_VALUE_MASK 2963)
  (setv #^ int GL_STENCIL_WRITEMASK 2968)
  (setv #^ int GL_SUBTRACT 34023)
  (setv #^ int GL_TEXTURE_BINDING_2D 32873)
  (setv #^ int GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING 34970)
  (setv #^ int GL_TEXTURE_COORD_ARRAY_POINTER 32914)
  (setv #^ int GL_TEXTURE_COORD_ARRAY_SIZE 32904)
  (setv #^ int GL_TEXTURE_COORD_ARRAY_STRIDE 32906)
  (setv #^ int GL_TEXTURE_COORD_ARRAY_TYPE 32905)
  (setv #^ int GL_TEXTURE_MATRIX 2984)
  (setv #^ int GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES 35215)
  (setv #^ int GL_TEXTURE_STACK_DEPTH 2981)
  (setv #^ int GL_VERTEX_ARRAY_BUFFER_BINDING 34966)
  (setv #^ int GL_VERTEX_ARRAY_POINTER 32910)
  (setv #^ int GL_VERTEX_ARRAY_SIZE 32890)
  (setv #^ int GL_VERTEX_ARRAY_STRIDE 32892)
  (setv #^ int GL_VERTEX_ARRAY_TYPE 32891)
  (setv #^ int GL_VIEWPORT 2978)
  (setv #^ int GL_WRITE_ONLY 35001)
  (defn glBindBuffer [self #^ int target #^ int buffer]
    (raise (NotImplementedError)))
  (defn glBufferData [self #^ int target #^ int size #^ Buffer data #^ int usage]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glBufferSubData [self #^ int target #^ int offset #^ int size #^ Buffer data]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glClipPlanef_j3 [self #^ int plane #^ (get list float) equation #^ int offset]
    (raise (NotImplementedError)))
  (defn glClipPlanef_j2 [self #^ int plane #^ FloatBuffer equation]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glClipPlanef [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glClipPlanef_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glClipPlanef #* args))))
  (defn glColor4ub [self #^ int red #^ int green #^ int blue #^ int alpha]
    (raise (NotImplementedError)))
  (defn glColorPointer [self #^ int size #^ int type_ #^ int stride #^ int offset]
    (raise (NotImplementedError)))
  (defn glDeleteBuffers_j3 [self #^ int n #^ (get list int) buffers #^ int offset]
    (raise (NotImplementedError)))
  (defn glDeleteBuffers_j2 [self #^ int n #^ IntBuffer buffers]
    (import java.nio.IntBuffer [IntBuffer])
    (raise (NotImplementedError)))
  (defn glDeleteBuffers [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glDeleteBuffers_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glDeleteBuffers #* args))))
  (defn glDrawElements [self #^ int mode #^ int count #^ int type_ #^ int offset]
    (raise (NotImplementedError)))
  (defn glGenBuffers_j3 [self #^ int n #^ (get list int) buffers #^ int offset]
    (raise (NotImplementedError)))
  (defn glGenBuffers_j2 [self #^ int n #^ IntBuffer buffers]
    (import java.nio.IntBuffer [IntBuffer])
    (raise (NotImplementedError)))
  (defn glGenBuffers [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGenBuffers_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGenBuffers #* args))))
  (defn glGetBufferParameteriv_j4 [self #^ int target #^ int pname #^ (get list int) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glGetBufferParameteriv_j3 [self #^ int target #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (raise (NotImplementedError)))
  (defn glGetBufferParameteriv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetBufferParameteriv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetBufferParameteriv #* args))))
  (defn glGetClipPlanef_j3 [self #^ int pname #^ (get list float) eqn #^ int offset]
    (raise (NotImplementedError)))
  (defn glGetClipPlanef_j2 [self #^ int pname #^ FloatBuffer eqn]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glGetClipPlanef [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetClipPlanef_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetClipPlanef #* args))))
  (defn glGetFloatv_j3 [self #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glGetFloatv_j2 [self #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glGetFloatv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetFloatv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetFloatv #* args))))
  (defn glGetLightfv_j4 [self #^ int light #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glGetLightfv_j3 [self #^ int light #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glGetLightfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetLightfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetLightfv #* args))))
  (defn glGetMaterialfv_j4 [self #^ int face #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glGetMaterialfv_j3 [self #^ int face #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glGetMaterialfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetMaterialfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetMaterialfv #* args))))
  (defn glGetTexEnviv_j4 [self #^ int env #^ int pname #^ (get list int) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glGetTexEnviv_j3 [self #^ int env #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (raise (NotImplementedError)))
  (defn glGetTexEnviv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetTexEnviv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetTexEnviv #* args))))
  (defn glGetTexParameterfv_j4 [self #^ int target #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glGetTexParameterfv_j3 [self #^ int target #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glGetTexParameterfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetTexParameterfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetTexParameterfv #* args))))
  (defn glGetTexParameteriv_j4 [self #^ int target #^ int pname #^ (get list int) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glGetTexParameteriv_j3 [self #^ int target #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (raise (NotImplementedError)))
  (defn glGetTexParameteriv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetTexParameteriv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetTexParameteriv #* args))))
  (defn glIsBuffer [self #^ int buffer]
    (raise (NotImplementedError)))
  (defn glIsEnabled [self #^ int cap]
    (raise (NotImplementedError)))
  (defn glIsTexture [self #^ int texture]
    (raise (NotImplementedError)))
  (defn glNormalPointer [self #^ int type_ #^ int stride #^ int offset]
    (raise (NotImplementedError)))
  (defn glPointParameterf [self #^ int pname #^ float param]
    (raise (NotImplementedError)))
  (defn glPointParameterfv_j3 [self #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glPointParameterfv_j2 [self #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glPointParameterfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glPointParameterfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glPointParameterfv #* args))))
  (defn glTexCoordPointer [self #^ int size #^ int type_ #^ int stride #^ int offset]
    (raise (NotImplementedError)))
  (defn glTexEnvi [self #^ int target #^ int pname #^ int param]
    (raise (NotImplementedError)))
  (defn glTexEnviv_j4 [self #^ int target #^ int pname #^ (get list int) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glTexEnviv_j3 [self #^ int target #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (raise (NotImplementedError)))
  (defn glTexEnviv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexEnviv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexEnviv #* args))))
  (defn glTexParameterfv_j4 [self #^ int target #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glTexParameterfv_j3 [self #^ int target #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glTexParameterfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexParameterfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexParameterfv #* args))))
  (defn glTexParameteri [self #^ int target #^ int pname #^ int param]
    (raise (NotImplementedError)))
  (defn glTexParameteriv_j4 [self #^ int target #^ int pname #^ (get list int) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glTexParameteriv_j3 [self #^ int target #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (raise (NotImplementedError)))
  (defn glTexParameteriv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexParameteriv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexParameteriv #* args))))
  (defn glVertexPointer [self #^ int size #^ int type_ #^ int stride #^ int offset]
    (raise (NotImplementedError))))

; from java.nio.Buffer import Buffer
; from java.nio.FloatBuffer import FloatBuffer
; from java.nio.IntBuffer import IntBuffer

