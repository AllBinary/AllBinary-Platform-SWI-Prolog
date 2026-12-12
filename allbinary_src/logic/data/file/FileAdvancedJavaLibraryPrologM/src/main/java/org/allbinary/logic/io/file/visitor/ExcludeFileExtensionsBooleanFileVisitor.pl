% Generated Code Do Not Modify

jclass('JcExcludeFileExtensionsBooleanFileVisitor', 'JcBooleanFileVisitor', [], [], [], 'org.allbinary.logic.io.file.visitor', class).

jmethod('JcExcludeFileExtensionsBooleanFileVisitor', s, jclinit, [],
    [nop,
        do(scall('JcBooleanFileVisitor', jclinit, []))]).

    
jmethod('JcExcludeFileExtensionsBooleanFileVisitor', s, jnew, [l_filterStringBasicArrayList],
    [ret(alloc('JcExcludeFileExtensionsBooleanFileVisitor', jinit_JcExcludeFileExtensionsBooleanFileVisitor, [l_filterStringBasicArrayList], false))]).

jmethod('JcExcludeFileExtensionsBooleanFileVisitor', i, jinit_JcExcludeFileExtensionsBooleanFileVisitor, [l_filterStringBasicArrayList],
    [nop,
        do(nv(this, 'JcBooleanFileVisitor', jinit_JcBooleanFileVisitor, [l_filterStringBasicArrayList]))]).

    
jmethod('JcExcludeFileExtensionsBooleanFileVisitor', i, jm_visit, [l_file],
    [nop,
        if(any([and(ne(l_file, null), not(inst(l_file, 'JcAbFile')))]), [ret(sup(this, 'JcBooleanFileVisitor', jm_visit, [l_file]))], []),
        if(eq(send(send(this, jm_getFilterStringBasicArrayList, []), jm_size, []), 0), [
            ret(true)], []),
        ret(sup(this, 'JcBooleanFileVisitor', jm_visit, [l_file]))]).

    
jmethod('JcExcludeFileExtensionsBooleanFileVisitor', i, jm_visit, [l_file, l_fileNameString],
    [nop,
        if(any([and(ne(l_file, null), not(inst(l_file, 'JcAbFile')))]), [ret(sup(this, 'JcBooleanFileVisitor', jm_visit, [l_file, l_fileNameString]))], []),
        local(l_fileNameAndExtension, send(l_file, jm_getPath, [])),
        if(cmp(gt, send(l_fileNameAndExtension, jm_length, []), send(l_fileNameString, jm_length, [])), [
            local(l_startIndex, bin(i, sub, send(l_fileNameAndExtension, jm_length, []), send(l_fileNameString, jm_length, []))),
            local(l_fileName, send(l_fileNameAndExtension, jm_substring, [l_startIndex])),
            if(eq(send(l_fileName, jm_compareTo, [l_fileNameString]), 0), [
                ret(false)], [])], []),
        ret(true)]).

