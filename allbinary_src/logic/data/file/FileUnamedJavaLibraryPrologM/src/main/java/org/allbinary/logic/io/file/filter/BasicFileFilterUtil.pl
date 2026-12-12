% Generated Code Do Not Modify

jclass('JcBasicFileFilterUtil', 'JObject', [], [], [], 'org.allbinary.logic.io.file.filter', class).

jmethod('JcBasicFileFilterUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicFileFilterUtil', s, jnew, [],
    [ret(alloc('JcBasicFileFilterUtil', jinit_JcBasicFileFilterUtil, [], false))]).

jmethod('JcBasicFileFilterUtil', i, jinit_JcBasicFileFilterUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicFileFilterUtil', s, jm_getInstance, [l_extension],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [l_extension])),
        local(l_includeFileExtensionsBooleanFileVisitor, new('JcIncludeFileExtensionsBooleanFileVisitor', [l_vector])),
        ret(new('JcVisitorFileFilter', [l_includeFileExtensionsBooleanFileVisitor]))]).

