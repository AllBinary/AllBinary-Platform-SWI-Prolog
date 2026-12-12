% Generated Code Do Not Modify

jclass('JcDirectory', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.io.file.directory', class).

jmethod('JcDirectory', s, jclinit, [],
    [nop,
        set(sf('JcDirectory', 'instance'), new('JcDirectory', []))]).

    
jmethod('JcDirectory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDirectory', 'instance'))]).

    
jmethod('JcDirectory', s, jnew, [],
    [ret(alloc('JcDirectory', jinit_JcDirectory, [], false))]).

jmethod('JcDirectory', i, jinit_JcDirectory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDirectory', i, jm_create, [l_directoryAbPath],
    [ret(overload(this, [jm_create__1, jm_create__2], [['L:JcAbPath'], ['T']], [l_directoryAbPath]))]).

jmethod('JcDirectory', i, jm_create__1, [l_directoryAbPath],
    [nop,
        ret(send(this, jm_create, [send(l_directoryAbPath, jm_toFileSystemString, [])]))]).

    
jmethod('JcDirectory', i, jm_remove, [l_existingDirectoryAbPath],
    [ret(overload(this, [jm_remove__1, jm_remove__2], [['L:JcAbPath'], ['T']], [l_existingDirectoryAbPath]))]).

jmethod('JcDirectory', i, jm_remove__1, [l_existingDirectoryAbPath],
    [nop,
        do(send(this, jm_remove, [send(l_existingDirectoryAbPath, jm_toFileSystemString, [])]))]).

    
jmethod('JcDirectory', i, jm_create__2, [l_directory],
    [nop,
        try([
            local(l_directoryFile, send(scall('JcFileFactory', jm_getInstance, []), jm_getInstance, [l_directory])),
            if(not(send(l_directoryFile, jm_isDirectory, [])), [
                do(scall('JcPreLogUtil', jm_put, [cat(str("Creating Directories: "), str(l_directory)), this, "create"])),
                if(not(send(l_directoryFile, jm_mkdirs, [])), [
                    ret(false)], [])], []),
            ret(true)], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, [cat(str("Error Creating Directories: "), str(l_directory)), this, "create", l_e])),
            ret(false)])], none)]).

    
jmethod('JcDirectory', i, jm_remove__2, [l_existingDirectory],
    [nop,
        local(l_existingDirectoryFile, send(scall('JcFileFactory', jm_getInstance, []), jm_getInstance, [l_existingDirectory])),
        if(send(l_existingDirectoryFile, jm_isDirectory, []), [
            if(cmp(gt, alen(send(l_existingDirectoryFile, jm_list, [])), 0), [
                throw(new('JcException', [cat(str(cat(str("Did not remove category: "), str(l_existingDirectory))), str(" because files exist"))]))], [
                if(send(l_existingDirectoryFile, jm_delete, []), [
                do(scall('JcPreLogUtil', jm_put, [cat(str("Successfully Removed: "), str(l_existingDirectory)), "Directory", "remove"]))], [])])], [
            throw(new('JcException', [cat(str("Category Directory Is Missing:"), str(l_existingDirectory))]))])]).

    
jmethod('JcDirectory', i, jm_search, [l_fileFilter, l_file],
    [ret(overload(this, [jm_search__1, jm_search__2, jm_search__3, jm_search__4], [['L:JcFileFilter', 'L:JcAbFile'], ['L:JcAbFile', 'Z'], ['T', 'L:JcAbFile'], ['I', 'L:JcAbFile']], [l_fileFilter, l_file]))]).

jmethod('JcDirectory', i, jm_search__1, [l_fileFilter, l_file],
    [nop,
        ret(send(this, jm_search, [l_fileFilter, l_file, false]))]).

    
jmethod('JcDirectory', i, jm_search, [l_fileFilter, l_file, l_isRecursiveSearch],
    [ret(overload(this, [jm_search__1, jm_search__2, jm_search__3], [['L:JcFileFilter', 'L:JcAbFile', 'Z'], ['T', 'L:JcAbFile', 'Z'], ['I', 'L:JcAbFile', 'Z']], [l_fileFilter, l_file, l_isRecursiveSearch]))]).

