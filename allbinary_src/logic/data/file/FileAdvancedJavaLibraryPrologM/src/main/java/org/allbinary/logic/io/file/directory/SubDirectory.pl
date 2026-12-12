% Generated Code Do Not Modify

jclass('JcSubDirectory', 'JObject', [], [f_directory = null], ['instance' = null], 'org.allbinary.logic.io.file.directory', class).

jmethod('JcSubDirectory', s, jclinit, [],
    [nop,
        set(sf('JcSubDirectory', 'instance'), new('JcSubDirectory', []))]).

    
jmethod('JcSubDirectory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSubDirectory', 'instance'))]).

    
jmethod('JcSubDirectory', s, jnew, [],
    [ret(alloc('JcSubDirectory', jinit_JcSubDirectory, [], false))]).

jmethod('JcSubDirectory', i, jinit_JcSubDirectory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, []))]).

    
jmethod('JcSubDirectory', i, jm_search, [l_fileFilter, l_file],
    [ret(overload(this, [jm_search__1, jm_search__2, jm_search__3], [['L:JcFileFilter', 'L:JcAbFile'], ['T', 'L:JcAbFile'], ['I', 'L:JcAbFile']], [l_fileFilter, l_file]))]).

jmethod('JcSubDirectory', i, jm_search__1, [l_fileFilter, l_file],
    [nop,
        ret(send(fld(this, f_directory), jm_search, [l_fileFilter, l_file, true]))]).

    
jmethod('JcSubDirectory', i, jm_search, [l_file],
    [nop,
        ret(send(fld(this, f_directory), jm_search, [l_file, true]))]).

    
jmethod('JcSubDirectory', i, jm_search__2, [l_searchValue, l_file],
    [nop,
        ret(send(fld(this, f_directory), jm_search, [l_searchValue, l_file, true]))]).

    
jmethod('JcSubDirectory', i, jm_search__3, [l_level, l_file],
    [nop,
        ret(send(fld(this, f_directory), jm_search, [l_level, l_file, true]))]).

    
jmethod('JcSubDirectory', s, jm_toString, [l_files],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_NEW_LINE, fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)),
        local(l_size, send(l_files, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_file, send(l_files, jm_get, [l_index])),
            do(send(l_stringBuffer, jm_append, [send(l_file, jm_getPath, [])])),
            do(send(l_stringBuffer, jm_append, [l_NEW_LINE]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

