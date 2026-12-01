; Generated Code Do Not Modify
(import __future__ [annotations])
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

