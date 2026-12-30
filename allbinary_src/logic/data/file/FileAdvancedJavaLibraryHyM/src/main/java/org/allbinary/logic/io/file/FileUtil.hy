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
; package org.allbinary.logic.io.file
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import os)
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
;data/init/views/TestStore/template/type/genericTemplateObjectConfig.xml
(defclass FileUtil []
  (setv #^ FileUtil instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.lockObject (object))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.directory (Directory.getInstance))
    (setv self.logConfigTypeFactory (LogConfigTypeFactory.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.streamUtil (StreamUtil.getInstance))
    (setv self.WRITE_LABEL "Write file: ")
    (setv self.DATA_LABEL " data: ")
    (setv self.WRITE_METHOD "write")
    None)
  (defn [staticmethod] getInstance []
    (return FileUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn write_j2_1 [self #^ InputStream inputStream #^ AbFile file]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (setv dataOutputStream (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile file)))
    ((if (= (. (type self) __name__) "FileUtil") (getattr self "write_j2_2" self.write) self.write) inputStream dataOutputStream)
    None)
  (defn write_j2_2 [self #^ InputStream inputStream #^ AbDataOutputStream dataOutputStream]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (try
      (setv dataOutputStream (. (StreamUtil.getInstance) (get inputStream dataOutputStream (* [0] 16384))))
      (dataOutputStream.flush)
      (finally
        (. (StreamUtil.getInstance) (close dataOutputStream))))
    None)
  (defn write_j3 [self #^ InputStream inputStream #^ AbDataOutputStream dataOutputStream #^ (get list int) buffer]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (try
      (setv dataOutputStream (. (StreamUtil.getInstance) (get inputStream dataOutputStream buffer)))
      (dataOutputStream.flush)
      (finally
        (. (StreamUtil.getInstance) (close dataOutputStream))))
    None)
  (defn copy_j2_1 [self #^ AbFileInputStream dataInputStream #^ AbDataOutputStream dataOutputStream]
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (try
      (setv dataOutputStream (. (StreamUtil.getInstance) (get dataInputStream dataOutputStream (* [0] 16384))))
      (dataOutputStream.flush)
      (finally
        (. (StreamUtil.getInstance) (close dataOutputStream))
        (. (StreamUtil.getInstance) (close dataInputStream))))
    None)
  (defn fixPath [self #^ AbFile file #^ AbPath path #^ AbPath realPath #^ str cloud]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv beginIndex (+ (. (file.getPath) (find cloud)) (len cloud)))
    (setv endIndex (. (file.getPath) (find (file.getName))))
    (setv fixedPathString (+ (if (is-not (setx _js (realPath.toFileSystemString)) None) _js "null") (if (is-not (setx _js (java_substring (file.getPath) beginIndex endIndex)) None) _js "null")))
    (setv fixedPath (AbPath fixedPathString (. (StringUtil.getInstance) EMPTY_STRING)))
    ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "create_j1_1" self.directory.create) self.directory.create) fixedPath)
    (setv string (fixedPath.toFileSystemString))
    (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
      (self.logUtil.putF string self "fixPath"))
    (setv outPath (AbPath string (file.getName)))
    (return outPath))
  (defn copyToCloud_j4_1 [self #^ AbFile file #^ AbPath path #^ AbPath realPath #^ str cloud]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (self.copyToCloud file path realPath cloud False False)
    None)
  (defn copyToCloud_j6 [self #^ AbFile file #^ AbPath path #^ AbPath realPath #^ str cloud #^ bool overwriteNewer #^ bool overwriteAll]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.AbFileLocalInputStream [AbFileLocalInputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv outPath (self.fixPath file path realPath cloud))
      (setv outFile (AbFile.createAbFileFromAbPath outPath))
      (if (not (self.copyPrepare file outFile overwriteNewer overwriteAll))
        (return)
        (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Out File: ")
          (stringBuffer.append (outFile.getPath))
          (stringBuffer.append " In File: ")
          (stringBuffer.append (file.getPath))
          (stringBuffer.append " to cloud.")
          (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) "copyToCloud")))
      (setv dataOutputStream (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile outFile)))
      (setv fileInputStream (AbFileLocalInputStream file))
      ((if (= (. (type self) __name__) "FileUtil") (getattr self "copy_j2_1" self.copy) self.copy) fileInputStream dataOutputStream)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILEERROR)
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Error Copying File File: ")
          (stringBuffer.append (str file))
          (stringBuffer.append " to cloud.")
          (self.logUtil.put (str stringBuffer) (FileUtil.getInstance) "copyToCloud" e))
        (raise e)))
    None)
  (defn copyToCloud_j2 [self #^ AbFile file #^ AbFile outFile]
    ((if (= (. (type self) __name__) "FileUtil") (getattr self "copyToCloud_j4_2" self.copyToCloud) self.copyToCloud) file outFile False False)
    None)
  (defn copyToCloud_j4_2 [self #^ AbFile file #^ AbFile outFile #^ bool overwriteNewer #^ bool overwriteAll]
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.AbFileLocalInputStream [AbFileLocalInputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (if (not (self.copyPrepare file outFile overwriteNewer overwriteAll))
        (return)
        (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
          (stringBuffer.delete 0 (stringBuffer.length))
          (stringBuffer.append "Out File: ")
          (stringBuffer.append (outFile.getPath))
          (stringBuffer.append " In File: ")
          (stringBuffer.append (file.getPath))
          (stringBuffer.append " to cloud.")
          (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) "copyToCloud")))
      (setv dataOutputStream (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile outFile)))
      (setv fileInputStream (AbFileLocalInputStream file))
      ((if (= (. (type self) __name__) "FileUtil") (getattr self "copy_j2_1" self.copy) self.copy) fileInputStream dataOutputStream)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILEERROR)
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Error Copying File File: ")
          (stringBuffer.append (str file))
          (stringBuffer.append " to cloud.")
          (self.logUtil.put (str stringBuffer) (FileUtil.getInstance) "copyToCloud" e))
        (raise e)))
    None)
  (defn copyToCloud [self #* args]
    (when (and (= (len args) 4) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFile")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbPath")))) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "AbPath")))) (or (is (get args 3) None) (isinstance (get args 3) str)))
      (return ((. (get __class__.__dict__ "copyToCloud_j4_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 4)
      (return ((. (get __class__.__dict__ "copyToCloud_j4_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "copyToCloud_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (copyToCloud #* args))))
  (defn copyPrepare [self #^ AbFile fromFile #^ AbFile toFile #^ bool overwriteNewer #^ bool overwriteAll]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (if (toFile.exists)
      (do
        (setv stringBuffer (StringMaker))
        (cond
          overwriteAll
            (do
              (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
                (stringBuffer.delete 0 (stringBuffer.length))
                (stringBuffer.append "Overwriting File: ")
                (stringBuffer.append (toFile.getPath))
                (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) "copyFile"))
              (toFile.delete)
              (toFile.createNewFile))
          (and (< (toFile.lastModified) (fromFile.lastModified)) overwriteNewer)
            (do
              (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
                (stringBuffer.delete 0 (stringBuffer.length))
                (stringBuffer.append "Newer by: ")
                (stringBuffer.appendlong (int (- (fromFile.lastModified) (toFile.lastModified))))
                (stringBuffer.append "ms ")
                (stringBuffer.append "Copying File: ")
                (stringBuffer.append (toFile.getPath))
                (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) "copyFile"))
              (toFile.delete)
              (toFile.createNewFile))
          True
            (do
              (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
                (stringBuffer.delete 0 (stringBuffer.length))
                (stringBuffer.append "File Already Exists")
                (if overwriteNewer
                  (stringBuffer.append " And Is Not Older")
                  (stringBuffer.append " And Not A In Overwrite Mode"))
                (stringBuffer.append (. (CommonLabels.getInstance) COLON_SEP))
                (stringBuffer.append (toFile.getPath))
                (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) "copyFile"))
              (return False))))
      (toFile.createNewFile))
    (return True))
  (defn copyFile_j2 [self #^ AbFile fromFile #^ AbFile toFile]
    (self.copyFile fromFile toFile False False)
    None)
  (defn copyFile_j4 [self #^ AbFile fromFile #^ AbFile toFile #^ bool overwriteNewer #^ bool overwriteAll]
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Copying ")
        (stringBuffer.appendlong (fromFile.length))
        (stringBuffer.append " bytes from File: ")
        (stringBuffer.append (fromFile.getPath))
        (stringBuffer.append " to: ")
        (stringBuffer.append (toFile.getPath))
        (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) "copyFile"))
      (when (not (self.copyPrepare fromFile toFile overwriteNewer overwriteAll))
        (return))
      (setv dataOutputStream (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile toFile)))
      (setv fileInputStream (AbFileInputStream.createFromAbFile fromFile))
      ((if (= (. (type self) __name__) "FileUtil") (getattr self "copy_j2_1" self.copy) self.copy) fileInputStream dataOutputStream)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILEERROR)
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Error Copying File fromFile: ")
          (stringBuffer.append (str fromFile))
          (stringBuffer.append " to: ")
          (stringBuffer.append (str toFile))
          (self.logUtil.put (str stringBuffer) (FileUtil.getInstance) "copyFile" e))
        (raise e)))
    None)
  (defn copyFile [self #* args]
    (setv implementation (__class__.__dict__.get (+ "copyFile_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (copyFile #* args))))
  (defn [staticmethod] getNewDirectory [#^ AbFile fromFile]
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (import org.allbinary.logic.io.AbIOSystem [AbIOSystem])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (setv newDirectory (fromFile.getPath))
    (setv separatorChar (. (FilePathData.getInstance) PATH_START))
    (when (. (AbIOSystem.getInstance) (isType "com.vobject.appengine.java.io"))
      (setv separatorChar (. (AbPathData.getInstance) SEPARATOR)))
    (setv lastIndex (newDirectory.rfind separatorChar))
    (when (>= lastIndex (len newDirectory))
      (setv newDirectory (java_substring newDirectory 0 (if (and (<= (setx _jw (- (len newDirectory) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (setv lastIndex (newDirectory.rfind separatorChar)))
    (return (java_substring newDirectory lastIndex (len newDirectory))))
  (defn copyDirectoryPortion [self #^ AbPath fromDirectoryAbPath #^ AbPath toDirectoryAbPath #^ bool overwriteNewer #^ bool overwriteAll #^ int current #^ int total]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv file (AbFile.createAbFileFromAbPath fromDirectoryAbPath))
    (when (not (java_predicate file "isDirectory"))
      (raise (Exception (+ "Not a directory: " (if (is-not (setx _js (file.getPath)) None) _js "null")))))
    (setv fileList ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "search_j2_2" self.directory.search) self.directory.search) file True))
    (setv size (fileList.size))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Searched: ")
    (stringBuffer.append (file.getPath))
    (stringBuffer.append " Total: ")
    (stringBuffer.appendint size)
    (setv portion (if (and (<= (setx _jw (+ (java_idiv size total) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv start (if (and (<= (setx _jw (* portion current)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv end (if (and (<= (setx _jw (+ start portion)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (when (> end size)
      (setv end size))
    (stringBuffer.append " Section: ")
    (stringBuffer.appendint start)
    (stringBuffer.append " - ")
    (stringBuffer.appendint end)
    (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
      (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) "copySomeFilesToDirectory()"))
    (setv nextFile None)
    (for [index (range start end)]
      (setv nextFile (fileList.get index))
      (if (java_predicate nextFile "isDirectory")
        None
        (do
          (setv path (. (AbPath (nextFile.getPath) (. (StringUtil.getInstance) EMPTY_STRING)) (getPath)))
          (setv beginIndex (len (fromDirectoryAbPath.getPath)))
          (when (< (path.find (URLGLOBALS.getWebappPath)) 0)
            (setv beginIndex (if (and (<= (setx _jw (- beginIndex (len (. (AbPath (URLGLOBALS.getWebappPath) (. (StringUtil.getInstance) EMPTY_STRING)) (getPath))))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
          (setv newPath (+ (if (is-not (setx _js (toDirectoryAbPath.toFileSystemString)) None) _js "null") (if (is-not (setx _js (java_substring path beginIndex)) None) _js "null")))
          (setv toFile (AbFile.createAbFileFromAbPath (AbPath newPath (. (StringUtil.getInstance) EMPTY_STRING))))
          (self.copyFile nextFile toFile overwriteNewer overwriteAll))))
    None)
  (defn copyDirectory [self #^ AbFile fromFile #^ AbFile to]
    (import org.allbinary.logic.io.file.FileWrapperUtil [FileWrapperUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Copying Directory from: ")
        (stringBuffer.append (fromFile.getPath))
        (stringBuffer.append " to: ")
        (stringBuffer.append (to.getPath))
        (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) "copyDirectory"))
      (setv newDirectory (FileUtil.getNewDirectory fromFile))
      (setv newDirectoryAbPath (AbPath (+ (if (is-not (setx _js (to.getPath)) None) _js "null") (if (is-not (setx _js (. (AbPathData.getInstance) SEPARATOR)) None) _js "null") (if (is-not newDirectory None) newDirectory "null")) (. (StringUtil.getInstance) EMPTY_STRING)))
      (when (not ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "create_j1_1" self.directory.create) self.directory.create) newDirectoryAbPath))
        (raise (Exception (+ "Failed to create directory: " (java_str newDirectoryAbPath)))))
      (setv fileArray (FileWrapperUtil.wrapFiles (fromFile.listFiles)))
      (setv size (len fileArray))
      (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Copying ")
        (stringBuffer.appendint size)
        (stringBuffer.append " files from: ")
        (stringBuffer.append (fromFile.getPath))
        (stringBuffer.append " to: ")
        (stringBuffer.append (to.getPath))
        (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) "copyDirectory"))
      (setv file None)
      (for [index (range 0 size)]
        (setv file (get fileArray index))
        (cond
          (java_predicate file "isFile")
            (self.copyFile file (AbFile.createAbFilePathAndName (str newDirectoryAbPath) (file.getName)))
          (java_predicate file "isDirectory")
            (self.copyDirectory file (AbFile.createAbFileFromAbPath newDirectoryAbPath))
          True
            (raise (Exception "File Copy Error"))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILEERROR)
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Error Copying Directory fromFile: ")
          (stringBuffer.append (str fromFile))
          (stringBuffer.append " to: ")
          (stringBuffer.append (str to))
          (self.logUtil.put (str stringBuffer) (FileUtil.getInstance) "copyDirectory" e))
        (raise e)))
    None)
  (defn copy_j2_2 [self #^ AbPath fromAbPath #^ AbPath to]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileWrapperUtil [FileWrapperUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import java.io.File [File])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (setv COPY "copy")
      (try
        (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Copying AbPaths from: ")
          (stringBuffer.append (str fromAbPath))
          (stringBuffer.append " to: ")
          (stringBuffer.append (str to))
          (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) COPY))
        (when (is fromAbPath None)
          (raise (Exception "Cannot Copy From A Null Location")))
        (when (is to None)
          (raise (Exception "Cannot Copy To A Null Location")))
        (setv fromLocationFile (AbFile.createAbFileFromAbPath fromAbPath))
        (setv toLocationFile (AbFile.createAbFileFromAbPath to))
        (cond
          (java_predicate fromLocationFile "isFile")
            (if (java_predicate toLocationFile "isDirectory")
              (do
                (setv file (AbFile.createAbFileWithChild toLocationFile (fromLocationFile.getName)))
                (self.copyFile fromLocationFile file)
                (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
                  (setv stringBuffer (StringMaker))
                  (stringBuffer.append "Copied file=")
                  (stringBuffer.append (fromLocationFile.getName))
                  (stringBuffer.append " from: ")
                  (stringBuffer.append (fromLocationFile.getPath))
                  (stringBuffer.append " to: ")
                  (stringBuffer.append (toLocationFile.getPath))
                  (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) COPY)))
              (do
                (self.copyFile fromLocationFile toLocationFile)
                (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
                  (setv stringBuffer (StringMaker))
                  (stringBuffer.append "Copied file with new name ")
                  (stringBuffer.append " from: ")
                  (stringBuffer.append (fromLocationFile.getPath))
                  (stringBuffer.append " to: ")
                  (stringBuffer.append (toLocationFile.getPath))
                  (self.logUtil.putF (str stringBuffer) (FileUtil.getInstance) COPY))))
          (and (java_predicate fromLocationFile "isDirectory") (java_predicate toLocationFile "isDirectory"))
            (if (= (get (fromAbPath.toFileSystemString) (if (and (<= (setx _jw (- (len (fromAbPath.toFileSystemString)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) os.sep)
              (do
                (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
                  (self.logUtil.putF "Copying subdirectories" (FileUtil.getInstance) COPY))
                (setv fileArray (FileWrapperUtil.wrapFiles (fromLocationFile.listFiles)))
                (for [index (range 0 (len fileArray))]
                  (setv file (get fileArray index))
                  (cond
                    (java_predicate file "isFile")
                      (do
                        (setv aFile (AbFile.createAbFileWithChild toLocationFile (file.getName)))
                        (self.copyFile file aFile))
                    (java_predicate file "isDirectory")
                      (self.copyDirectory file toLocationFile)
                    True
                      (raise (Exception "File Copy Error"))))
                (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
                  (self.logUtil.putF "Copied subdirectories" (FileUtil.getInstance) COPY)))
              (do
                (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
                  (self.logUtil.putF "Copyinhg directory" (FileUtil.getInstance) COPY))
                (self.copyDirectory fromLocationFile toLocationFile)
                (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILE)
                  (self.logUtil.putF "Copied directory" (FileUtil.getInstance) COPY)))))
        (return True)
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains self.logConfigTypeFactory.FILEERROR)
            (setv stringBuffer (StringMaker))
            (stringBuffer.append "Error Copying fromAbPath: ")
            (stringBuffer.append (str fromAbPath))
            (stringBuffer.append " to: ")
            (stringBuffer.append (str to))
            (self.logUtil.put (str stringBuffer) (FileUtil.getInstance) COPY e))
          (raise e))))
    None)
  (defn copy [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFileInputStream")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbDataOutputStream")))))
      (return ((. (get __class__.__dict__ "copy_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "copy_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "copy_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (copy #* args))))
  (defn shouldSkip [self #^ AbFile file #^ (get list str) skipFiles]
    (setv size (len skipFiles))
    (setv skipFile None)
    (for [index (range 0 size)]
      (setv skipFile (get skipFiles index))
      (when (= (java_compare_to (file.getPath) skipFile) 0)
        (return True)))
    (return False))
  (defn write_j2_3 [self #^ str filePath #^ str string]
    (import java.io.OutputStream [OutputStream])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv dataOutputStream None)
    (try
      (PreLogUtil.put (str (. (StringMaker) (append self.WRITE_LABEL) (append filePath) (append self.DATA_LABEL) (append string))) self self.WRITE_METHOD)
      (setv fileInputStreamFactory (FileStreamFactory.getInstance))
      (setv fileOutputStream (fileInputStreamFactory.getFileOutputStreamInstance (. (StringUtil.getInstance) EMPTY_STRING) filePath))
      (setv dataOutputStream (AbDataOutputStream fileOutputStream))
      (dataOutputStream.write (java_get_bytes string) 0 (len string))
      (dataOutputStream.flush)
      (finally
        (. (StreamUtil.getInstance) (close dataOutputStream))))
    None)
  (defn write [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "InputStream")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbFile")))))
      (return ((. (get __class__.__dict__ "write_j2_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "InputStream")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbDataOutputStream")))))
      (return ((. (get __class__.__dict__ "write_j2_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "write_j2_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "write_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (write #* args))))
  (defn loadFileAsList [self #^ AbFile file #^ int max #^ (get list int) byteArray1]
    (import org.allbinary.logic.io.file.FileUtil2 [FileUtil2])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (. (FileUtil2.getInstance) (loadFileAsList file max byteArray1)))))

; from java.io.InputStream import InputStream
; from java.io.OutputStream import OutputStream
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.AbFileInputStream import AbFileInputStream
; from org.allbinary.logic.io.AbFileLocalInputStream import AbFileLocalInputStream
; from org.allbinary.logic.io.AbIOSystem import AbIOSystem
; from org.allbinary.logic.io.DataOutputStreamFactory import DataOutputStreamFactory
; from org.allbinary.logic.io.FileStreamFactory import FileStreamFactory
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.directory.Directory import Directory
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from java.io.File import File
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _FileUtil_instance []
  (return (FileUtil)))

(lazy_static FileUtil "instance" _FileUtil_instance)

