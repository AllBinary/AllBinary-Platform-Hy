; Generated Code Do Not Modify
; package javax.microedition.khronos.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import javax.microedition.khronos.opengles.GL [GL])
; Java interface
(defclass [java_inherited_overloads] GL10 [GL]
  (setv #^ int GL_ADD 260)
  (setv #^ int GL_ALIASED_LINE_WIDTH_RANGE 33902)
  (setv #^ int GL_ALIASED_POINT_SIZE_RANGE 33901)
  (setv #^ int GL_ALPHA 6406)
  (setv #^ int GL_ALPHA_BITS 3413)
  (setv #^ int GL_ALPHA_TEST 3008)
  (setv #^ int GL_ALWAYS 519)
  (setv #^ int GL_AMBIENT 4608)
  (setv #^ int GL_AMBIENT_AND_DIFFUSE 5634)
  (setv #^ int GL_AND 5377)
  (setv #^ int GL_AND_INVERTED 5380)
  (setv #^ int GL_AND_REVERSE 5378)
  (setv #^ int GL_BACK 1029)
  (setv #^ int GL_BLEND 3042)
  (setv #^ int GL_BLUE_BITS 3412)
  (setv #^ int GL_BYTE 5120)
  (setv #^ int GL_CCW 2305)
  (setv #^ int GL_CLAMP_TO_EDGE 33071)
  (setv #^ int GL_CLEAR 5376)
  (setv #^ int GL_COLOR_ARRAY 32886)
  (setv #^ int GL_COLOR_BUFFER_BIT 16384)
  (setv #^ int GL_COLOR_LOGIC_OP 3058)
  (setv #^ int GL_COLOR_MATERIAL 2903)
  (setv #^ int GL_COMPRESSED_TEXTURE_FORMATS 34467)
  (setv #^ int GL_CONSTANT_ATTENUATION 4615)
  (setv #^ int GL_COPY 5379)
  (setv #^ int GL_COPY_INVERTED 5388)
  (setv #^ int GL_CULL_FACE 2884)
  (setv #^ int GL_CW 2304)
  (setv #^ int GL_DECAL 8449)
  (setv #^ int GL_DECR 7683)
  (setv #^ int GL_DEPTH_BITS 3414)
  (setv #^ int GL_DEPTH_BUFFER_BIT 256)
  (setv #^ int GL_DEPTH_TEST 2929)
  (setv #^ int GL_DIFFUSE 4609)
  (setv #^ int GL_DITHER 3024)
  (setv #^ int GL_DONT_CARE 4352)
  (setv #^ int GL_DST_ALPHA 772)
  (setv #^ int GL_DST_COLOR 774)
  (setv #^ int GL_EMISSION 5632)
  (setv #^ int GL_EQUAL 514)
  (setv #^ int GL_EQUIV 5385)
  (setv #^ int GL_EXP 2048)
  (setv #^ int GL_EXP2 2049)
  (setv #^ int GL_EXTENSIONS 7939)
  (setv #^ int GL_FALSE 0)
  (setv #^ int GL_FASTEST 4353)
  (setv #^ int GL_FIXED 5132)
  (setv #^ int GL_FLAT 7424)
  (setv #^ int GL_FLOAT 5126)
  (setv #^ int GL_FOG 2912)
  (setv #^ int GL_FOG_COLOR 2918)
  (setv #^ int GL_FOG_DENSITY 2914)
  (setv #^ int GL_FOG_END 2916)
  (setv #^ int GL_FOG_HINT 3156)
  (setv #^ int GL_FOG_MODE 2917)
  (setv #^ int GL_FOG_START 2915)
  (setv #^ int GL_FRONT 1028)
  (setv #^ int GL_FRONT_AND_BACK 1032)
  (setv #^ int GL_GEQUAL 518)
  (setv #^ int GL_GREATER 516)
  (setv #^ int GL_GREEN_BITS 3411)
  (setv #^ int GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES 35739)
  (setv #^ int GL_IMPLEMENTATION_COLOR_READ_TYPE_OES 35738)
  (setv #^ int GL_INCR 7682)
  (setv #^ int GL_INVALID_ENUM 1280)
  (setv #^ int GL_INVALID_OPERATION 1282)
  (setv #^ int GL_INVALID_VALUE 1281)
  (setv #^ int GL_INVERT 5386)
  (setv #^ int GL_KEEP 7680)
  (setv #^ int GL_LEQUAL 515)
  (setv #^ int GL_LESS 513)
  (setv #^ int GL_LIGHT_MODEL_AMBIENT 2899)
  (setv #^ int GL_LIGHT_MODEL_TWO_SIDE 2898)
  (setv #^ int GL_LIGHT0 16384)
  (setv #^ int GL_LIGHT1 16385)
  (setv #^ int GL_LIGHT2 16386)
  (setv #^ int GL_LIGHT3 16387)
  (setv #^ int GL_LIGHT4 16388)
  (setv #^ int GL_LIGHT5 16389)
  (setv #^ int GL_LIGHT6 16390)
  (setv #^ int GL_LIGHT7 16391)
  (setv #^ int GL_LIGHTING 2896)
  (setv #^ int GL_LINE_LOOP 2)
  (setv #^ int GL_LINE_SMOOTH 2848)
  (setv #^ int GL_LINE_SMOOTH_HINT 3154)
  (setv #^ int GL_LINE_STRIP 3)
  (setv #^ int GL_LINEAR 9729)
  (setv #^ int GL_LINEAR_ATTENUATION 4616)
  (setv #^ int GL_LINEAR_MIPMAP_LINEAR 9987)
  (setv #^ int GL_LINEAR_MIPMAP_NEAREST 9985)
  (setv #^ int GL_LINES 1)
  (setv #^ int GL_LUMINANCE 6409)
  (setv #^ int GL_LUMINANCE_ALPHA 6410)
  (setv #^ int GL_MAX_ELEMENTS_INDICES 33001)
  (setv #^ int GL_MAX_ELEMENTS_VERTICES 33000)
  (setv #^ int GL_MAX_LIGHTS 3377)
  (setv #^ int GL_MAX_MODELVIEW_STACK_DEPTH 3382)
  (setv #^ int GL_MAX_PROJECTION_STACK_DEPTH 3384)
  (setv #^ int GL_MAX_TEXTURE_SIZE 3379)
  (setv #^ int GL_MAX_TEXTURE_STACK_DEPTH 3385)
  (setv #^ int GL_MAX_TEXTURE_UNITS 34018)
  (setv #^ int GL_MAX_VIEWPORT_DIMS 3386)
  (setv #^ int GL_MODELVIEW 5888)
  (setv #^ int GL_MODULATE 8448)
  (setv #^ int GL_MULTISAMPLE 32925)
  (setv #^ int GL_NAND 5390)
  (setv #^ int GL_NEAREST 9728)
  (setv #^ int GL_NEAREST_MIPMAP_LINEAR 9986)
  (setv #^ int GL_NEAREST_MIPMAP_NEAREST 9984)
  (setv #^ int GL_NEVER 512)
  (setv #^ int GL_NICEST 4354)
  (setv #^ int GL_NO_ERROR 0)
  (setv #^ int GL_NOOP 5381)
  (setv #^ int GL_NOR 5384)
  (setv #^ int GL_NORMAL_ARRAY 32885)
  (setv #^ int GL_NORMALIZE 2977)
  (setv #^ int GL_NOTEQUAL 517)
  (setv #^ int GL_NUM_COMPRESSED_TEXTURE_FORMATS 34466)
  (setv #^ int GL_ONE 1)
  (setv #^ int GL_ONE_MINUS_DST_ALPHA 773)
  (setv #^ int GL_ONE_MINUS_DST_COLOR 775)
  (setv #^ int GL_ONE_MINUS_SRC_ALPHA 771)
  (setv #^ int GL_ONE_MINUS_SRC_COLOR 769)
  (setv #^ int GL_OR 5383)
  (setv #^ int GL_OR_INVERTED 5389)
  (setv #^ int GL_OR_REVERSE 5387)
  (setv #^ int GL_OUT_OF_MEMORY 1285)
  (setv #^ int GL_PACK_ALIGNMENT 3333)
  (setv #^ int GL_PALETTE4_R5_G6_B5_OES 35730)
  (setv #^ int GL_PALETTE4_RGB5_A1_OES 35732)
  (setv #^ int GL_PALETTE4_RGB8_OES 35728)
  (setv #^ int GL_PALETTE4_RGBA4_OES 35731)
  (setv #^ int GL_PALETTE4_RGBA8_OES 35729)
  (setv #^ int GL_PALETTE8_R5_G6_B5_OES 35735)
  (setv #^ int GL_PALETTE8_RGB5_A1_OES 35737)
  (setv #^ int GL_PALETTE8_RGB8_OES 35733)
  (setv #^ int GL_PALETTE8_RGBA4_OES 35736)
  (setv #^ int GL_PALETTE8_RGBA8_OES 35734)
  (setv #^ int GL_PERSPECTIVE_CORRECTION_HINT 3152)
  (setv #^ int GL_POINT_SMOOTH 2832)
  (setv #^ int GL_POINT_SMOOTH_HINT 3153)
  (setv #^ int GL_POINTS 0)
  (setv #^ int GL_POINT_FADE_THRESHOLD_SIZE 33064)
  (setv #^ int GL_POINT_SIZE 2833)
  (setv #^ int GL_POLYGON_OFFSET_FILL 32823)
  (setv #^ int GL_POLYGON_SMOOTH_HINT 3155)
  (setv #^ int GL_POSITION 4611)
  (setv #^ int GL_PROJECTION 5889)
  (setv #^ int GL_QUADRATIC_ATTENUATION 4617)
  (setv #^ int GL_RED_BITS 3410)
  (setv #^ int GL_RENDERER 7937)
  (setv #^ int GL_REPEAT 10497)
  (setv #^ int GL_REPLACE 7681)
  (setv #^ int GL_RESCALE_NORMAL 32826)
  (setv #^ int GL_RGB 6407)
  (setv #^ int GL_RGBA 6408)
  (setv #^ int GL_SAMPLE_ALPHA_TO_COVERAGE 32926)
  (setv #^ int GL_SAMPLE_ALPHA_TO_ONE 32927)
  (setv #^ int GL_SAMPLE_COVERAGE 32928)
  (setv #^ int GL_SCISSOR_TEST 3089)
  (setv #^ int GL_SET 5391)
  (setv #^ int GL_SHININESS 5633)
  (setv #^ int GL_SHORT 5122)
  (setv #^ int GL_SMOOTH 7425)
  (setv #^ int GL_SMOOTH_LINE_WIDTH_RANGE 2850)
  (setv #^ int GL_SMOOTH_POINT_SIZE_RANGE 2834)
  (setv #^ int GL_SPECULAR 4610)
  (setv #^ int GL_SPOT_CUTOFF 4614)
  (setv #^ int GL_SPOT_DIRECTION 4612)
  (setv #^ int GL_SPOT_EXPONENT 4613)
  (setv #^ int GL_SRC_ALPHA 770)
  (setv #^ int GL_SRC_ALPHA_SATURATE 776)
  (setv #^ int GL_SRC_COLOR 768)
  (setv #^ int GL_STACK_OVERFLOW 1283)
  (setv #^ int GL_STACK_UNDERFLOW 1284)
  (setv #^ int GL_STENCIL_BITS 3415)
  (setv #^ int GL_STENCIL_BUFFER_BIT 1024)
  (setv #^ int GL_STENCIL_TEST 2960)
  (setv #^ int GL_SUBPIXEL_BITS 3408)
  (setv #^ int GL_TEXTURE 5890)
  (setv #^ int GL_TEXTURE_2D 3553)
  (setv #^ int GL_TEXTURE_COORD_ARRAY 32888)
  (setv #^ int GL_TEXTURE_ENV 8960)
  (setv #^ int GL_TEXTURE_ENV_COLOR 8705)
  (setv #^ int GL_TEXTURE_ENV_MODE 8704)
  (setv #^ int GL_TEXTURE_MAG_FILTER 10240)
  (setv #^ int GL_TEXTURE_MIN_FILTER 10241)
  (setv #^ int GL_TEXTURE_WRAP_S 10242)
  (setv #^ int GL_TEXTURE_WRAP_T 10243)
  (setv #^ int GL_TEXTURE0 33984)
  (setv #^ int GL_TEXTURE1 33985)
  (setv #^ int GL_TEXTURE2 33986)
  (setv #^ int GL_TEXTURE3 33987)
  (setv #^ int GL_TEXTURE4 33988)
  (setv #^ int GL_TEXTURE5 33989)
  (setv #^ int GL_TEXTURE6 33990)
  (setv #^ int GL_TEXTURE7 33991)
  (setv #^ int GL_TEXTURE8 33992)
  (setv #^ int GL_TEXTURE9 33993)
  (setv #^ int GL_TEXTURE10 33994)
  (setv #^ int GL_TEXTURE11 33995)
  (setv #^ int GL_TEXTURE12 33996)
  (setv #^ int GL_TEXTURE13 33997)
  (setv #^ int GL_TEXTURE14 33998)
  (setv #^ int GL_TEXTURE15 33999)
  (setv #^ int GL_TEXTURE16 34000)
  (setv #^ int GL_TEXTURE17 34001)
  (setv #^ int GL_TEXTURE18 34002)
  (setv #^ int GL_TEXTURE19 34003)
  (setv #^ int GL_TEXTURE20 34004)
  (setv #^ int GL_TEXTURE21 34005)
  (setv #^ int GL_TEXTURE22 34006)
  (setv #^ int GL_TEXTURE23 34007)
  (setv #^ int GL_TEXTURE24 34008)
  (setv #^ int GL_TEXTURE25 34009)
  (setv #^ int GL_TEXTURE26 34010)
  (setv #^ int GL_TEXTURE27 34011)
  (setv #^ int GL_TEXTURE28 34012)
  (setv #^ int GL_TEXTURE29 34013)
  (setv #^ int GL_TEXTURE30 34014)
  (setv #^ int GL_TEXTURE31 34015)
  (setv #^ int GL_TRIANGLE_FAN 6)
  (setv #^ int GL_TRIANGLE_STRIP 5)
  (setv #^ int GL_TRIANGLES 4)
  (setv #^ int GL_TRUE 1)
  (setv #^ int GL_UNPACK_ALIGNMENT 3317)
  (setv #^ int GL_UNSIGNED_BYTE 5121)
  (setv #^ int GL_UNSIGNED_SHORT 5123)
  (setv #^ int GL_UNSIGNED_SHORT_4_4_4_4 32819)
  (setv #^ int GL_UNSIGNED_SHORT_5_5_5_1 32820)
  (setv #^ int GL_UNSIGNED_SHORT_5_6_5 33635)
  (setv #^ int GL_VENDOR 7936)
  (setv #^ int GL_VERSION 7938)
  (setv #^ int GL_VERTEX_ARRAY 32884)
  (setv #^ int GL_XOR 5382)
  (setv #^ int GL_ZERO 0)
  (defn glActiveTexture [self #^ int texture]
    (raise (NotImplementedError)))
  (defn glAlphaFunc [self #^ int func #^ float ref]
    (raise (NotImplementedError)))
  (defn glBindTexture [self #^ int target #^ int texture]
    (raise (NotImplementedError)))
  (defn glBlendFunc [self #^ int sfactor #^ int dfactor]
    (raise (NotImplementedError)))
  (defn glClear [self #^ int mask]
    (raise (NotImplementedError)))
  (defn glClearColor [self #^ float red #^ float green #^ float blue #^ float alpha]
    (raise (NotImplementedError)))
  (defn glClearDepthf [self #^ float depth]
    (raise (NotImplementedError)))
  (defn glClearStencil [self #^ int s]
    (raise (NotImplementedError)))
  (defn glClientActiveTexture [self #^ int texture]
    (raise (NotImplementedError)))
  (defn glColor4f [self #^ float red #^ float green #^ float blue #^ float alpha]
    (raise (NotImplementedError)))
  (defn glColorMask [self #^ bool red #^ bool green #^ bool blue #^ bool alpha]
    (raise (NotImplementedError)))
  (defn glColorPointer [self #^ int size #^ int type_ #^ int stride #^ Buffer pointer]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glCompressedTexImage2D [self #^ int target #^ int level #^ int internalformat #^ int width #^ int height #^ int border #^ int imageSize #^ Buffer data]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glCompressedTexSubImage2D [self #^ int target #^ int level #^ int xoffset #^ int yoffset #^ int width #^ int height #^ int format #^ int imageSize #^ Buffer data]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glCopyTexImage2D [self #^ int target #^ int level #^ int internalformat #^ int x #^ int y #^ int width #^ int height #^ int border]
    (raise (NotImplementedError)))
  (defn glCopyTexSubImage2D [self #^ int target #^ int level #^ int xoffset #^ int yoffset #^ int x #^ int y #^ int width #^ int height]
    (raise (NotImplementedError)))
  (defn glCullFace [self #^ int mode]
    (raise (NotImplementedError)))
  (defn glDeleteTextures_j3 [self #^ int n #^ (get list int) textures #^ int offset]
    (raise (NotImplementedError)))
  (defn glDeleteTextures_j2 [self #^ int n #^ IntBuffer textures]
    (import java.nio.IntBuffer [IntBuffer])
    (raise (NotImplementedError)))
  (defn glDeleteTextures [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glDeleteTextures_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glDeleteTextures #* args))))
  (defn glDepthFunc [self #^ int func]
    (raise (NotImplementedError)))
  (defn glDepthMask [self #^ bool flag]
    (raise (NotImplementedError)))
  (defn glDepthRangef [self #^ float zNear #^ float zFar]
    (raise (NotImplementedError)))
  (defn glDisable [self #^ int cap]
    (raise (NotImplementedError)))
  (defn glDisableClientState [self #^ int array]
    (raise (NotImplementedError)))
  (defn glDrawArrays [self #^ int mode #^ int first #^ int count]
    (raise (NotImplementedError)))
  (defn glDrawElements [self #^ int mode #^ int count #^ int type_ #^ Buffer indices]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glEnable [self #^ int cap]
    (raise (NotImplementedError)))
  (defn glEnableClientState [self #^ int array]
    (raise (NotImplementedError)))
  (defn glFinish [self]
    (raise (NotImplementedError)))
  (defn glFlush [self]
    (raise (NotImplementedError)))
  (defn glFogf [self #^ int pname #^ float param]
    (raise (NotImplementedError)))
  (defn glFogfv_j3 [self #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glFogfv_j2 [self #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glFogfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glFogfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glFogfv #* args))))
  (defn glFrontFace [self #^ int mode]
    (raise (NotImplementedError)))
  (defn glFrustumf [self #^ float left #^ float right #^ float bottom #^ float top #^ float zNear #^ float zFar]
    (raise (NotImplementedError)))
  (defn glGenTextures_j3 [self #^ int n #^ (get list int) textures #^ int offset]
    (raise (NotImplementedError)))
  (defn glGenTextures_j2 [self #^ int n #^ IntBuffer textures]
    (import java.nio.IntBuffer [IntBuffer])
    (raise (NotImplementedError)))
  (defn glGenTextures [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGenTextures_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGenTextures #* args))))
  (defn glGetError [self]
    (raise (NotImplementedError)))
  (defn glGetIntegerv_j3 [self #^ int pname #^ (get list int) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glGetIntegerv_j2 [self #^ int pname #^ IntBuffer params]
    (import java.nio.IntBuffer [IntBuffer])
    (raise (NotImplementedError)))
  (defn glGetIntegerv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glGetIntegerv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glGetIntegerv #* args))))
  (defn glGetString [self #^ int name]
    (raise (NotImplementedError)))
  (defn glHint [self #^ int target #^ int mode]
    (raise (NotImplementedError)))
  (defn glLightModelf [self #^ int pname #^ float param]
    (raise (NotImplementedError)))
  (defn glLightModelfv_j3 [self #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glLightModelfv_j2 [self #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glLightModelfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightModelfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightModelfv #* args))))
  (defn glLightf [self #^ int light #^ int pname #^ float param]
    (raise (NotImplementedError)))
  (defn glLightfv_j4 [self #^ int light #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glLightfv_j3 [self #^ int light #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glLightfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLightfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLightfv #* args))))
  (defn glLineWidth [self #^ float width]
    (raise (NotImplementedError)))
  (defn glLoadIdentity [self]
    (raise (NotImplementedError)))
  (defn glLoadMatrixf_j2 [self #^ (get list float) m #^ int offset]
    (raise (NotImplementedError)))
  (defn glLoadMatrixf_j1 [self #^ FloatBuffer m]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glLoadMatrixf [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glLoadMatrixf_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glLoadMatrixf #* args))))
  (defn glLogicOp [self #^ int opcode]
    (raise (NotImplementedError)))
  (defn glMaterialf [self #^ int face #^ int pname #^ float param]
    (raise (NotImplementedError)))
  (defn glMaterialfv_j4 [self #^ int face #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glMaterialfv_j3 [self #^ int face #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glMaterialfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMaterialfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMaterialfv #* args))))
  (defn glMatrixMode [self #^ int mode]
    (raise (NotImplementedError)))
  (defn glMultMatrixf_j2 [self #^ (get list float) m #^ int offset]
    (raise (NotImplementedError)))
  (defn glMultMatrixf_j1 [self #^ FloatBuffer m]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glMultMatrixf [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glMultMatrixf_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMultMatrixf #* args))))
  (defn glMultiTexCoord4f [self #^ int target #^ float s #^ float t #^ float r #^ float q]
    (raise (NotImplementedError)))
  (defn glNormal3f [self #^ float nx #^ float ny #^ float nz]
    (raise (NotImplementedError)))
  (defn glNormalPointer [self #^ int type_ #^ int stride #^ Buffer pointer]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glOrthof [self #^ float left #^ float right #^ float bottom #^ float top #^ float zNear #^ float zFar]
    (raise (NotImplementedError)))
  (defn glPixelStorei [self #^ int pname #^ int param]
    (raise (NotImplementedError)))
  (defn glPointSize [self #^ float size]
    (raise (NotImplementedError)))
  (defn glPolygonOffset [self #^ float factor #^ float units]
    (raise (NotImplementedError)))
  (defn glPopMatrix [self]
    (raise (NotImplementedError)))
  (defn glPushMatrix [self]
    (raise (NotImplementedError)))
  (defn glReadPixels [self #^ int x #^ int y #^ int width #^ int height #^ int format #^ int type_ #^ Buffer pixels]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glRotatef [self #^ float angle #^ float x #^ float y #^ float z]
    (raise (NotImplementedError)))
  (defn glRotatex [self #^ int angle #^ int x #^ int y #^ int z]
    (raise (NotImplementedError)))
  (defn glSampleCoverage [self #^ float value #^ bool invert]
    (raise (NotImplementedError)))
  (defn glScalef [self #^ float x #^ float y #^ float z]
    (raise (NotImplementedError)))
  (defn glScalex [self #^ int x #^ int y #^ int z]
    (raise (NotImplementedError)))
  (defn glScissor [self #^ int x #^ int y #^ int width #^ int height]
    (raise (NotImplementedError)))
  (defn glShadeModel [self #^ int mode]
    (raise (NotImplementedError)))
  (defn glStencilFunc [self #^ int func #^ int ref #^ int mask]
    (raise (NotImplementedError)))
  (defn glStencilMask [self #^ int mask]
    (raise (NotImplementedError)))
  (defn glStencilOp [self #^ int fail #^ int zfail #^ int zpass]
    (raise (NotImplementedError)))
  (defn glTexCoordPointer [self #^ int size #^ int type_ #^ int stride #^ Buffer pointer]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glTexEnvf [self #^ int target #^ int pname #^ float param]
    (raise (NotImplementedError)))
  (defn glTexEnvfv_j4 [self #^ int target #^ int pname #^ (get list float) params #^ int offset]
    (raise (NotImplementedError)))
  (defn glTexEnvfv_j3 [self #^ int target #^ int pname #^ FloatBuffer params]
    (import java.nio.FloatBuffer [FloatBuffer])
    (raise (NotImplementedError)))
  (defn glTexEnvfv [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glTexEnvfv_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glTexEnvfv #* args))))
  (defn glTexImage2D [self #^ int target #^ int level #^ int internalformat #^ int width #^ int height #^ int border #^ int format #^ int type_ #^ Buffer pixels]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glTexParameterf [self #^ int target #^ int pname #^ float param]
    (raise (NotImplementedError)))
  (defn glTexParameteri [self #^ int target #^ int pname #^ int param]
    (raise (NotImplementedError)))
  (defn glTexSubImage2D [self #^ int target #^ int level #^ int xoffset #^ int yoffset #^ int width #^ int height #^ int format #^ int type_ #^ Buffer pixels]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glTranslatef [self #^ float x #^ float y #^ float z]
    (raise (NotImplementedError)))
  (defn glVertexPointer [self #^ int size #^ int type_ #^ int stride #^ Buffer pointer]
    (import java.nio.Buffer [Buffer])
    (raise (NotImplementedError)))
  (defn glViewport [self #^ int x #^ int y #^ int width #^ int height]
    (raise (NotImplementedError)))
  (defn glBegin [self #^ int i]
    (raise (NotImplementedError)))
  (defn glEnd [self]
    (raise (NotImplementedError)))
  (defn glVertex3f [self #^ float f #^ float f2 #^ float f3]
    (raise (NotImplementedError)))
  (defn glPolygonMode [self #^ int i #^ int i1]
    (raise (NotImplementedError))))

; from java.nio.Buffer import Buffer
; from java.nio.FloatBuffer import FloatBuffer
; from java.nio.IntBuffer import IntBuffer

