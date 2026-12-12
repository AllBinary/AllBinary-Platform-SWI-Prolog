% Generated Code Do Not Modify

jclass('JcBufferedIOUtil', 'JObject', [], [], [], 'org.allbinary.logic.io', class).

jmethod('JcBufferedIOUtil', s, jclinit, [],
    [nop]).

jmethod('JcBufferedIOUtil', s, jnew, [],
    [ret(alloc('JcBufferedIOUtil', jinit_JcBufferedIOUtil, [], false))]).

jmethod('JcBufferedIOUtil', i, jinit_JcBufferedIOUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBufferedIOUtil', s, jm_copy, [l_backupFile, l_backupFileBak],
    [nop,
        local(l_line, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        local(l_tmpOut, new('JcBufferedWriter', [new('JcFileWriter', [scall('JcAbFileNativeUtil', jm_get, [l_backupFileBak])])])),
        local(l_tmpIn, new('JcBufferedReader', [new('JcFileReader', [scall('JcAbFileNativeUtil', jm_get, [l_backupFile])])])),
        while(send(l_tmpIn, jm_ready, []), [
            set(l_line, send(l_tmpIn, jm_readLine, [])),
            do(send(l_tmpOut, jm_write, [l_line, 0, send(l_line, jm_length, [])])),
            do(send(l_tmpOut, jm_newLine, []))]),
        do(send(l_tmpOut, jm_flush, []))]).

