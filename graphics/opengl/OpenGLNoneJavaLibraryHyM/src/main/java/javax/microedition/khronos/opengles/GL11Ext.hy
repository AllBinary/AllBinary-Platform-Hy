; Generated Code Do Not Modify
; package javax.microedition.khronos.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import javax.microedition.khronos.opengles.GL [GL])
; Java interface
(defclass [java_inherited_overloads] GL11Ext [GL]
  (setv #^ int GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES 35742)
  (setv #^ int GL_MATRIX_INDEX_ARRAY_OES 34884)
  (setv #^ int GL_MATRIX_INDEX_ARRAY_POINTER_OES 34889)
  (setv #^ int GL_MATRIX_INDEX_ARRAY_SIZE_OES 34886)
  (setv #^ int GL_MATRIX_INDEX_ARRAY_STRIDE_OES 34888)
  (setv #^ int GL_MATRIX_INDEX_ARRAY_TYPE_OES 34887)
  (setv #^ int GL_MATRIX_PALETTE_OES 34880)
  (setv #^ int GL_MAX_PALETTE_MATRICES_OES 34882)
  (setv #^ int GL_MAX_VERTEX_UNITS_OES 34468)
  (setv #^ int GL_TEXTURE_CROP_RECT_OES 35741)
  (setv #^ int GL_WEIGHT_ARRAY_BUFFER_BINDING_OES 34974)
  (setv #^ int GL_WEIGHT_ARRAY_OES 34477)
  (setv #^ int GL_WEIGHT_ARRAY_POINTER_OES 34476)
  (setv #^ int GL_WEIGHT_ARRAY_SIZE_OES 34475)
  (setv #^ int GL_WEIGHT_ARRAY_STRIDE_OES 34474)
  (setv #^ int GL_WEIGHT_ARRAY_TYPE_OES 34473)
  (defn glTexParameterfv [self target pname param offset]
    (raise (NotImplementedError)))
  (defn glCurrentPaletteMatrixOES [self matrixpaletteindex]
    (raise (NotImplementedError)))
  (defn glDrawTexfOES [self x y z width height]
    (raise (NotImplementedError)))
  (defn glDrawTexfvOES_j2 [self coords offset]
    (raise (NotImplementedError)))
  (defn glDrawTexfvOES_j1 [self coords]
    (raise (NotImplementedError)))
  (defn glDrawTexfvOES [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glDrawTexfvOES_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glDrawTexfvOES #* args))))
  (defn glDrawTexiOES [self x y z width height]
    (raise (NotImplementedError)))
  (defn glDrawTexivOES_j2 [self coords offset]
    (raise (NotImplementedError)))
  (defn glDrawTexivOES_j1 [self coords]
    (raise (NotImplementedError)))
  (defn glDrawTexivOES [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glDrawTexivOES_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glDrawTexivOES #* args))))
  (defn glDrawTexsOES [self x y z width height]
    (raise (NotImplementedError)))
  (defn glDrawTexsvOES_j2 [self coords offset]
    (raise (NotImplementedError)))
  (defn glDrawTexsvOES_j1 [self coords]
    (raise (NotImplementedError)))
  (defn glDrawTexsvOES [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glDrawTexsvOES_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glDrawTexsvOES #* args))))
  (defn glDrawTexxOES [self x y z width height]
    (raise (NotImplementedError)))
  (defn glDrawTexxvOES_j2 [self coords offset]
    (raise (NotImplementedError)))
  (defn glDrawTexxvOES_j1 [self coords]
    (raise (NotImplementedError)))
  (defn glDrawTexxvOES [self #* args]
    (setv implementation (__class__.__dict__.get (+ "glDrawTexxvOES_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glDrawTexxvOES #* args))))
  (defn glEnable [self cap]
    (raise (NotImplementedError)))
  (defn glEnableClientState [self array]
    (raise (NotImplementedError)))
  (defn glLoadPaletteFromModelViewMatrixOES [self]
    (raise (NotImplementedError)))
  (defn glMatrixIndexPointerOES_j4_1 [self size type_ stride pointer]
    (raise (NotImplementedError)))
  (defn glMatrixIndexPointerOES_j4_2 [self size type_ stride offset]
    (raise (NotImplementedError)))
  (defn glMatrixIndexPointerOES [self #* args]
    (when (and (= (len args) 4) True (isinstance (get args 0) int) (not (isinstance (get args 0) bool)) (isinstance (get args 1) int) (not (isinstance (get args 1) bool)) (isinstance (get args 2) int) (not (isinstance (get args 2) bool)) (or (is (get args 3) None) (any (gfor base (. (type (get args 3)) __mro__) (= base.__name__ "Buffer")))))
      (return ((. (get __class__.__dict__ "glMatrixIndexPointerOES_j4_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 4)
      (return ((. (get __class__.__dict__ "glMatrixIndexPointerOES_j4_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "glMatrixIndexPointerOES_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glMatrixIndexPointerOES #* args))))
  (defn glWeightPointerOES_j4_1 [self size type_ stride pointer]
    (raise (NotImplementedError)))
  (defn glWeightPointerOES_j4_2 [self size type_ stride offset]
    (raise (NotImplementedError)))
  (defn glWeightPointerOES [self #* args]
    (when (and (= (len args) 4) True (isinstance (get args 0) int) (not (isinstance (get args 0) bool)) (isinstance (get args 1) int) (not (isinstance (get args 1) bool)) (isinstance (get args 2) int) (not (isinstance (get args 2) bool)) (or (is (get args 3) None) (any (gfor base (. (type (get args 3)) __mro__) (= base.__name__ "Buffer")))))
      (return ((. (get __class__.__dict__ "glWeightPointerOES_j4_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 4)
      (return ((. (get __class__.__dict__ "glWeightPointerOES_j4_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "glWeightPointerOES_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (glWeightPointerOES #* args)))))

; from java.nio.Buffer import Buffer
; from java.nio.FloatBuffer import FloatBuffer
; from java.nio.IntBuffer import IntBuffer
; from java.nio.ShortBuffer import ShortBuffer

