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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ByteUtil []
  (setv #^ ByteUtil instance None)
  (defn [staticmethod] getInstance []
    (return ByteUtil.instance))
  (defn __init__ [self]
    None)
  (defn xor [self #^ (get list int) array #^ int mask]
    (setv bytes (* [0] (len array)))
    (setv size (len array))
    (setv index 0)
    (setv currentByte 0)
    (while (< index size)
      (setv currentByte (get array index))
      (setv (get bytes index) (- (% (+ (int (^ currentByte mask)) 128) 256) 128))
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    (return bytes))
  (defn not_ [self #^ (get list int) array]
    (setv bytes (* [0] (len array)))
    (setv size (len array))
    (setv index 0)
    (while (< index size)
      (setv (get bytes index) (- (% (+ (int (bnot (get array index))) 128) 256) 128))
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    (return bytes))
  (defn xorByte [self #^ (get list int) array #^ int index]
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
  (defn compare [self #^ (get list int) newByteArray #^ (get list int) oldByteArray]
    (if (!= (len newByteArray) (len oldByteArray))
      (return False)
      None)
    (setv size (len newByteArray))
    (for [index (range 0 size)]
      (when (!= (get newByteArray index) (get oldByteArray index))
        (return False)))
    (return True))
  (defn compareWithStats [self #^ (get list int) newByteArray #^ int newSize #^ (get list int) oldByteArray #^ (get list int) stats]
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
      (setv (get stats 1) (if (!= (get stats 1) 2147483647) (+ (get stats 1) 1) (- 2147483648))))
    (return True)))

(defn _ByteUtil_instance []
  (return (ByteUtil)))

(lazy_static ByteUtil "instance" _ByteUtil_instance)

