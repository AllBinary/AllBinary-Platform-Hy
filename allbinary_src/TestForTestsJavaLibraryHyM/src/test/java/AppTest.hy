; Generated Code Do Not Modify
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass AppTest []
  (defn testAddition [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (Assertions.assertEquals 2 (+ 1 1))
    None)
  (defn testStringEquality [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (setv expected "Hello World!")
    (setv actual "Hello World!")
    (Assertions.assertEquals expected actual)
    None)
  (defn testBooleanAssertions [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (Assertions.assertTrue True)
    (Assertions.assertFalse False)
    None))

; from org.junit.jupiter.api.Assertions import Assertions
; from org.junit.jupiter.api.DisplayName import DisplayName
; from org.junit.jupiter.api.Test import Test

