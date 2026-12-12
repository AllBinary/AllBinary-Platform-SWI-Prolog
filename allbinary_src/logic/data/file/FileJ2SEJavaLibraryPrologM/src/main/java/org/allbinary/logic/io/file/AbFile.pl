% Generated Code Do Not Modify

jclass('JcAbFile', 'JObject', ['JcAbFileInterface'], [f_file = null], ['NULL_FILE' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcAbFile', s, jclinit, [],
    [nop,
        set(sf('JcAbFile', 'NULL_FILE'), scall('JcAbFile', jm_createAbFileFromRawPath, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcAbFile', s, jm_createAbFileWithChild, [l_file, l_childPathName],
    [nop,
        ret(new('JcAbFile', [new('JcFile', [send(l_file, jm_getFile, []), l_childPathName])]))]).

    
jmethod('JcAbFile', s, jm_createAbFile, [l_filePath],
    [nop,
        ret(new('JcAbFile', [new('JcFile', [send(new('JcAbPath', [l_filePath, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), jm_toFileSystemString, [])])]))]).

    
jmethod('JcAbFile', s, jm_createAbFilePathAndName, [l_filePath, l_fileName],
    [nop,
        ret(new('JcAbFile', [new('JcFile', [send(new('JcAbPath', [l_filePath, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), jm_toFileSystemString, []), l_fileName])]))]).

    
jmethod('JcAbFile', s, jm_createAbFileFromAbPath, [l_abPath],
    [nop,
        ret(new('JcAbFile', [new('JcFile', [send(l_abPath, jm_toFileSystemString, [])])]))]).

    
jmethod('JcAbFile', s, jm_createAbFileFromRawPath, [l_filePath],
    [nop,
        ret(new('JcAbFile', [new('JcFile', [l_filePath])]))]).

    
jmethod('JcAbFile', s, jnew, [l_file],
    [ret(alloc('JcAbFile', jinit_JcAbFile, [l_file], false))]).

jmethod('JcAbFile', i, jinit_JcAbFile, [l_file],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_file), l_file)]).

    
jmethod('JcAbFile', i, jm_getFile, [],
    [nop,
        ret(fld(this, f_file))]).

    
jmethod('JcAbFile', i, jm_getName, [],
    [nop,
        ret(send(fld(this, f_file), jm_getName, []))]).

    
jmethod('JcAbFile', i, jm_getParent, [],
    [nop,
        ret(send(fld(this, f_file), jm_getParent, []))]).

    
jmethod('JcAbFile', i, jm_getParentFile, [],
    [nop,
        ret(send(fld(this, f_file), jm_getParentFile, []))]).

    
jmethod('JcAbFile', i, jm_getPath, [],
    [nop,
        ret(send(fld(this, f_file), jm_getPath, []))]).

    
jmethod('JcAbFile', i, jm_isAbsolute, [],
    [nop,
        ret(send(fld(this, f_file), jm_isAbsolute, []))]).

    
jmethod('JcAbFile', i, jm_getAbsolutePath, [],
    [nop,
        ret(send(fld(this, f_file), jm_getAbsolutePath, []))]).

    
jmethod('JcAbFile', i, jm_getAbsoluteFile, [],
    [nop,
        ret(send(fld(this, f_file), jm_getAbsoluteFile, []))]).

    
jmethod('JcAbFile', i, jm_getCanonicalPath, [],
    [nop,
        ret(send(fld(this, f_file), jm_getCanonicalPath, []))]).

    
jmethod('JcAbFile', i, jm_getCanonicalFile, [],
    [nop,
        ret(send(fld(this, f_file), jm_getCanonicalFile, []))]).

    
jmethod('JcAbFile', i, jm_toURI, [],
    [nop,
        ret(send(fld(this, f_file), jm_toURI, []))]).

    
jmethod('JcAbFile', i, jm_canRead, [],
    [nop,
        ret(send(fld(this, f_file), jm_canRead, []))]).

    
jmethod('JcAbFile', i, jm_canWrite, [],
    [nop,
        ret(send(fld(this, f_file), jm_canWrite, []))]).

    
jmethod('JcAbFile', i, jm_exists, [],
    [nop,
        ret(send(fld(this, f_file), jm_exists, []))]).

    
jmethod('JcAbFile', i, jm_isDirectory, [],
    [nop,
        ret(send(fld(this, f_file), jm_isDirectory, []))]).

    
jmethod('JcAbFile', i, jm_isFile, [],
    [nop,
        ret(send(fld(this, f_file), jm_isFile, []))]).

    
jmethod('JcAbFile', i, jm_isHidden, [],
    [nop,
        ret(send(fld(this, f_file), jm_isHidden, []))]).

    
jmethod('JcAbFile', i, jm_lastModified, [],
    [nop,
        ret(send(fld(this, f_file), jm_lastModified, []))]).

    
jmethod('JcAbFile', i, jm_length, [],
    [nop,
        ret(conv(l, send(fld(this, f_file), jm_length, [])))]).

    
jmethod('JcAbFile', i, jm_createNewFile, [],
    [nop,
        ret(send(fld(this, f_file), jm_createNewFile, []))]).

    
jmethod('JcAbFile', i, jm_delete, [],
    [nop,
        ret(send(fld(this, f_file), jm_delete, []))]).

    
jmethod('JcAbFile', i, jm_deleteOnExit, [],
    [nop,
        do(send(fld(this, f_file), jm_deleteOnExit, []))]).

    
jmethod('JcAbFile', i, jm_list, [],
    [nop,
        ret(send(fld(this, f_file), jm_list, []))]).

    
jmethod('JcAbFile', i, jm_listWithFilter, [l_filter],
    [nop,
        ret(send(fld(this, f_file), jm_list, [l_filter]))]).

    
jmethod('JcAbFile', i, jm_listFiles, [],
    [nop,
        ret(send(fld(this, f_file), jm_listFiles, []))]).

    
jmethod('JcAbFile', i, jm_listFilesFileNameFilter, [l_filter],
    [nop,
        ret(send(fld(this, f_file), jm_listFiles, [l_filter]))]).

    
jmethod('JcAbFile', i, jm_listFilesFileFilter, [l_filter],
    [nop,
        ret(send(fld(this, f_file), jm_listFiles, [l_filter]))]).

    
jmethod('JcAbFile', i, jm_mkdir, [],
    [nop,
        ret(send(fld(this, f_file), jm_mkdir, []))]).

    
jmethod('JcAbFile', i, jm_mkdirs, [],
    [nop,
        ret(send(fld(this, f_file), jm_mkdirs, []))]).

    
jmethod('JcAbFile', i, jm_renameTo, [l_dest],
    [nop,
        ret(send(fld(this, f_file), jm_renameTo, [send(l_dest, jm_getFile, [])]))]).

    
jmethod('JcAbFile', i, jm_setLastModified, [l_time],
    [nop,
        ret(send(fld(this, f_file), jm_setLastModified, [l_time]))]).

    
jmethod('JcAbFile', i, jm_setReadOnly, [],
    [nop,
        ret(send(fld(this, f_file), jm_setReadOnly, []))]).

    
jmethod('JcAbFile', i, jm_setWritable, [l_writable, l_ownerOnly],
    [nop,
        ret(send(fld(this, f_file), jm_setExecutable, [l_writable, l_ownerOnly]))]).

    
jmethod('JcAbFile', i, jm_setWritable, [l_writable],
    [nop,
        ret(send(fld(this, f_file), jm_setWritable, [l_writable]))]).

    
jmethod('JcAbFile', i, jm_setReadable, [l_readable, l_ownerOnly],
    [nop,
        ret(send(fld(this, f_file), jm_setReadable, [l_readable, l_ownerOnly]))]).

    
jmethod('JcAbFile', i, jm_setReadable, [l_readable],
    [nop,
        ret(send(fld(this, f_file), jm_setReadable, [l_readable]))]).

    
jmethod('JcAbFile', i, jm_setExecutable, [l_executable, l_ownerOnly],
    [nop,
        ret(send(fld(this, f_file), jm_setExecutable, [l_executable, l_ownerOnly]))]).

    
jmethod('JcAbFile', i, jm_setExecutable, [l_executable],
    [nop,
        ret(send(fld(this, f_file), jm_setExecutable, [l_executable]))]).

    
jmethod('JcAbFile', i, jm_canExecute, [],
    [nop,
        ret(send(fld(this, f_file), jm_canExecute, []))]).

    
jmethod('JcAbFile', i, jm_getTotalSpace, [],
    [nop,
        ret(send(fld(this, f_file), jm_getTotalSpace, []))]).

    
jmethod('JcAbFile', i, jm_getFreeSpace, [],
    [nop,
        ret(send(fld(this, f_file), jm_getFreeSpace, []))]).

    
jmethod('JcAbFile', i, jm_getUsableSpace, [],
    [nop,
        ret(send(fld(this, f_file), jm_getUsableSpace, []))]).

    
jmethod('JcAbFile', i, jm_compareTo, [l_pathname],
    [nop,
        ret(send(fld(this, f_file), jm_compareTo, [l_pathname]))]).

    
jmethod('JcAbFile', i, jm_equals, [l_obj],
    [nop,
        ret(send(scall('JcTsUtil', jm_getInstance, []), jm_equalsNotstring, [fld(this, f_file), l_obj]))]).

    
jmethod('JcAbFile', i, jm_hashCode, [],
    [nop,
        ret(send(fld(this, f_file), jm_hashCode, []))]).

    
jmethod('JcAbFile', i, jm_toString, [],
    [nop,
        ret(send(fld(this, f_file), jm_toString, []))]).

