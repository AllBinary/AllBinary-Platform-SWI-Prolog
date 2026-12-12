% Generated Code Do Not Modify

jclass('JcFileListFetcher', 'JObject', [], [f_subDirectory = null], ['instance' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcFileListFetcher', s, jclinit, [],
    [nop,
        set(sf('JcFileListFetcher', 'instance'), new('JcFileListFetcher', []))]).

jmethod('JcFileListFetcher', s, jnew, [],
    [ret(alloc('JcFileListFetcher', jinit_JcFileListFetcher, [], false))]).

jmethod('JcFileListFetcher', i, jinit_JcFileListFetcher, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_subDirectory), scall('JcSubDirectory', jm_getInstance, []))]).

    
jmethod('JcFileListFetcher', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileListFetcher', 'instance'))]).

    
jmethod('JcFileListFetcher', i, jm_getFiles, [l_path],
    [nop,
        try([
            local(l_files, send(fld(this, f_subDirectory), jm_search, [scall('JcAbFile', jm_createAbFile, [l_path])])),
            ret(l_files)], [c(['JcException'], l_e, [
            do(send(l_e, jm_printStackTrace, [])),
            do(rt(println, [str(cat(str(cat(str(cat(str("Error: "), str(l_e))), str(jesc("\\nMsg: ")))), str(send(l_e, jm_getMessage, []))))]))])], none),
        ret(null)]).

    
jmethod('JcFileListFetcher', i, jm_getFiles, [l_path, l_includeExtensions],
    [ret(overload(this, [jm_getFiles__1, jm_getFiles__2], [['T', '['], ['T', 'T']], [l_path, l_includeExtensions]))]).

jmethod('JcFileListFetcher', i, jm_getFiles__1, [l_path, l_includeExtensions],
    [nop,
        try([
            local(l_includeExtensionBasicArrayList, new('JcBasicArrayListD', [])),
            local(l_size, alen(l_includeExtensions)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_includeExtensionBasicArrayList, jm_add, [idx(l_includeExtensions, l_index)]))]),
            local(l_visitorFileFilter, new('JcVisitorFileFilter', [new('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', [l_includeExtensionBasicArrayList])])),
            local(l_files, send(fld(this, f_subDirectory), jm_search, [l_visitorFileFilter, scall('JcAbFile', jm_createAbFile, [l_path])])),
            ret(l_files)], [c(['JcException'], l_e, [
            do(send(l_e, jm_printStackTrace, [])),
            do(rt(println, [str(cat(str(cat(str(cat(str("Error: "), str(l_e))), str(jesc("\\nMsg: ")))), str(send(l_e, jm_getMessage, []))))]))])], none),
        ret(null)]).

    
jmethod('JcFileListFetcher', i, jm_getFiles__2, [l_path, l_includeExtension],
    [nop,
        try([
            local(l_includeExtensionBasicArrayList, new('JcBasicArrayListD', [])),
            do(send(l_includeExtensionBasicArrayList, jm_add, [l_includeExtension])),
            local(l_visitorFileFilter, new('JcVisitorFileFilter', [new('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', [l_includeExtensionBasicArrayList])])),
            local(l_files, send(fld(this, f_subDirectory), jm_search, [l_visitorFileFilter, scall('JcAbFile', jm_createAbFile, [l_path])])),
            ret(l_files)], [c(['JcException'], l_e, [
            do(send(l_e, jm_printStackTrace, [])),
            do(rt(println, [str(cat(str(cat(str(cat(str("Error: "), str(l_e))), str(jesc("\\nMsg: ")))), str(send(l_e, jm_getMessage, []))))]))])], none),
        ret(null)]).

    
jmethod('JcFileListFetcher', i, jm_getFiles, [l_path, l_pathIncludes, l_includeExtension],
    [nop,
        try([
            local(l_includeExtensionBasicArrayList, new('JcBasicArrayListD', [])),
            do(send(l_includeExtensionBasicArrayList, jm_add, [l_includeExtension])),
            local(l_visitorFileFilter, new('JcVisitorFileFilter', [new('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', [l_includeExtensionBasicArrayList, l_pathIncludes])])),
            local(l_files, send(fld(this, f_subDirectory), jm_search, [l_visitorFileFilter, scall('JcAbFile', jm_createAbFile, [l_path])])),
            ret(l_files)], [c(['JcException'], l_e, [
            do(send(l_e, jm_printStackTrace, [])),
            do(rt(println, [str(cat(str(cat(str(cat(str("Error: "), str(l_e))), str(jesc("\\nMsg: ")))), str(send(l_e, jm_getMessage, []))))]))])], none),
        ret(null)]).

    
jmethod('JcFileListFetcher', i, jm_getTrackedFiles, [l_path, l_includeExtensions],
    [ret(overload(this, [jm_getTrackedFiles__1, jm_getTrackedFiles__2], [['T', '['], ['T', 'T']], [l_path, l_includeExtensions]))]).

jmethod('JcFileListFetcher', i, jm_getTrackedFiles__1, [l_path, l_includeExtensions],
    [nop,
        try([
            local(l_includeExtensionBasicArrayList, new('JcBasicArrayListD', [])),
            local(l_size, alen(l_includeExtensions)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_includeExtensionBasicArrayList, jm_add, [idx(l_includeExtensions, l_index)]))]),
            local(l_visitorFileFilter, new('JcVisitorFileFilter', [new('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', [l_includeExtensionBasicArrayList])])),
            local(l_files, send(fld(this, f_subDirectory), jm_search, [l_visitorFileFilter, scall('JcAbFile', jm_createAbFile, [l_path])])),
            ret(l_files)], [c(['JcException'], l_e, [
            do(send(l_e, jm_printStackTrace, [])),
            do(rt(println, [str(cat(str(cat(str(cat(str("Error: "), str(l_e))), str(jesc("\\nMsg: ")))), str(send(l_e, jm_getMessage, []))))]))])], none),
        ret(null)]).

    
jmethod('JcFileListFetcher', i, jm_getTrackedFiles__2, [l_path, l_includeExtension],
    [nop,
        try([
            local(l_includeExtensionBasicArrayList, new('JcBasicArrayListD', [])),
            do(send(l_includeExtensionBasicArrayList, jm_add, [l_includeExtension])),
            local(l_visitorFileFilter, new('JcVisitorFileFilter', [new('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', [l_includeExtensionBasicArrayList])])),
            local(l_files, send(fld(this, f_subDirectory), jm_search, [l_visitorFileFilter, scall('JcAbFile', jm_createAbFile, [l_path])])),
            ret(l_files)], [c(['JcException'], l_e, [
            do(send(l_e, jm_printStackTrace, [])),
            do(rt(println, [str(cat(str(cat(str(cat(str("Error: "), str(l_e))), str(jesc("\\nMsg: ")))), str(send(l_e, jm_getMessage, []))))]))])], none),
        ret(null)]).

    
jmethod('JcFileListFetcher', i, jm_getDirectories, [l_path],
    [nop,
        try([
            local(l_visitorFileFilter, new('JcVisitorFileFilter', [new('JcDirectoryBooleanFileVisitor', [])])),
            local(l_files, send(fld(this, f_subDirectory), jm_search, [l_visitorFileFilter, scall('JcAbFile', jm_createAbFile, [l_path])])),
            ret(l_files)], [c(['JcException'], l_e, [
            do(send(l_e, jm_printStackTrace, [])),
            do(rt(println, [str(cat(str(cat(str(cat(str("Error: "), str(l_e))), str(jesc("\\nMsg: ")))), str(send(l_e, jm_getMessage, []))))]))])], none),
        ret(null)]).

