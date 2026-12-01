; Generated Code Do Not Modify
; package org.allbinary.logic.string
(import __future__ [annotations])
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
  (defn append [self string]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (is string None)
      (setv string "null"))
    (setv stringLength (len string))
    (self.ensureCapacity (+ self.currentLength stringLength))
    (setv (cut self.charArray self.currentLength (+ self.currentLength (- stringLength 0)) None) (list (cut string 0 stringLength None)))
    (+= self.currentLength stringLength)
    (return self))
  (defn appendchar [self c]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.ensureCapacity (+ self.currentLength 1))
    (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) c)
    (return self))
  (defn appendCharArray [self charArray start end]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.ensureCapacity (+ self.currentLength (- end start)))
    (for [index (range start end)]
      (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) (get charArray index)))
    (return self))
  (defn appendbyte [self b]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.append (str b))
    (return self))
  (defn appendshort [self b]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.append (str b))
    (return self))
  (defn appendint [self i]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.append (str i))
    (return self))
  (defn appendlong [self l]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.append (str l))
    (return self))
  (defn appendfloat [self f]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.append (str f))
    (return self))
  (defn appendboolean [self bool]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if bool
      (do
        (self.ensureCapacity (+ self.currentLength 4))
        (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) "t")
        (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) "r")
        (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) "u")
        (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) "e"))
      (do
        (self.ensureCapacity (+ self.currentLength 5))
        (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) "f")
        (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) "a")
        (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) "l")
        (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) "s")
        (setv (get self.charArray (- (or (setattr self "currentLength" (+ self.currentLength 1)) self.currentLength) 1)) "e")))
    (return self))
  (defn ensureCapacity [self minSize]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv oldCapacity (len self.charArray))
    (when (> minSize oldCapacity)
      (setv newCapacity (* oldCapacity 3))
      (when (< newCapacity minSize)
        (setv newCapacity minSize))
      (setv copy (* ["\x00"] newCapacity))
      (setv min (self.min (len self.charArray) newCapacity))
      (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy self.charArray 0 copy 0 min))
      (setv self.charArray copy))
    None)
  (defn min [self value value2]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (if (<= value value2) value value2)))
  (defn delete [self start end]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (-= self.currentLength (- end start))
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

