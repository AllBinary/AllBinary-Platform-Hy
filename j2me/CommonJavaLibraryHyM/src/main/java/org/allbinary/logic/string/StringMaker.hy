; Generated Code Do Not Modify
; package org.allbinary.logic.string
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass StringMaker []
  (defn _init_fields [self]
    (when (not-in "charArray" (vars self))
      (setv self.charArray None))
    (when (not-in "currentLength" (vars self))
      (setv self.currentLength 0))
    None)
  (defn __init__ [self]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv self.charArray (* ["\x00"] 20))
    None)
  (defn append [self #^ str string]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (is string None)
      (setv string "null"))
    (setv stringLength (len string))
    (self.ensureCapacity (if (and (<= (setx _jw (+ self.currentLength stringLength)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv (cut self.charArray self.currentLength (+ self.currentLength (- stringLength 0)) None) (list (cut string 0 stringLength None)))
    (setv self.currentLength (if (and (<= (setx _jw (+ self.currentLength stringLength)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (return self))
  (defn appendchar [self #^ str c]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.ensureCapacity (if (and (<= (setx _jw (+ self.currentLength 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) c)
    (return self))
  (defn appendCharArray [self #^ (get list str) charArray #^ int start #^ int end]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.ensureCapacity (if (and (<= (setx _jw (+ self.currentLength (- end start))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (for [index (range start end)]
      (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) (get charArray index)))
    (return self))
  (defn appendbyte [self #^ int b]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.append (java_str b))
    (return self))
  (defn appendshort [self #^ int b]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.append (java_str b))
    (return self))
  (defn appendint [self #^ int i]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.append (java_str i))
    (return self))
  (defn appendlong [self #^ long l]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.append (str l))
    (return self))
  (defn appendfloat [self #^ float f]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.append (java_float_str f))
    (return self))
  (defn appendboolean [self #^ bool bool]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if bool
      (do
        (self.ensureCapacity (if (and (<= (setx _jw (+ self.currentLength 4)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) "t")
        (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) "r")
        (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) "u")
        (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) "e"))
      (do
        (self.ensureCapacity (if (and (<= (setx _jw (+ self.currentLength 5)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) "f")
        (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) "a")
        (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) "l")
        (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) "s")
        (setv (get self.charArray (or (setattr self "currentLength" (if (< (setx _jo1 self.currentLength) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1)) "e")))
    (return self))
  (defn ensureCapacity [self #^ int minSize]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv oldCapacity (len self.charArray))
    (when (> minSize oldCapacity)
      (setv newCapacity (if (and (<= (setx _jw (* oldCapacity 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (when (< newCapacity minSize)
        (setv newCapacity minSize))
      (setv copy (* ["\x00"] newCapacity))
      (setv min (self.min (len self.charArray) newCapacity))
      (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy self.charArray 0 copy 0 min))
      (setv self.charArray copy))
    None)
  (defn min [self #^ int value #^ int value2]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (if (<= value value2) value value2)))
  (defn delete [self #^ int start #^ int end]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv self.currentLength (if (and (<= (setx _jw (- self.currentLength (- end start))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (return self))
  (defn length [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.currentLength))
  (defn toString [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (. "" (join (cut self.charArray 0 (+ 0 self.currentLength) None)))))
  (defn __str__ [self]
    (return (self.toString))))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor

