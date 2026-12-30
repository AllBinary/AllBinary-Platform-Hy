; Generated Code Do Not Modify
; package org.allbinary.util
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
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
  (defn copyOf [self #^ (get list object) original #^ int newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (self.copyOfType original newLength (type original))))
  (defn copyOfType [self #^ (get list object) original #^ int newLength #^ type newType]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [None] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfbyte [self #^ (get list int) original #^ int newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfshort [self #^ (get list int) original #^ int newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfint [self #^ (get list int) original #^ int newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOflong [self #^ (get list int) original #^ int newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfchar [self #^ (get list str) original #^ int newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* ["\x00"] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOffloat [self #^ (get list float) original #^ int newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0.0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfdouble [self #^ (get list float) original #^ int newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [0.0] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn copyOfboolean [self #^ (get list bool) original #^ int newLength]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv copy (* [False] newLength))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy original 0 copy 0 (self.mathUtil.min (len original) newLength)))
    (return copy))
  (defn reverse [self #^ (get list int) intArray]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv length (if (and (<= (setx _jw (- (len intArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv temp 0)
    (setv size (java_idiv length 2))
    (for [index (range 0 (+ size 1))]
      (setv temp (get intArray index))
      (setv (get intArray index) (get intArray (- length index)))
      (setv (get intArray (- length index)) temp))
    None)
  (defn flip [self #^ (get list int) intArray #^ int width #^ int height]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv length (if (and (<= (setx _jw (- height 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv temp 0)
    (setv index 0)
    (setv rowIndex 0)
    (for [y (range 0 (+ (java_idiv length 2) 1))]
      (for [x (range 0 width)]
        (setv rowIndex (if (and (<= (setx _jw (* (- length y) width)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv index (if (and (<= (setx _jw (+ x (* y width))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv temp (get intArray index))
        (setv (get intArray index) (get intArray (+ rowIndex x)))
        (setv (get intArray (+ rowIndex x)) temp)))
    None)
  (defn toStringFromTwoDimensionaArray [self #^ (get list (get list int)) twoDimensionalIntArray]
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
        (stringBuffer.appendint (get (get twoDimensionalIntArray index) index2))
        (stringBuffer.append commonSeps.COMMA_SEP))
      (stringBuffer.append commonSeps.BRACE_CLOSE)
      (stringBuffer.append commonSeps.NEW_LINE))
    (return (str stringBuffer)))
  (defn toStringFromObjectArray [self #^ (get list object) objectArray]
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
  (defn toStringFromByteArray [self #^ (get list int) byteArray]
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