jmethod('JcDirectory', i, jm_search__1, [l_fileFilter, l_file, l_isRecursiveSearch],
    [nop,
        local(l_fileList, new('JcBasicArrayListD', [])),
        local(l_recursiveFileList, null),
        if(send(l_file, jm_isDirectory, []), [
            local(l_fileArray, send(l_file, jm_listFilesFileFilter, [l_fileFilter])),
            if(eq(l_fileArray, null), [
                ret(l_fileList)], []),
            local(l_files, scall('JcFileWrapperUtil', jm_wrapFiles, [l_fileArray])),
            if(eq(l_files, null), [
                ret(l_fileList)], []),
            local(l_size, alen(l_files)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_fileList, jm_add, [idx(l_files, l_index)])),
                if(l_isRecursiveSearch, [
                    set(l_recursiveFileList, send(this, jm_search, [l_fileFilter, idx(l_files, l_index), l_isRecursiveSearch])),
                    do(send(l_fileList, jm_addAllList, [l_recursiveFileList]))], [])])], []),
        ret(l_fileList)]).

    
jmethod('JcDirectory', i, jm_search, [l_file],
    [nop,
        ret(send(this, jm_search, [l_file, false]))]).

    
jmethod('JcDirectory', i, jm_search__2, [l_file, l_isRecursiveSearch],
    [nop,
        local(l_fileList, new('JcBasicArrayListD', [])),
        local(l_recursiveFileList, null),
        if(send(l_file, jm_isDirectory, []), [
            local(l_fileArray, send(l_file, jm_listFiles, [])),
            if(eq(l_fileArray, null), [
                ret(l_fileList)], []),
            local(l_files, scall('JcFileWrapperUtil', jm_wrapFiles, [l_fileArray])),
            if(eq(l_files, null), [
                ret(l_fileList)], []),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_files)), [do(pre(l_index, i, 1))], [
                do(send(l_fileList, jm_add, [idx(l_files, l_index)])),
                if(l_isRecursiveSearch, [
                    set(l_recursiveFileList, send(this, jm_search, [idx(l_files, l_index), l_isRecursiveSearch])),
                    do(send(l_fileList, jm_addAllList, [l_recursiveFileList]))], [])])], []),
        ret(l_fileList)]).

    
jmethod('JcDirectory', i, jm_search__3, [l_searchValue, l_file],
    [nop,
        ret(send(this, jm_search, [l_searchValue, l_file, false]))]).

    
jmethod('JcDirectory', i, jm_search__2, [l_searchValue, l_file, l_isRecursiveSearch],
    [nop,
        local(l_fileList, new('JcBasicArrayListD', [])),
        local(l_recursiveFileList, null),
        if(send(l_file, jm_isDirectory, []), [
            local(l_fileArray, send(l_file, jm_listFiles, [])),
            if(eq(l_fileArray, null), [
                ret(l_fileList)], []),
            local(l_files, scall('JcFileWrapperUtil', jm_wrapFiles, [l_fileArray])),
            if(eq(l_files, null), [
                ret(l_fileList)], []),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_files)), [do(pre(l_index, i, 1))], [
                if(cmp(ge, send(send(idx(l_files, l_index), jm_getPath, []), jm_indexOf, [l_searchValue]), 0), [
                    do(send(l_fileList, jm_add, [idx(l_files, l_index)]))], []),
                if(l_isRecursiveSearch, [
                    set(l_recursiveFileList, send(this, jm_search, [l_searchValue, idx(l_files, l_index), l_isRecursiveSearch])),
                    do(send(l_fileList, jm_addAllList, [l_recursiveFileList]))], [])])], []),
        ret(l_fileList)]).

    
jmethod('JcDirectory', i, jm_search__4, [l_level, l_file],
    [nop,
        ret(send(this, jm_search, [l_level, l_file, false]))]).

    
jmethod('JcDirectory', i, jm_search__3, [l_level, l_file, l_isRecursiveSearch],
    [nop,
        local(l_fileList, new('JcBasicArrayListD', [])),
        local(l_recursiveFileList, null),
        if(send(l_file, jm_isDirectory, []), [
            local(l_fileArray, send(l_file, jm_listFiles, [])),
            if(eq(l_fileArray, null), [
                ret(l_fileList)], []),
            local(l_files, scall('JcFileWrapperUtil', jm_wrapFiles, [l_fileArray])),
            if(eq(l_files, null), [
                ret(l_fileList)], []),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_files)), [do(pre(l_index, i, 1))], [
                do(send(l_fileList, jm_add, [idx(l_files, l_index)])),
                if(cmp(le, l_level, 0), [
                    ret(l_fileList)], []),
                set(l_recursiveFileList, send(this, jm_search, [bin(i, sub, l_level, 1), idx(l_files, l_index), l_isRecursiveSearch])),
                do(send(l_fileList, jm_addAllList, [l_recursiveFileList]))])], []),
        ret(l_fileList)]).

