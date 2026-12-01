; Generated Code Do Not Modify
; package org.allbinary.util
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_equals])
;This is a very fast and simple resizable list.
(defclass BasicArrayList []
  (setv #^ str SIZE ", Size: ")
  (defn _init_fields [self]
    (setv self.arrayUtil (ArrayUtil.getInstance))
    (when (not-in "objectArray" (vars self))
      (setv self.objectArray None))
    (setv self.currentIndex 0)
    None)
  (defn __init__ [self objectArray]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv self.objectArray objectArray)
    None)
  (defn addAt [self index element]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (or (> index self.currentIndex) (< index 0))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (. (CommonLabels.getInstance) INDEX_LABEL))
      (stringBuffer.appendint index)
      (stringBuffer.append BasicArrayList.SIZE)
      (stringBuffer.appendint self.currentIndex)
      (raise (IndexError (str stringBuffer))))
    (self.ensureCapacity (+ self.currentIndex 1))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy self.objectArray index self.objectArray (+ index 1) (- self.currentIndex index)))
    (setv (get self.objectArray index) element)
    (+= self.currentIndex 1)
    None)
  (defn add [self anyType]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.ensureCapacity (+ self.currentIndex 1))
    (setv (get self.objectArray (- (or (setattr self "currentIndex" (+ self.currentIndex 1)) self.currentIndex) 1)) anyType)
    (return True))
  (defn removeAt [self index]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (>= index self.currentIndex)
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (. (CommonLabels.getInstance) INDEX_LABEL))
      (stringBuffer.appendint index)
      (stringBuffer.append BasicArrayList.SIZE)
      (stringBuffer.appendint self.currentIndex)
      (raise (IndexError (str stringBuffer))))
    (setv oldValue (get self.objectArray index))
    (setv numMoved (- self.currentIndex index 1))
    (when (> numMoved 0)
      (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy self.objectArray (+ index 1) self.objectArray index numMoved)))
    (setv (get self.objectArray (or (setattr self "currentIndex" (- self.currentIndex 1)) self.currentIndex)) None)
    (return oldValue))
  (defn remove [self anyType]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if (is anyType None)
      (for [index (range 0 self.currentIndex)]
        (when (is (get self.objectArray index) None)
          (setv numMoved (- self.currentIndex index 1))
          (when (> numMoved 0)
            (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy self.objectArray (+ index 1) self.objectArray index numMoved)))
          (setv (get self.objectArray (or (setattr self "currentIndex" (- self.currentIndex 1)) self.currentIndex)) None)
          (return True)))
      (for [index (range 0 self.currentIndex)]
        (when (or (= anyType (get self.objectArray index)) (java_equals anyType (get self.objectArray index)))
          (setv numMoved (- self.currentIndex index 1))
          (when (> numMoved 0)
            (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy self.objectArray (+ index 1) self.objectArray index numMoved)))
          (setv (get self.objectArray (or (setattr self "currentIndex" (- self.currentIndex 1)) self.currentIndex)) None)
          (return True))))
    (return False))
  (defn removeAll2 [self list_]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv result True)
    (setv size (list_.size))
    (for [index (range 0 size)]
      (if (self.remove (list_.get index))
        None
        (setv result False)))
    (return result))
  (defn addAll2 [self list_]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.ensureCapacity (+ self.currentIndex list_.currentIndex))
    (setv listSize list_.currentIndex)
    (for [index (range 0 listSize)]
      (setv (get self.objectArray (- (or (setattr self "currentIndex" (+ self.currentIndex 1)) self.currentIndex) 1)) (get list_.objectArray index)))
    (return True))
  (defn addAllList [self list_]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv newObjectArray (list_.toArray))
    (return (self.addAll newObjectArray)))
  (defn addAll [self newObjectArray]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv numSize (len newObjectArray))
    (self.ensureCapacity (+ self.currentIndex numSize))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy newObjectArray 0 self.objectArray self.currentIndex numSize))
    (+= self.currentIndex numSize)
    (return (!= numSize 0)))
  (defn ensureCapacity [self minSize]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv oldCapacity (len self.objectArray))
    (when (> minSize oldCapacity)
      (setv newCapacity (+ (>> (int (* oldCapacity 3)) (& (int 1) 31)) 1))
      (when (< newCapacity minSize)
        (setv newCapacity minSize))
      (setv self.objectArray (self.arrayUtil.copyOf self.objectArray newCapacity)))
    None)
  (defn trimToSize [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv oldCapacity (len self.objectArray))
    (when (< self.currentIndex oldCapacity)
      (setv self.objectArray (self.arrayUtil.copyOf self.objectArray self.currentIndex)))
    None)
  (defn indexOf [self anyType]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if (is anyType None)
      (for [i (range 0 self.currentIndex)]
        (when (is (get self.objectArray i) None)
          (return i)))
      (for [i (range 0 self.currentIndex)]
        (when (java_equals anyType (get self.objectArray i))
          (return i))))
    (return (- 1)))
  (defn lastIndexOf [self anyType]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if (is anyType None)
      (for [i (range (- self.currentIndex 1) (- 0 1) (- 1))]
        (when (is (get self.objectArray i) None)
          (return i)))
      (for [i (range (- self.currentIndex 1) (- 0 1) (- 1))]
        (when (java_equals anyType (get self.objectArray i))
          (return i))))
    (return (- 1)))
  (defn get [self index]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (>= index self.currentIndex)
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (. (CommonLabels.getInstance) INDEX_LABEL))
      (stringBuffer.appendint index)
      (stringBuffer.append BasicArrayList.SIZE)
      (stringBuffer.appendint self.currentIndex)
      (raise (IndexError (str stringBuffer))))
    (return (get self.objectArray index)))
  (defn set [self index element]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (>= index self.currentIndex)
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (. (CommonLabels.getInstance) INDEX_LABEL))
      (stringBuffer.appendint index)
      (stringBuffer.append BasicArrayList.SIZE)
      (stringBuffer.appendint self.currentIndex)
      (raise (IndexError (str stringBuffer))))
    (setv oldValue (get self.objectArray index))
    (setv (get self.objectArray index) element)
    (return oldValue))
  (defn clear [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (for [i (range 0 self.currentIndex)]
      (setv (get self.objectArray i) None))
    (setv self.currentIndex 0)
    None)
  (defn size [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.currentIndex))
  (defn isEmpty [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (= self.currentIndex 0)))
  (defn contains [self anyType]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (>= (self.indexOf anyType) 0)))
  (defn toArray [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (self.arrayUtil.copyOf self.objectArray self.currentIndex)))
  (defn toArrayType [self objectArray]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (< (len objectArray) self.currentIndex)
      (return (self.arrayUtil.copyOfType self.objectArray self.currentIndex (type objectArray))))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy self.objectArray 0 objectArray 0 self.currentIndex))
    (when (> (len objectArray) self.currentIndex)
      (setv (get objectArray self.currentIndex) None))
    (return objectArray))
  (defn clone [self]
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv size (self.size))
    (setv list_ (BasicArrayListS size))
    (setv anyType None)
    (for [index (range 0 size)]
      (setv anyType (get self.objectArray index))
      (list_.add anyType))
    (return list_))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv COMMA_SEP (. (CommonSeps.getInstance) COMMA_SEP))
    (setv stringBuffer (StringMaker))
    (for [index (range 0 self.currentIndex)]
      (stringBuffer.append (str (get self.objectArray index)))
      (stringBuffer.append COMMA_SEP))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from jsinterop.annotations.JsProperty import JsProperty
(import org.allbinary.util.ArrayUtil [ArrayUtil])

