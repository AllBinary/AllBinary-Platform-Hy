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
; package org.allbinary.logic.string.regex.replace
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass Replace []
  (defn _init_fields [self]
    (import org.allbinary.J2SEUtil [J2SEUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.j2seUtil (J2SEUtil.getInstance))
    (setv self.REPLACERS_ "Replacers: ")
    (setv self.ALL "all")
    (setv self.FOUND_KEY "found key total: ")
    (when (not-in "hashMap" (vars self))
      (setv self.hashMap None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__.__jconstructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn __jconstructor2 [self #* args]
    (if (and True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (isinstance (get args 1) str)))
      (__class__._constructor2_1 self #* args)
      (__class__._constructor2_2 self #* args))
    None)
  (defn _constructor2_1 [self #^ str key #^ str value]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (__class__._init_fields self)
    (setv self.hashMap (. (StdUtil.getInstance) (createHashMap)))
    (self.hashMap.put [key] [value])
    None)
  (defn _constructor2_2 [self #^ (get list str) keys #^ (get list str) values]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (__class__._init_fields self)
    (setv self.hashMap (. (StdUtil.getInstance) (createHashMap)))
    (self.hashMap.put keys values)
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (setv self.hashMap hashMap)
    None)
  (defn all [self #^ str replace]
    (return (self.upTo replace (- 2147483648))))
  (defn upTo [self #^ str replace #^ int total]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (setv newStringBuffer (StringMaker))
    (setv totalNumberOfReplaces 0)
    (setv keys None)
    (setv values None)
    (setv keyArray (self.j2seUtil.getHashMapAsArray self.hashMap))
    (setv size (len keyArray))
    (for [index2 (range 0 size)]
      (setv keys (get keyArray index2))
      (setv values (self.hashMap.get keys))
      (setv foundTotal 0)
      (setv index 0)
      (setv nextKey None)
      (setv end 0)
      (setv nextSecondKey None)
      (setv begin2 0)
      (while (< index (len replace))
        (setv begin (java_index_of replace (get keys 0) index))
        (if (!= begin (- 1))
          (do
            (setv foundTotal (if (!= foundTotal 9223372036854775807) (+ foundTotal 1) (- 9223372036854775808)))
            (when (= (if (>= foundTotal 0) (% foundTotal 100) (- (% (- foundTotal) 100))) 0)
              (print (+ (if (is-not self.FOUND_KEY None) self.FOUND_KEY "null") (str foundTotal))))
            (setv nextKey (get keys 0))
            (setv end (if (and (<= (setx _jw (+ begin (len nextKey))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (newStringBuffer.delete 0 (newStringBuffer.length))
            (newStringBuffer.append (java_substring replace 0 begin))
            (newStringBuffer.append (get values 0))
            (setv index (newStringBuffer.length))
            (newStringBuffer.append (java_substring replace end (len replace)))
            (setv replace (str newStringBuffer))
            (when (> (len keys) 1)
              (setv nextSecondKey (get keys 1))
              (setv begin2 (java_index_of replace nextSecondKey index))
              (when (!= begin2 (- 1))
                (setv end2 (if (and (<= (setx _jw (+ begin2 (len nextSecondKey))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
                (newStringBuffer.delete 0 (newStringBuffer.length))
                (newStringBuffer.append (java_substring replace 0 begin2))
                (newStringBuffer.append (get values 1))
                (setv index (newStringBuffer.length))
                (newStringBuffer.append (java_substring replace end2 (len replace)))
                (setv replace (str newStringBuffer))))
            (setv totalNumberOfReplaces (if (!= totalNumberOfReplaces 2147483647) (+ totalNumberOfReplaces 1) (- 2147483648)))
            (when (and (!= total (- 2147483648)) (>= totalNumberOfReplaces total))
              (break)))
          (break))))
    (when (> totalNumberOfReplaces 0)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) REPLACE))
        (self.logUtil.putF (+ "Total Number Of Replaces: " (str totalNumberOfReplaces)) self self.ALL)))
    (return replace))
  (defn line [self #^ str replace]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (setv newStringBuffer (StringMaker))
    (setv totalNumberOfReplaces 0)
    (setv key None)
    (setv value None)
    (setv keyArray (self.j2seUtil.getHashMapAsArray self.hashMap))
    (setv size (len keyArray))
    (for [index2 (range 0 size)]
      (setv key (get keyArray index2))
      (setv value (self.hashMap.get key))
      (setv index 0)
      (while (< index (len replace))
        (newStringBuffer.delete 0 (newStringBuffer.length))
        (setv begin (java_index_of replace key index))
        (if (!= begin (- 1))
          (do
            (print (if (is-not self.FOUND_KEY None) self.FOUND_KEY "null"))
            (setv end (+ (java_index_of replace "\n" (if (and (<= (setx _jw (+ begin (len key))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) 1))
            (when (>= end 0)
              (newStringBuffer.append (java_substring replace 0 begin))
              (setv index (newStringBuffer.length))
              (newStringBuffer.append (java_substring replace end (len replace)))
              (setv replace (str newStringBuffer))
              (setv totalNumberOfReplaces (if (!= totalNumberOfReplaces 2147483647) (+ totalNumberOfReplaces 1) (- 2147483648)))))
          (break))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) REPLACE))
      (self.logUtil.putF (+ "Total Number Of Replaces: " (str totalNumberOfReplaces)) self self.ALL))
    (return replace))
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.globals.AppUrlGlobals [AppUrlGlobals])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (setv stringUtil (StringUtil.getInstance))
      (setv appUrlGlobals (AppUrlGlobals))
      (appUrlGlobals.setWebappPath "G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")
      (URLGLOBALS.init appUrlGlobals)
      (setv testString "\"super gun\" big tank \"goodgunriflegun")
      (setv replace (Replace "gun" "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"))
      (print (+ "Old String: " (if (is-not testString None) testString "null")))
      (setv testString (replace.all testString))
      (print (+ "New String: " (if (is-not testString None) testString "null")))
      (setv replaceCat (Replace "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz" stringUtil.EMPTY_STRING))
      (setv testString (replaceCat.all testString))
      (print (+ "New String: " (if (is-not testString None) testString "null")))
      (except [e Exception]
        None))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.J2SEUtil import J2SEUtil
; from org.allbinary.globals.AppUrlGlobals import AppUrlGlobals
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory

