; Generated Code Do Not Modify
; package org.allbinary.logic.math.permutations
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.visitor.Visitor [Visitor])
(defclass [java_inherited_overloads] ObjectPermutationVisitor [Visitor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "data" None))
    (. (vars self) (setdefault "stringBuilder" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (when (not-in "data" (vars self))
      (setv self.data None))
    (setv self.stringBuilder (StringMaker))
    None)
  (defn __init__ [self #^ (get list object) data]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.data data)
    None)
  (defn visit [self #^ object anyType]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (self.stringBuilder.delete 0 (self.stringBuilder.length))
    (self.print_ self.data self.stringBuilder)
    (return (. (NullUtil.getInstance) NULL_OBJECT)))
  (defn print__j1 [self #^ (get list object) data]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuilder (StringMaker))
    (self.print_ data stringBuilder)
    None)
  (defn print__j2 [self #^ (get list object) data #^ StringMaker stringBuilder]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv tsUtil (TsUtil.getInstance))
    (setv size (len data))
    (for [i (range 0 size)]
      (stringBuilder.appendint (int (tsUtil.hashCode (get data i))))
      (stringBuilder.append (. (CommonSeps.getInstance) SPACE)))
    (print (if (is-not (setx _js (str stringBuilder)) None) _js "null"))
    None)
  (defn print_ [self #* args]
    (setv implementation (__class__.__dict__.get (+ "print__j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (print_ #* args)))))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

