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
(import math)
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GLUtil []
  (setv #^ GLUtil instance None)
  (defn _init_fields [self]
    (setv self.BYTES_PER_FLOAT 4)
    (setv self.NULL_FLOAT_BUFFER (. (ByteBuffer.allocateDirect 0) (asFloatBuffer)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GLUtil.instance))
  (defn makeFloatBuffer3 [self p_a p_b p_c]
    (setv b (ByteBuffer.allocateDirect (* 3 self.BYTES_PER_FLOAT)))
    (b.order (ByteOrder.nativeOrder))
    (setv buffer (b.asFloatBuffer))
    (buffer.put p_a)
    (buffer.put p_b)
    (buffer.put p_c)
    (self.position buffer 0)
    (return buffer))
  (defn makeFloatBuffer4 [self p_a p_b p_c p_d]
    (setv b (ByteBuffer.allocateDirect (* 4 self.BYTES_PER_FLOAT)))
    (b.order (ByteOrder.nativeOrder))
    (setv buffer (b.asFloatBuffer))
    (buffer.put p_a)
    (buffer.put p_b)
    (buffer.put p_c)
    (buffer.put p_d)
    (self.position buffer 0)
    (return buffer))
  (defn makeFloatBuffer [self byteBuffer]
    (setv b (ByteBuffer.allocateDirect (* (byteBuffer.limit) self.BYTES_PER_FLOAT)))
    (b.order (ByteOrder.nativeOrder))
    (setv buffer (b.asFloatBuffer))
    (setv unsigned 0)
    (setv v 0.0)
    (while (java_predicate byteBuffer "hasRemaining")
      (setv unsigned (& (int (byteBuffer.get)) 0xff))
      (setv v (/ (float unsigned) 255.0))
      (buffer.put v))
    (self.position buffer 0)
    (return buffer))
  (defn position [self buffer newPosition]
    (return (buffer.position newPosition)))
  (defn rotateUVs [self uvs angleDegrees pivotU pivotV]
    (setv angleRad (math.radians angleDegrees))
    (setv cosA (math.cos angleRad))
    (setv sinA (math.sin angleRad))
    (for [i (range 0 (len uvs) 2)]
      (setv u (get uvs i))
      (setv v (get uvs (+ i 1)))
      (setv du (- u pivotU))
      (setv dv (- v pivotV))
      (setv ru (+ (- (* du cosA) (* dv sinA)) pivotU))
      (setv rv (+ (* du sinA) (* dv cosA) pivotV))
      (setv (get uvs i) ru)
      (setv (get uvs (+ i 1)) rv))
    None))

; from java.nio.Buffer import Buffer
; from java.nio.ByteBuffer import ByteBuffer
; from java.nio.ByteOrder import ByteOrder
; from java.nio.FloatBuffer import FloatBuffer
(defn _GLUtil_instance []
  (return (GLUtil)))

(lazy_static GLUtil "instance" _GLUtil_instance)

