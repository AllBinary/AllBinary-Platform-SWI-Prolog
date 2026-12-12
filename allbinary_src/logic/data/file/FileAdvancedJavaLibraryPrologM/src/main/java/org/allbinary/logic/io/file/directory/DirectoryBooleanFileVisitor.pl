% Generated Code Do Not Modify

jclass('JcDirectoryBooleanFileVisitor', 'JObject', ['JcVisitorInterface'], [], [], 'org.allbinary.logic.io.file.directory', class).

jmethod('JcDirectoryBooleanFileVisitor', s, jclinit, [],
    [nop]).

    
jmethod('JcDirectoryBooleanFileVisitor', s, jnew, [],
    [ret(alloc('JcDirectoryBooleanFileVisitor', jinit_JcDirectoryBooleanFileVisitor, [], false))]).

jmethod('JcDirectoryBooleanFileVisitor', i, jinit_JcDirectoryBooleanFileVisitor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDirectoryBooleanFileVisitor', i, jm_visit, [l_anyType],
    [ret(overload(this, [jm_visit__1, jm_visit__2], [['?'], ['L:JcAbFile']], [l_anyType]))]).

jmethod('JcDirectoryBooleanFileVisitor', i, jm_visit__1, [l_anyType],
    [nop,
        ret(send(this, jm_visit, [l_anyType]))]).

    
jmethod('JcDirectoryBooleanFileVisitor', i, jm_visit__2, [l_file],
    [nop,
        if(send(l_file, jm_isDirectory, []), [
            ret(true)], []),
        ret(false)]).

