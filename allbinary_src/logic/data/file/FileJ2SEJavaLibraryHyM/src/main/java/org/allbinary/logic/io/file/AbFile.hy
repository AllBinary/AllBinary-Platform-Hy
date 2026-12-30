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
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.io.file.AbFileInterface [AbFileInterface])
(defclass AbFile [AbFileInterface]
  (setv #^ AbFile NULL_FILE None)
  (defn _init_fields [self]
    (when (not-in "file" (vars self))
      (setv self.file None))
    None)
  (defn [staticmethod] createAbFileWithChild [#^ AbFile file #^ str childPathName]
    (import java.io.File [File])
    (return (AbFile (File (file.getFile) childPathName))))
  (defn [staticmethod] createAbFile [#^ str filePath]
    (import java.io.File [File])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (AbFile (File (. (AbPath filePath (. (StringUtil.getInstance) EMPTY_STRING)) (toFileSystemString))))))
  (defn [staticmethod] createAbFilePathAndName [#^ str filePath #^ str fileName]
    (import java.io.File [File])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (AbFile (File (. (AbPath filePath (. (StringUtil.getInstance) EMPTY_STRING)) (toFileSystemString)) fileName))))
  (defn [staticmethod] createAbFileFromAbPath [#^ AbPath abPath]
    (import java.io.File [File])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbFile (File (abPath.toFileSystemString)))))
  (defn [staticmethod] createAbFileFromRawPath [#^ str filePath]
    (import java.io.File [File])
    (return (AbFile (File filePath))))
  (defn __init__ [self #^ File file]
    (import java.io.File [File])
    (__class__._init_fields self)
    (setv self.file file)
    None)
  (defn getFile [self]
    (import java.io.File [File])
    (return self.file))
  (defn getName [self]
    (return (self.file.getName)))
  (defn getParent [self]
    (return (self.file.getParent)))
  (defn getParentFile [self]
    (return (self.file.getParentFile)))
  (defn getPath [self]
    (return (self.file.getPath)))
  (defn isAbsolute [self]
    (return (java_predicate self.file "isAbsolute")))
  (defn getAbsolutePath [self]
    (return (self.file.getAbsolutePath)))
  (defn getAbsoluteFile [self]
    (return (self.file.getAbsoluteFile)))
  (defn getCanonicalPath [self]
    (return (self.file.getCanonicalPath)))
  (defn getCanonicalFile [self]
    (return (self.file.getCanonicalFile)))
  (defn toURI [self]
    (return (self.file.toURI)))
  (defn canRead [self]
    (return (self.file.canRead)))
  (defn canWrite [self]
    (return (self.file.canWrite)))
  (defn exists [self]
    (return (self.file.exists)))
  (defn isDirectory [self]
    (return (java_predicate self.file "isDirectory")))
  (defn isFile [self]
    (return (java_predicate self.file "isFile")))
  (defn isHidden [self]
    (return (java_predicate self.file "isHidden")))
  (defn lastModified [self]
    (return (self.file.lastModified)))
  (defn length [self]
    (return (self.file.length)))
  (defn createNewFile [self]
    (return (self.file.createNewFile)))
  (defn delete [self]
    (return (self.file.delete)))
  (defn deleteOnExit [self]
    (self.file.deleteOnExit)
    None)
  (defn list_ [self]
    (return (self.file.list_)))
  (defn listWithFilter [self #^ FilenameFilter filter]
    (import java.io.FilenameFilter [FilenameFilter])
    (return (self.file.list_ filter)))
  (defn listFiles [self]
    (return (self.file.listFiles)))
  (defn listFilesFileNameFilter [self #^ FilenameFilter filter]
    (import java.io.FilenameFilter [FilenameFilter])
    (return (self.file.listFiles filter)))
  (defn listFilesFileFilter [self #^ FileFilter filter]
    (return (self.file.listFiles filter)))
  (defn mkdir [self]
    (return (self.file.mkdir)))
  (defn mkdirs [self]
    (return (self.file.mkdirs)))
  (defn renameTo [self #^ AbFile dest]
    (return (self.file.renameTo (dest.getFile))))
  (defn setLastModified [self #^ long time]
    (return (self.file.setLastModified time)))
  (defn setReadOnly [self]
    (return (self.file.setReadOnly)))
  (defn setWritable_j2 [self #^ bool writable #^ bool ownerOnly]
    (return (self.file.setExecutable writable ownerOnly)))
  (defn setWritable_j1 [self #^ bool writable]
    (return (self.file.setWritable writable)))
  (defn setWritable [self #* args]
    (setv implementation (__class__.__dict__.get (+ "setWritable_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (setWritable #* args))))
  (defn setReadable_j2 [self #^ bool readable #^ bool ownerOnly]
    (return (self.file.setReadable readable ownerOnly)))
  (defn setReadable_j1 [self #^ bool readable]
    (return (self.file.setReadable readable)))
  (defn setReadable [self #* args]
    (setv implementation (__class__.__dict__.get (+ "setReadable_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (setReadable #* args))))
  (defn setExecutable_j2 [self #^ bool executable #^ bool ownerOnly]
    (return (self.file.setExecutable executable ownerOnly)))
  (defn setExecutable_j1 [self #^ bool executable]
    (return (self.file.setExecutable executable)))
  (defn setExecutable [self #* args]
    (setv implementation (__class__.__dict__.get (+ "setExecutable_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (setExecutable #* args))))
  (defn canExecute [self]
    (return (self.file.canExecute)))
  (defn getTotalSpace [self]
    (return (self.file.getTotalSpace)))
  (defn getFreeSpace [self]
    (return (self.file.getFreeSpace)))
  (defn getUsableSpace [self]
    (return (self.file.getUsableSpace)))
  (defn compareTo [self #^ File pathname]
    (import java.io.File [File])
    (return (self.file.compareTo pathname)))
  (defn equals [self #^ object obj]
    (import org.allbinary.TsUtil [TsUtil])
    (return (. (TsUtil.getInstance) (equalsNotstring self.file obj))))
  (defn __eq__ [self #^ object other]
    (return (self.equals other)))
  (defn hashCode [self]
    (return (hash self.file)))
  (defn __hash__ [self]
    (return (self.hashCode)))
  (defn toString [self]
    (return (str self.file)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.io.File import File
; from java.io.FileFilter import FileFilter
; from java.io.FilenameFilter import FilenameFilter
; from java.io.IOException import IOException
; from java.net.URI import URI
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _AbFile_NULL_FILE []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (AbFile.createAbFileFromRawPath (. (StringUtil.getInstance) EMPTY_STRING))))

(lazy_static AbFile "NULL_FILE" _AbFile_NULL_FILE)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.net.URI [URI])

