% Generated Code Do Not Modify

jclass('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', 'JcIncludeFileExtensionsBooleanFileVisitor', [], [f_includesString = null], [], 'org.allbinary.logic.io.file.directory', class).

jmethod('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', s, jclinit, [],
    [nop,
        do(scall('JcIncludeFileExtensionsBooleanFileVisitor', jclinit, []))]).

    
jmethod('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', s, jnew, [l_filterStringBasicArrayList],
    [ret(alloc('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', jinit_JcDirectoryOrIncludeFileExtensionBooleanFileVisitor, [l_filterStringBasicArrayList], false))]).

jmethod('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', i, jinit_JcDirectoryOrIncludeFileExtensionBooleanFileVisitor, [l_filterStringBasicArrayList],
    [nop,
        do(nv(this, 'JcIncludeFileExtensionsBooleanFileVisitor', jinit_JcIncludeFileExtensionsBooleanFileVisitor, [l_filterStringBasicArrayList])),
        set(fld(this, f_includesString), null)]).

    
jmethod('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', s, jnew, [l_filterStringBasicArrayList, l_includesString],
    [ret(alloc('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', jinit_JcDirectoryOrIncludeFileExtensionBooleanFileVisitor, [l_filterStringBasicArrayList, l_includesString], false))]).

jmethod('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', i, jinit_JcDirectoryOrIncludeFileExtensionBooleanFileVisitor, [l_filterStringBasicArrayList, l_includesString],
    [nop,
        do(nv(this, 'JcIncludeFileExtensionsBooleanFileVisitor', jinit_JcIncludeFileExtensionsBooleanFileVisitor, [l_filterStringBasicArrayList])),
        set(fld(this, f_includesString), l_includesString)]).

    
jmethod('JcDirectoryOrIncludeFileExtensionBooleanFileVisitor', i, jm_visit, [l_file],
    [nop,
        if(any([and(ne(l_file, null), not(inst(l_file, 'JcAbFile')))]), [ret(sup(this, 'JcIncludeFileExtensionsBooleanFileVisitor', jm_visit, [l_file]))], []),
        if(send(l_file, jm_isDirectory, []), [
            ret(true)], []),
        if(or(eq(fld(this, f_includesString), null), cmp(ge, send(send(l_file, jm_getAbsolutePath, []), jm_indexOf, [fld(this, f_includesString)]), 0)), [
            ret(sup(this, 'JcIncludeFileExtensionsBooleanFileVisitor', jm_visit, [l_file]))], [
            ret(false)])]).

