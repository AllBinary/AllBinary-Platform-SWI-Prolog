% Generated Code Do Not Modify

jclass('JcFileLockUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcFileLockUtil', s, jclinit, [],
    [nop,
        set(sf('JcFileLockUtil', 'instance'), new('JcFileLockUtil', []))]).

    
jmethod('JcFileLockUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileLockUtil', 'instance'))]).

    
jmethod('JcFileLockUtil', s, jnew, [],
    [ret(alloc('JcFileLockUtil', jinit_JcFileLockUtil, [], false))]).

jmethod('JcFileLockUtil', i, jinit_JcFileLockUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcFileLockUtil', i, jm_getAll, [l_vector, l_isReturnOnFailure],
    [nop,
        local(l_fileLockVector, new('JcBasicArrayListD', [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_file, send(l_vector, jm_get, [l_index])),
            local(l_fileLock, send(this, jm_getLock, [l_file])),
            if(ne(l_fileLock, null), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("File Lock Obtained: "), str(send(l_file, jm_getAbsolutePath, []))), this, "getAll"])),
                do(send(l_fileLockVector, jm_add, [l_fileLock]))], [
                if(l_isReturnOnFailure, [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Total Locks Obtained: "), str(send(l_fileLockVector, jm_size, []))), this, "getAll"])),
                ret(l_fileLockVector)], [])])]),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Total Locks Obtained: "), str(send(l_fileLockVector, jm_size, []))), this, "getAll"])),
        ret(l_fileLockVector)]).

    
jmethod('JcFileLockUtil', i, jm_getAllPossible, [l_vector],
    [nop,
        ret(send(this, jm_getAll, [l_vector, false]))]).

    
jmethod('JcFileLockUtil', i, jm_getAllOrNone, [l_vector],
    [nop,
        local(l_fileLockVector, send(this, jm_getAll, [l_vector, true])),
        if(ne(send(l_vector, jm_size, []), send(l_fileLockVector, jm_size, [])), [
            ret(new('JcBasicArrayListD', []))], [
            ret(l_fileLockVector)])]).

    
jmethod('JcFileLockUtil', i, jm_getLock, [l_file],
    [ret(overload(this, [jm_getLock__1, jm_getLock__2, jm_getLock__3], [['L:JcAbFile'], ['L:JcAbFileOutputStream'], ['L:JcFileChannel']], [l_file]))]).

jmethod('JcFileLockUtil', i, jm_getLock__1, [l_file],
    [nop,
        try([
            ret(send(this, jm_getLock, [scall('JcAbFileOutputStream', jm_createFromAbFileAppend, [l_file, true])]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Exception returns null", this, "getLock", l_e])),
            ret(null)])], [])]).

    
jmethod('JcFileLockUtil', i, jm_getLock__2, [l_fileOutputStream],
    [nop,
        try([
            local(l_fileLock, send(this, jm_getLock, [send(l_fileOutputStream, jm_getChannel, [])])),
            ret(l_fileLock)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Exception returns null", this, "getLock", l_e])),
            ret(null)])], [
            do(send(fld(this, f_logUtil), jm_putF, ["Finally - Closing FileOutputStream", this, "getLock"])),
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_fileOutputStream]))])]).

    
jmethod('JcFileLockUtil', i, jm_getLock__3, [l_fileChannel],
    [nop,
        try([
            local(l_fileLock, send(l_fileChannel, jm_tryLock, [])),
            ret(l_fileLock)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Exception returns null", this, "getLock", l_e])),
            ret(null)])], [
            do(send(fld(this, f_logUtil), jm_putF, ["Finally - Closing FileChannel", this, "getLock"])),
            do(send(l_fileChannel, jm_close, []))])]).

