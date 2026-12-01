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
  (defn _constructor2_1 [self key value]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (__class__._init_fields self)
    (setv self.hashMap (. (StdUtil.getInstance) (createHashMap)))
    (self.hashMap.put [key] [value])
    None)
  (defn _constructor2_2 [self keys values]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (__class__._init_fields self)
    (setv self.hashMap (. (StdUtil.getInstance) (createHashMap)))
    (self.hashMap.put keys values)
    None)
  (defn _constructor1 [self hashMap]
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (setv self.hashMap hashMap)
    None)
  (defn all [self replace]
    (return (self.upTo replace (- 2147483648))))
  (defn upTo [self replace total]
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
        (setv begin (replace.find (get keys 0) index))
        (if (!= begin (- 1))
          (do
            (+= foundTotal 1)
            (when (= (% foundTotal 100) 0)
              (print (+ self.FOUND_KEY (str foundTotal))))
            (setv nextKey (get keys 0))
            (setv end (+ begin (len nextKey)))
            (newStringBuffer.delete 0 (newStringBuffer.length))
            (newStringBuffer.append (cut replace 0 begin None))
            (newStringBuffer.append (get values 0))
            (setv index (newStringBuffer.length))
            (newStringBuffer.append (cut replace end (len replace) None))
            (setv replace (str newStringBuffer))
            (when (> (len keys) 1)
              (setv nextSecondKey (get keys 1))
              (setv begin2 (replace.find nextSecondKey index))
              (when (!= begin2 (- 1))
                (setv end2 (+ begin2 (len nextSecondKey)))
                (newStringBuffer.delete 0 (newStringBuffer.length))
                (newStringBuffer.append (cut replace 0 begin2 None))
                (newStringBuffer.append (get values 1))
                (setv index (newStringBuffer.length))
                (newStringBuffer.append (cut replace end2 (len replace) None))
                (setv replace (str newStringBuffer))))
            (+= totalNumberOfReplaces 1)
            (when (and (!= total (- 2147483648)) (>= totalNumberOfReplaces total))
              (break)))
          (break))))
    (when (> totalNumberOfReplaces 0)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) REPLACE))
        (self.logUtil.putF (+ "Total Number Of Replaces: " (str totalNumberOfReplaces)) self self.ALL)))
    (return replace))
  (defn line [self replace]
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
        (setv begin (replace.find key index))
        (if (!= begin (- 1))
          (do
            (print self.FOUND_KEY)
            (setv end (+ (replace.find "\n" (+ begin (len key))) 1))
            (when (>= end 0)
              (newStringBuffer.append (cut replace 0 begin None))
              (setv index (newStringBuffer.length))
              (newStringBuffer.append (cut replace end (len replace) None))
              (setv replace (str newStringBuffer))
              (+= totalNumberOfReplaces 1)))
          (break))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) REPLACE))
      (self.logUtil.putF (+ "Total Number Of Replaces: " (str totalNumberOfReplaces)) self self.ALL))
    (return replace))
  (defn [staticmethod] main [args]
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
      (print (+ "Old String: " testString))
      (setv testString (replace.all testString))
      (print (+ "New String: " testString))
      (setv replaceCat (Replace "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz" stringUtil.EMPTY_STRING))
      (setv testString (replaceCat.all testString))
      (print (+ "New String: " testString))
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

