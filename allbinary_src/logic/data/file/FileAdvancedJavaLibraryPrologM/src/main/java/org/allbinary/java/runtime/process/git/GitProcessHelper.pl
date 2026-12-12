% Generated Code Do Not Modify

jclass('JcGitProcessHelper', 'JObject', [], [f_trackedStrings = null], ['instance' = null], 'org.allbinary.java.runtime.process.git', class).

jmethod('JcGitProcessHelper', s, jclinit, [],
    [nop,
        set(sf('JcGitProcessHelper', 'instance'), new('JcGitProcessHelper', []))]).

    
jmethod('JcGitProcessHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGitProcessHelper', 'instance'))]).

    
jmethod('JcGitProcessHelper', s, jnew, [],
    [ret(alloc('JcGitProcessHelper', jinit_JcGitProcessHelper, [], false))]).

jmethod('JcGitProcessHelper', i, jinit_JcGitProcessHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_trackedStrings), scall('JcTrackedStrings', jm_getInstance, [])),
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_THIS_IS_SLOW, "This is slow consider path exclusion instead"),
        do(send(l_logUtil, jm_putF, [l_THIS_IS_SLOW, this, fld(l_commonStrings, f_CONSTRUCTOR)]))]).

    
jmethod('JcGitProcessHelper', i, jm_trackedFiles, [l_rootAsString, l_pathspec],
    [nop,
        ret(send(this, jm_trackedFiles, [l_rootAsString, l_pathspec, ".java"]))]).

    
jmethod('JcGitProcessHelper', i, jm_trackedFiles, [l_rootAsString, l_pathspec, l_suffix],
    [nop,
        local(l_process, send(send(new('JcProcessBuilder', [fld(fld(this, f_trackedStrings), f_GIT_COMMAND), fld(fld(this, f_trackedStrings), f_CHANGE_DIRECTORY_OPTION), l_rootAsString, fld(fld(this, f_trackedStrings), f_LIST_FILES_COMMAND), fld(fld(this, f_trackedStrings), f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE), fld(fld(this, f_trackedStrings), f_PATHSPEC_SEPARATOR), l_pathspec]), jm_redirectError, [fld(sf('JcProcessBuilder', 'Redirect'), f_INHERIT)]), jm_start, [])),
        local(l_output, send(send(l_process, jm_getInputStream, []), jm_readAllBytes, [])),
        local(l_exitCode, send(l_process, jm_waitFor, [])),
        if(ne(l_exitCode, 0), [
            throw(new('JcIllegalStateException', [send(send(send(send(send(new('JcStringMaker', []), jm_append, ["git ls-files failed for "]), jm_append, [l_rootAsString]), jm_append, [" with exit code "]), jm_appendint, [l_exitCode]), jm_toString, [])]))], []),
        local(l_files, new('JcArrayList', [])),
        local(l_start, 0),
        local(l_relativePath, null),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_output)), [do(pre(l_index, i, 1))], [
            if(eq(conv(i, idx(l_output, l_index)), 0), [
                set(l_relativePath, rt(newString, [l_output, l_start, bin(i, sub, l_index, l_start), sf('JcStandardCharsets', 'UTF_8')])),
                if(send(l_relativePath, jm_endsWith, [l_suffix]), [
                    do(send(l_files, jm_add, [l_relativePath]))], []),
                set(l_start, bin(i, add, l_index, 1))], [])]),
        ret(l_files)]).

    
jmethod('JcGitProcessHelper', i, jm_isTracked, [l_file],
    [nop,
        try([
            local(l_nativeFile, scall('JcAbFileNativeUtil', jm_get, [l_file])),
            local(l_parentFile, send(l_nativeFile, jm_getParentFile, [])),
            local(l_process, send(send(new('JcProcessBuilder', [fld(fld(this, f_trackedStrings), f_GIT_COMMAND), fld(fld(this, f_trackedStrings), f_CHANGE_DIRECTORY_OPTION), send(l_parentFile, jm_getPath, []), fld(fld(this, f_trackedStrings), f_LIST_FILES_COMMAND), fld(fld(this, f_trackedStrings), f_ERROR_UNMATCH_OPTION), fld(fld(this, f_trackedStrings), f_PATHSPEC_SEPARATOR), send(l_nativeFile, jm_getName, [])]), jm_redirectErrorStream, [true]), jm_start, [])),
            do(send(send(l_process, jm_getInputStream, []), jm_readAllBytes, [])),
            ret(eq(send(l_process, jm_waitFor, []), 0))], [c(['JcException'], l_e, [
            ret(false)])], none)]).

