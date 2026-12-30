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
; package org.allbinary.logic.string.tokens
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass UniqueTokens []
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.specialCharacters (BasicArrayListD))
    None)
  (defn __init__ [self]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (__class__._init_fields self)
    (self.specialCharacters.add "!")
    (self.specialCharacters.add "@")
    (self.specialCharacters.add (. (CommonPhoneStrings.getInstance) POUND))
    (self.specialCharacters.add "$")
    (self.specialCharacters.add "%")
    (self.specialCharacters.add "^")
    (self.specialCharacters.add (. (CommonSeps.getInstance) AMPERSAND))
    (self.specialCharacters.add (. (CommonPhoneStrings.getInstance) STAR))
    (self.specialCharacters.add "(")
    (self.specialCharacters.add ")")
    (self.specialCharacters.add "-")
    (self.specialCharacters.add "_")
    (self.specialCharacters.add "+")
    (self.specialCharacters.add "=")
    (self.specialCharacters.add "\\")
    (self.specialCharacters.add "|")
    (self.specialCharacters.add (. (AbPathData.getInstance) EXTENSION_SEP))
    (self.specialCharacters.add ",")
    (self.specialCharacters.add "<")
    (self.specialCharacters.add ">")
    (self.specialCharacters.add "?")
    (self.specialCharacters.add "/")
    (self.specialCharacters.add "~")
    (self.specialCharacters.add "`")
    None)
  (defn getWhithoutDashesAndSkipNumberOnlyTokens [self #^ BasicArrayList stringVector]
    (import org.allbinary.logic.string.tokens.Tokenizer [Tokenizer])
    (import org.allbinary.logic.string.tokens.Tokenizer [Tokenizer])
    (import java.util.HashSet [HashSet])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (setv hashSet (HashSet))
      (setv index 0)
      (setv commonSeps (CommonSeps.getInstance))
      (while (< index (stringVector.size))
        (setv keywords (stringVector.get index))
        (setv tokenizer (Tokenizer commonSeps.COMMA))
        (setv keywordVector (tokenizer.getTokensFromString keywords (BasicArrayListD)))
        (setv forIndex 0)
        (while (< forIndex (keywordVector.size))
          (setv cleanString (keywordVector.get forIndex))
          (setv cleanString (java_trim cleanString))
          (when (!= (cleanString.find "-") (- 1))
            (setv cleanString (. (Replace "-" commonSeps.SPACE) (all cleanString))))
          (hashSet.add cleanString)
          (when (!= (cleanString.find " ") (- 1))
            (setv spaceTokenizer (Tokenizer commonSeps.SPACE))
            (setv subKeywordVector (spaceTokenizer.getTokensFromString cleanString (BasicArrayListD)))
            (setv spaceIndex 0)
            (while (< spaceIndex (subKeywordVector.size))
              (setv subCleanString (subKeywordVector.get spaceIndex))
              (when (and (not (self.isSpecialCharacter subCleanString)) (not (self.numberOnly subCleanString)))
                (hashSet.add subCleanString))
              (+= spaceIndex 1)))
          (+= forIndex 1))
        (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
      (return hashSet)
      (except [e Exception]
        (raise e)))
    None)
  (defn numberOnly [self #^ str subCleaningString]
    (try
      (java_parse_int subCleaningString 10)
      (return True)
      (except [e ValueError]
        (return False)))
    None)
  (defn isSpecialCharacter [self #^ str subCleaningString]
    (for [index (range 0 (self.specialCharacters.size))]
      (when (= (java_compare_to subCleaningString (self.specialCharacters.get index)) 0)
        (return True)))
    (return False)))

; from java.util.HashSet import HashSet
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

