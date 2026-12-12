% Generated Code Do Not Modify

jclass('JcDirectoryFileVisitor', 'JObject', ['JcVisitorInterface', 'JcFileFilter'], [], [], 'org.allbinary.logic.io.file.directory', class).

jmethod('JcDirectoryFileVisitor', s, jclinit, [],
    [nop]).

    
jmethod('JcDirectoryFileVisitor', s, jnew, [],
    [ret(alloc('JcDirectoryFileVisitor', jinit_JcDirectoryFileVisitor, [], false))]).

jmethod('JcDirectoryFileVisitor', i, jinit_JcDirectoryFileVisitor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDirectoryFileVisitor', i, jm_accept, [l_arg0],
    [nop,
        ret(send(send(this, jm_visit, [l_arg0]), jm_booleanValue, []))]).

    
jmethod('JcDirectoryFileVisitor', i, jm_visit, [l_anyType],
    [nop,
        local(l_file, l_anyType),
        local(l_index, 1),
        local(l_aFile, send(l_file, jm_getParentFile, [])),
        while(ne(asg(l_aFile, send(l_aFile, jm_getParentFile, [])), null), [
            do(pre(l_index, i, 1))]),
        if(and(send(l_file, jm_isDirectory, []), cmp(lt, l_index, 5)), [
            ret(true)], []),
        ret(false)]).

