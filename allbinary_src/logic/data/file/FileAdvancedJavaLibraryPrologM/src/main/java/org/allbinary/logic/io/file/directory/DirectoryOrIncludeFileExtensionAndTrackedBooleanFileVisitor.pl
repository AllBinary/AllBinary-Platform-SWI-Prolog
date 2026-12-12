% Generated Code Do Not Modify

jclass('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', 'JcIncludeFileExtensionsBooleanFileVisitor', [], [f_trackedStrings = null, f_gitProcessHelper = null, f_includesString = null], [], 'org.allbinary.logic.io.file.directory', class).

jmethod('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', s, jclinit, [],
    [nop,
        do(scall('JcIncludeFileExtensionsBooleanFileVisitor', jclinit, []))]).

    
jmethod('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', s, jnew, [l_filterStringBasicArrayList],
    [ret(alloc('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', jinit_JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, [l_filterStringBasicArrayList], false))]).

jmethod('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', i, jinit_JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, [l_filterStringBasicArrayList],
    [nop,
        do(nv(this, 'JcIncludeFileExtensionsBooleanFileVisitor', jinit_JcIncludeFileExtensionsBooleanFileVisitor, [l_filterStringBasicArrayList])),
        set(fld(this, f_trackedStrings), scall('JcTrackedStrings', jm_getInstance, [])),
        set(fld(this, f_gitProcessHelper), scall('JcGitProcessHelper', jm_getInstance, [])),
        set(fld(this, f_includesString), null)]).

    
jmethod('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', s, jnew, [l_filterStringBasicArrayList, l_includesString],
    [ret(alloc('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', jinit_JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, [l_filterStringBasicArrayList, l_includesString], false))]).

jmethod('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', i, jinit_JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, [l_filterStringBasicArrayList, l_includesString],
    [nop,
        do(nv(this, 'JcIncludeFileExtensionsBooleanFileVisitor', jinit_JcIncludeFileExtensionsBooleanFileVisitor, [l_filterStringBasicArrayList])),
        set(fld(this, f_trackedStrings), scall('JcTrackedStrings', jm_getInstance, [])),
        set(fld(this, f_gitProcessHelper), scall('JcGitProcessHelper', jm_getInstance, [])),
        set(fld(this, f_includesString), l_includesString)]).

    
jmethod('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', i, jm_visit, [l_file],
    [nop,
        if(any([and(ne(l_file, null), not(inst(l_file, 'JcAbFile')))]), [ret(sup(this, 'JcIncludeFileExtensionsBooleanFileVisitor', jm_visit, [l_file]))], []),
        if(send(l_file, jm_isDirectory, []), [
            ret(true)], []),
        if(or(eq(fld(this, f_includesString), null), cmp(ge, send(send(l_file, jm_getAbsolutePath, []), jm_indexOf, [fld(this, f_includesString)]), 0)), [
            ret(sup(this, 'JcIncludeFileExtensionsBooleanFileVisitor', jm_visit, [l_file]))], [
            ret(false)])]).

    
jmethod('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', i, jm_visit, [l_file, l_fileNameString],
    [nop,
        if(any([and(ne(l_file, null), not(inst(l_file, 'JcAbFile')))]), [ret(sup(this, 'JcIncludeFileExtensionsBooleanFileVisitor', jm_visit, [l_file, l_fileNameString]))], []),
        local(l_filePath, send(l_file, jm_getPath, [])),
        if(sup(this, 'JcIncludeFileExtensionsBooleanFileVisitor', jm_visit, [l_file, l_fileNameString]), [
            if(not(or(or(send(l_filePath, jm_contains, [fld(fld(this, f_trackedStrings), f_APPLICATION)]), send(l_filePath, jm_contains, [fld(fld(this, f_trackedStrings), f_APP)])), send(l_filePath, jm_contains, [fld(fld(this, f_trackedStrings), f_HTML_TEMP)]))), [
                if(not(or(send(l_filePath, jm_contains, [fld(fld(this, f_trackedStrings), f_TARGET_PATH_WINDOWS)]), send(l_filePath, jm_contains, [fld(fld(this, f_trackedStrings), f_TARGET_PATH_UNIX)]))), [
                    if(send(fld(this, f_gitProcessHelper), jm_isTracked, [l_file]), [
                        ret(true)], [])], [])], [])], []),
        ret(false)]).

    
jmethod('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', s, jm_main, [l_args],
    [nop,
        local(l_commonFileStrings, scall('JcCommonDataFileStrings', jm_getInstance, [])),
        local(l_list, new('JcBasicArrayListD', [])),
        do(send(l_list, jm_add, [fld(l_commonFileStrings, f_JAVA)])),
        local(l_filePath, jesc("G:\\\\mnt\\\\bc\\\\mydev\\\\games\\\\ZeptoRacer\\\\platform\\\\j2se\\\\ZeptoRacerStaticPathsJ2SEM\\\\target\\\\dependency\\\\org\\\\allbinary\\\\logic\\\\system\\\\security\\\\licensing\\\\ZeptoRacerPCClientInformation.java")),
        local(l_result, send(new('JcDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', [l_list]), jm_visit, [scall('JcAbFile', jm_createAbFileFromRawPath, [l_filePath])])),
        do(rt(println, [str(cat(str(cat(str(l_filePath), str(" is Tracked: "))), str(l_result)))]))]).

