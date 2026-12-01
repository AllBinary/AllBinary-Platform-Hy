; Generated Code Do Not Modify
; package org.allbinary.util
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ArrayUtil []
  (setv #^ ArrayUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (setv self.mathUtil (MathUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return ArrayUtil.instance))
  (defn copyOf [self original newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (self.copyOfType original newLength (type original))))
  (defn copyOfType [self original newLength newType]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [None] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfbyte [self original newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfshort [self original newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfint [self original newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOflong [self original newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfchar [self original newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* ["\x00"] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOffloat [self original newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0.0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfdouble [self original newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0.0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfboolean [self original newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [False] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn reverse [self intArray]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv length (- (len intArray) 1))
    (setv temp 0)
    (setv size (int (/ length 2)))
    (for [index (range 0 (+ size 1))]
      (setv temp (get intArray index))
      (setv (get intArray index) (get intArray (- length index)))
      (setv (get intArray (- length index)) temp))
    None)
  (defn flip [self intArray width height]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv length (- height 1))
    (setv temp 0)
    (setv index 0)
    (setv rowIndex 0)
    (for [y (range 0 (+ (int (/ length 2)) 1))]
      (for [x (range 0 width)]
        (setv rowIndex (* (- length y) width))
        (setv index (+ x (* y width)))
        (setv temp (get intArray index))
        (setv (get intArray index) (get intArray (+ rowIndex x)))
        (setv (get intArray (+ rowIndex x)) temp)))
    None)
  (defn toStringFromTwoDimensionaArray [self twoDimensionalIntArray]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv stringBuffer (StringMaker))
    (setv commonSeps (CommonSeps.getInstance))
    (setv endIndex (len twoDimensionalIntArray))
    (setv endIndex2 (len (get twoDimensionalIntArray 0)))
    (for [index (range 0 endIndex)]
      (stringBuffer.append commonSeps.BRACE_OPEN)
      (for [index2 (range 0 endIndex2)]
        (stringBuffer.appendint (int (get (get twoDimensionalIntArray index) index2)))
        (stringBuffer.append commonSeps.COMMA_SEP))
      (stringBuffer.append commonSeps.BRACE_CLOSE)
      (stringBuffer.append commonSeps.NEW_LINE))
    (return (str stringBuffer)))
  (defn toStringFromObjectArray [self objectArray]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv stringBuffer (StringMaker))
    (setv commonSeps (CommonSeps.getInstance))
    (for [index (range 0 (len objectArray))]
      (stringBuffer.append (. (StringUtil.getInstance) (toString (get objectArray index))))
      (stringBuffer.append commonSeps.COMMA_SEP))
    (return (str stringBuffer)))
  (defn toStringFromByteArray [self byteArray]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv stringBuffer (StringMaker))
    (setv commonSeps (CommonSeps.getInstance))
    (for [index (range 0 (len byteArray))]
      (stringBuffer.appendbyte (get byteArray index))
      (stringBuffer.append commonSeps.COMMA_SEP))
    (return (str stringBuffer))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.math.MathUtil import MathUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from jsinterop.annotations.JsMethod import JsMethod
(defn _ArrayUtil_instance []
  (return (ArrayUtil)))

(lazy_static ArrayUtil "instance" _ArrayUtil_instance)

