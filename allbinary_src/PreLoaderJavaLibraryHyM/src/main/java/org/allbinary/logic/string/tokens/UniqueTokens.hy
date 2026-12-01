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
  (defn getWhithoutDashesAndSkipNumberOnlyTokens [self stringVector]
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
        (for [forIndex (range 0 (keywordVector.size))]
          (setv cleanString (keywordVector.get forIndex))
          (setv cleanString (cleanString.strip))
          (when (!= (cleanString.find "-") (- 1))
            (setv cleanString (. (Replace "-" commonSeps.SPACE) (all cleanString))))
          (hashSet.add cleanString)
          (when (!= (cleanString.find " ") (- 1))
            (setv spaceTokenizer (Tokenizer commonSeps.SPACE))
            (setv subKeywordVector (spaceTokenizer.getTokensFromString cleanString (BasicArrayListD)))
            (for [spaceIndex (range 0 (subKeywordVector.size))]
              (setv subCleanString (subKeywordVector.get spaceIndex))
              (when (and (not (self.isSpecialCharacter subCleanString)) (not (self.numberOnly subCleanString)))
                (hashSet.add subCleanString)))))
        (+= index 1))
      (return hashSet)
      (except [e Exception]
        (raise e)))
    None)
  (defn numberOnly [self subCleaningString]
    (try
      (int subCleaningString)
      (return True)
      (except [e ValueError]
        (return False)))
    None)
  (defn isSpecialCharacter [self subCleaningString]
    (for [index (range 0 (self.specialCharacters.size))]
      (when (= (- (> subCleaningString (self.specialCharacters.get index)) (< subCleaningString (self.specialCharacters.get index))) 0)
        (return True)))
    (return False)))

; from java.util.HashSet import HashSet
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

