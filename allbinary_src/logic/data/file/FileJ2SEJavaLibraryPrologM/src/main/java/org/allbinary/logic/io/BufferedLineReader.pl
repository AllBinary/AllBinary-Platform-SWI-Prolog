% Generated Code Do Not Modify

jclass('JcBufferedLineReader', 'JObject', [], [f_tmpIn = null], [], 'org.allbinary.logic.io', class).

jmethod('JcBufferedLineReader', s, jclinit, [],
    [nop]).

    
jmethod('JcBufferedLineReader', s, jnew, [l_file],
    [ret(alloc('JcBufferedLineReader', jinit_JcBufferedLineReader, [l_file], false))]).

jmethod('JcBufferedLineReader', i, jinit_JcBufferedLineReader, [l_file],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_tmpIn), new('JcBufferedReader', [new('JcFileReader', [scall('JcAbFileNativeUtil', jm_get, [l_file])])]))]).

    
jmethod('JcBufferedLineReader', i, jm_readUpToLines, [l_readAheadIndex],
    [nop]).

    
jmethod('JcBufferedLineReader', i, jm_readLine, [],
    [nop,
        ret(send(fld(this, f_tmpIn), jm_readLine, []))]).

    
jmethod('JcBufferedLineReader', i, jm_ready, [],
    [nop,
        ret(send(fld(this, f_tmpIn), jm_ready, []))]).

    
jmethod('JcBufferedLineReader', i, jm_getSize, [],
    [nop,
        ret(0)]).

    
jmethod('JcBufferedLineReader', i, jm_getCurrent, [],
    [nop,
        ret(0)]).

