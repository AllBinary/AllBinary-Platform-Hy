; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package javax.microedition.lcdui
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ChoiceGroupImageFactory []
  (setv #^ ChoiceGroupImageFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.MIDPUtil [MIDPUtil])
    (setv self.multiOff [(- (% (+ (int (- 119)) 128) 256) 128) 80 78 71 13 10 26 10 0 0 0 13 73 72 68 82 0 0 0 10 0 0 0 11 2 3 0 0 0 59 0 (- (% (+ (int (- 12)) 128) 256) 128) (- (% (+ (int (- 117)) 128) 256) 128) 0 0 0 6 80 76 84 69 (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) (- (% (+ (int (- 57)) 128) 256) 128) 75 (- (% (+ (int (- 33)) 128) 256) 128) (- (% (+ (int (- 8)) 128) 256) 128) 0 0 0 30 73 68 65 84 120 (- (% (+ (int (- 38)) 128) 256) 128) 99 96 96 96 96 12 101 (- (% (+ (int (- 8)) 128) 256) 128) (- (% (+ (int (- 51)) 128) 256) 128) (- (% (+ (int (- 32)) 128) 256) 128) (- (% (+ (int (- 64)) 128) 256) 128) 32 (- (% (+ (int (- 64)) 128) 256) 128) (- (% (+ (int (- 60)) 128) 256) 128) (- (% (+ (int (- 64)) 128) 256) 128) (- (% (+ (int (- 64)) 128) 256) 128) (- (% (+ (int (- 128)) 128) 256) 128) 11 51 (- (% (+ (int (- 122)) 128) 256) 128) 50 (- (% (+ (int (- 4)) 128) 256) 128) 6 0 63 116 3 1 53 (- (% (+ (int (- 108)) 128) 256) 128) 39 (- (% (+ (int (- 26)) 128) 256) 128) 0 0 0 0 73 69 78 68 (- (% (+ (int (- 82)) 128) 256) 128) 66 96 (- (% (+ (int (- 126)) 128) 256) 128)])
    (setv self.multiOn [(- (% (+ (int (- 119)) 128) 256) 128) 80 78 71 13 10 26 10 0 0 0 13 73 72 68 82 0 0 0 10 0 0 0 11 2 3 0 0 0 59 0 (- (% (+ (int (- 12)) 128) 256) 128) (- (% (+ (int (- 117)) 128) 256) 128) 0 0 0 12 80 76 84 69 (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) 106 106 106 2 2 2 106 (- (% (+ (int (- 103)) 128) 256) 128) 14 (- (% (+ (int (- 47)) 128) 256) 128) 0 0 0 53 73 68 65 84 120 (- (% (+ (int (- 38)) 128) 256) 128) 99 96 96 124 (- (% (+ (int (- 64)) 128) 256) 128) (- (% (+ (int (- 16)) 128) 256) 128) (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 77)) 128) 256) 128) 3 (- (% (+ (int (- 45)) 128) 256) 128) 65 (- (% (+ (int (- 111)) 128) 256) 128) 15 76 12 108 12 76 12 (- (% (+ (int (- 4)) 128) 256) 128) 12 76 12 18 12 76 (- (% (+ (int (- 68)) 128) 256) 128) 127 24 (- (% (+ (int (- 104)) 128) 256) 128) 126 45 96 96 (- (% (+ (int (- 7)) 128) 256) 128) (- (% (+ (int (- 11)) 128) 256) 128) (- (% (+ (int (- 109)) 128) 256) 128) (- (% (+ (int (- 127)) 128) 256) 128) (- (% (+ (int (- 23)) 128) 256) 128) (- (% (+ (int (- 65)) 128) 256) 128) 3 3 (- (% (+ (int (- 29)) 128) 256) 128) 127 (- (% (+ (int (- 122)) 128) 256) 128) (- (% (+ (int (- 113)) 128) 256) 128) 0 5 37 12 (- (% (+ (int (- 34)) 128) 256) 128) 1 (- (% (+ (int (- 99)) 128) 256) 128) (- (% (+ (int (- 83)) 128) 256) 128) 100 0 0 0 0 73 69 78 68 (- (% (+ (int (- 82)) 128) 256) 128) 66 96 (- (% (+ (int (- 126)) 128) 256) 128)])
    (setv self.radioOff [(- (% (+ (int (- 119)) 128) 256) 128) 80 78 71 13 10 26 10 0 0 0 13 73 72 68 82 0 0 0 11 0 0 0 11 2 3 0 0 0 (- (% (+ (int (- 44)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 97)) 128) 256) 128) (- (% (+ (int (- 75)) 128) 256) 128) 0 0 0 9 80 76 84 69 (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) 106 106 106 (- (% (+ (int (- 44)) 128) 256) 128) 13 (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 24)) 128) 256) 128) 0 0 0 42 73 68 65 84 120 (- (% (+ (int (- 38)) 128) 256) 128) 99 96 90 (- (% (+ (int (- 59)) 128) 256) 128) (- (% (+ (int (- 64)) 128) 256) 128) 32 (- (% (+ (int (- 63)) 128) 256) 128) 48 (- (% (+ (int (- 127)) 128) 256) 128) 65 (- (% (+ (int (- 127)) 128) 256) 128) 65 (- (% (+ (int (- 127)) 128) 256) 128) 41 (- (% (+ (int (- 127)) 128) 256) 128) (- (% (+ (int (- 31)) 128) 256) 128) 5 19 3 3 3 50 102 80 96 80 96 (- (% (+ (int (- 6)) 128) 256) 128) (- (% (+ (int (- 63)) 128) 256) 128) 80 (- (% (+ (int (- 64)) 128) 256) 128) (- (% (+ (int (- 64)) 128) 256) 128) (- (% (+ (int (- 76)) 128) 256) 128) (- (% (+ (int (- 118)) 128) 256) 128) 1 0 113 24 5 61 73 (- (% (+ (int (- 68)) 128) 256) 128) (- (% (+ (int (- 100)) 128) 256) 128) 98 0 0 0 0 73 69 78 68 (- (% (+ (int (- 82)) 128) 256) 128) 66 96 (- (% (+ (int (- 126)) 128) 256) 128)])
    (setv self.radioOn [(- (% (+ (int (- 119)) 128) 256) 128) 80 78 71 13 10 26 10 0 0 0 13 73 72 68 82 0 0 0 11 0 0 0 11 2 3 0 0 0 (- (% (+ (int (- 44)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 97)) 128) 256) 128) (- (% (+ (int (- 75)) 128) 256) 128) 0 0 0 12 80 76 84 69 (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 1)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) (- (% (+ (int (- 69)) 128) 256) 128) 106 106 106 2 2 2 106 (- (% (+ (int (- 103)) 128) 256) 128) 14 (- (% (+ (int (- 47)) 128) 256) 128) 0 0 0 50 73 68 65 84 120 (- (% (+ (int (- 38)) 128) 256) 128) 5 (- (% (+ (int (- 63)) 128) 256) 128) 65 13 0 32 12 4 (- (% (+ (int (- 63)) 128) 256) 128) (- (% (+ (int (- 19)) 128) 256) 128) (- (% (+ (int (- 11)) 128) 256) 128) (- (% (+ (int (- 117)) 128) 256) 128) 1 18 68 (- (% (+ (int (- 100)) 128) 256) 128) 10 52 19 94 72 64 17 101 (- (% (+ (int (- 122)) 128) 256) 128) 44 (- (% (+ (int (- 44)) 128) 256) 128) (- (% (+ (int (- 29)) 128) 256) 128) 98 (- (% (+ (int (- 52)) 128) 256) 128) 89 77 (- (% (+ (int (- 102)) 128) 256) 128) 40 2 85 (- (% (+ (int (- 95)) 128) 256) 128) (- (% (+ (int (- 73)) 128) 256) 128) (- (% (+ (int (- 63)) 128) 256) 128) (- (% (+ (int (- 104)) 128) 256) 128) (- (% (+ (int (- 63)) 128) 256) 128) 37 (- (% (+ (int (- 117)) 128) 256) 128) 15 (- (% (+ (int (- 40)) 128) 256) 128) 119 10 41 78 26 (- (% (+ (int (- 79)) 128) 256) 128) 59 0 0 0 0 73 69 78 68 (- (% (+ (int (- 82)) 128) 256) 128) 66 96 (- (% (+ (int (- 126)) 128) 256) 128)])
    (setv self.midpUtil (MIDPUtil.getInstance))
    (setv self.imgMultiOffO (self.midpUtil.createImageFromByteArray self.multiOff 0 (len self.multiOff)))
    (setv self.imgMultiOnO (self.midpUtil.createImageFromByteArray self.multiOn 0 (len self.multiOn)))
    (setv self.imgRadioOffO (self.midpUtil.createImageFromByteArray self.radioOff 0 (len self.radioOff)))
    (setv self.imgRadioOnO (self.midpUtil.createImageFromByteArray self.radioOn 0 (len self.radioOn)))
    (setv self.imgMultiOff self.imgMultiOffO)
    (setv self.imgMultiOn self.imgMultiOnO)
    (setv self.imgRadioOff self.imgRadioOffO)
    (setv self.imgRadioOn self.imgRadioOnO)
    (setv self.imageArray [self.imgMultiOff self.imgMultiOn self.imgRadioOff self.imgRadioOn])
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ChoiceGroupImageFactory.instance))
  (defn getImageArray [self]
    (return self.imageArray))
  (defn init [self #^ (get list Image) imageArray]
    (setv self.imgMultiOff (get imageArray 0))
    (setv (get self.imageArray 0) self.imgMultiOff)
    (setv self.imgMultiOn (get imageArray 1))
    (setv (get self.imageArray 1) self.imgMultiOn)
    (setv self.imgRadioOff (get imageArray 2))
    (setv (get self.imageArray 2) self.imgRadioOff)
    (setv self.imgRadioOn (get imageArray 3))
    (setv (get self.imageArray 3) self.imgRadioOn)
    None))

; from org.allbinary.MIDPUtil import MIDPUtil
(defn _ChoiceGroupImageFactory_instance []
  (return (ChoiceGroupImageFactory)))

(lazy_static ChoiceGroupImageFactory "instance" _ChoiceGroupImageFactory_instance)

