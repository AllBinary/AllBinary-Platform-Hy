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
; package org.allbinary.logic.java.byteutil
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ByteUtil []
  (setv #^ ByteUtil instance None)
  (defn [staticmethod] getInstance []
    (return ByteUtil.instance))
  (defn __init__ [self]
    None)
  (defn xor [self array mask]
    (setv bytes (* [0] (len array)))
    (setv size (len array))
    (setv index 0)
    (setv currentByte 0)
    (while (< index size)
      (setv currentByte (get array index))
      (setv (get bytes index) (- (% (+ (int (^ currentByte mask)) 128) 256) 128))
      (+= index 1))
    (return bytes))
  (defn not_ [self array]
    (setv bytes (* [0] (len array)))
    (setv size (len array))
    (setv index 0)
    (while (< index size)
      (setv (get bytes index) (- (% (+ (int (bnot (get array index))) 128) 256) 128))
      (+= index 1))
    (return bytes))
  (defn xorByte [self array index]
    (setv mask 0)
    (when (= index 0)
      (setv mask 1))
    (when (= index 1)
      (setv mask 2))
    (when (= index 2)
      (setv mask 4))
    (when (= index 3)
      (setv mask 8))
    (when (= index 4)
      (setv mask 16))
    (when (= index 5)
      (setv mask 32))
    (when (= index 6)
      (setv mask 64))
    (when (= index 7)
      (setv mask (- (% (+ (int (- 127)) 128) 256) 128)))
    (return (self.xor array mask)))
  (defn compare [self newByteArray oldByteArray]
    (if (!= (len newByteArray) (len oldByteArray))
      (return False)
      None)
    (setv size (len newByteArray))
    (for [index (range 0 size)]
      (when (!= (get newByteArray index) (get oldByteArray index))
        (return False)))
    (return True))
  (defn compareWithStats [self newByteArray newSize oldByteArray stats]
    (if (!= newSize (len oldByteArray))
      (do
        (setv (get stats 0) (- 1))
        (setv (get stats 2) newSize)
        (setv (get stats 3) (len oldByteArray))
        (return False))
      (setv (get stats 0) newSize))
    (setv (get stats 1) 0)
    (setv size newSize)
    (for [index (range 0 size)]
      (when (!= (get newByteArray index) (get oldByteArray index))
        (return False))
      (+= (get stats 1) 1))
    (return True)))

(defn _ByteUtil_instance []
  (return (ByteUtil)))

(lazy_static ByteUtil "instance" _ByteUtil_instance)

