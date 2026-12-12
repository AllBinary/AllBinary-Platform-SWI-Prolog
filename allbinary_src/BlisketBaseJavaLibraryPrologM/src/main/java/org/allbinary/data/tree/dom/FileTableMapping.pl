% Generated Code Do Not Modify

jclass('JcFileTableMapping', 'JObject', ['JcTableMappingInterface'], [f_file = null], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcFileTableMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcFileTableMapping', s, jnew, [l_file],
    [ret(alloc('JcFileTableMapping', jinit_JcFileTableMapping, [l_file], false))]).

jmethod('JcFileTableMapping', i, jinit_JcFileTableMapping, [l_file],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_file), l_file)]).

    
jmethod('JcFileTableMapping', i, jm_getKey, [],
    [nop,
        ret(send(fld(this, f_file), jm_getPath, []))]).

    
jmethod('JcFileTableMapping', i, jm_toVector, [],
    [nop,
        local(l_filePropertyVector, new('JcBasicArrayListD', [])),
        do(send(l_filePropertyVector, jm_add, [send(fld(this, f_file), jm_getAbsolutePath, [])])),
        do(send(l_filePropertyVector, jm_add, [send(fld(this, f_file), jm_getCanonicalPath, [])])),
        do(send(l_filePropertyVector, jm_add, [send(fld(this, f_file), jm_getName, [])])),
        do(send(l_filePropertyVector, jm_add, [send(fld(this, f_file), jm_getParent, [])])),
        do(send(l_filePropertyVector, jm_add, [send(fld(this, f_file), jm_getPath, [])])),
        ret(l_filePropertyVector)]).

    
jmethod('JcFileTableMapping', i, jm_toHashMap, [],
    [nop,
        local(l_filePropertyHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_pathData, scall('JcAbPathData', jm_getInstance, [])),
        local(l_pathUtil, scall('JcPathUtil', jm_getInstance, [])),
        local(l_rootFileName, send(l_pathData, jm_getNameFromPath, [send(l_pathUtil, jm_getWithoutExtension, [send(fld(this, f_file), jm_getPath, [])])])),
        local(l_fileData, scall('JcFileData', jm_getInstance, [])),
        do(send(l_filePropertyHashMap, jm_put, [fld(l_fileData, f_ROOT_NAME), l_rootFileName])),
        do(send(l_filePropertyHashMap, jm_put, [fld(l_fileData, f_ISFILE), send(send(fld(this, f_file), jm_isFile, []), jm_toString, [])])),
        do(send(l_filePropertyHashMap, jm_put, [fld(l_fileData, f_ISDIRECTORY), send(send(fld(this, f_file), jm_isDirectory, []), jm_toString, [])])),
        do(send(l_filePropertyHashMap, jm_put, [fld(l_fileData, f_ISHIDDEN), send(send(fld(this, f_file), jm_isHidden, []), jm_toString, [])])),
        do(send(l_filePropertyHashMap, jm_put, [fld(l_fileData, f_ISABSOLUTE), send(send(fld(this, f_file), jm_isAbsolute, []), jm_toString, [])])),
        do(send(l_filePropertyHashMap, jm_put, [fld(l_fileData, f_ABSOLUTE_PATH), send(fld(this, f_file), jm_getAbsolutePath, [])])),
        do(send(l_filePropertyHashMap, jm_put, [fld(l_fileData, f_CANONICAL_PATH), send(fld(this, f_file), jm_getCanonicalPath, [])])),
        do(send(l_filePropertyHashMap, jm_put, [fld(l_fileData, f_NAME), send(fld(this, f_file), jm_getName, [])])),
        do(send(l_filePropertyHashMap, jm_put, [fld(l_fileData, f_PARENT), send(fld(this, f_file), jm_getParent, [])])),
        do(send(l_filePropertyHashMap, jm_put, [fld(l_fileData, f_PATH), send(fld(this, f_file), jm_getPath, [])])),
        ret(l_filePropertyHashMap)]).

