% Generated Code Do Not Modify

jclass('JcAbFileInputStream', 'JcInputStream', [], [f_fileInputStream = null], [], 'org.allbinary.logic.io', class).

jmethod('JcAbFileInputStream', s, jclinit, [],
    [nop,
        do(scall('JcInputStream', jclinit, []))]).

    
jmethod('JcAbFileInputStream', s, jnew, [l_fileInputStream],
    [ret(alloc('JcAbFileInputStream', jinit_JcAbFileInputStream, [l_fileInputStream], false))]).

jmethod('JcAbFileInputStream', i, jinit_JcAbFileInputStream, [l_fileInputStream],
    [nop,
        do(nv(this, 'JcInputStream', jinit_JcInputStream, [])),
        set(fld(this, f_fileInputStream), l_fileInputStream)]).

    
jmethod('JcAbFileInputStream', i, jm_mark, [l_readlimit],
    [nop,
        do(send(fld(this, f_fileInputStream), jm_mark, [l_readlimit]))]).

    
jmethod('JcAbFileInputStream', i, jm_markSupported, [],
    [nop,
        ret(send(fld(this, f_fileInputStream), jm_markSupported, []))]).

    
jmethod('JcAbFileInputStream', i, jm_reset, [],
    [nop,
        do(send(fld(this, f_fileInputStream), jm_reset, []))]).

    
jmethod('JcAbFileInputStream', i, jm_available, [],
    [nop,
        ret(send(fld(this, f_fileInputStream), jm_available, []))]).

    
jmethod('JcAbFileInputStream', i, jm_close, [],
    [nop,
        do(send(fld(this, f_fileInputStream), jm_close, []))]).

    
jmethod('JcAbFileInputStream', i, jm_getChannel, [],
    [nop,
        ret(send(fld(this, f_fileInputStream), jm_getChannel, []))]).

    
jmethod('JcAbFileInputStream', i, jm_read, [],
    [nop,
        ret(send(fld(this, f_fileInputStream), jm_read, []))]).

    
jmethod('JcAbFileInputStream', i, jm_read, [l_b],
    [nop,
        ret(send(fld(this, f_fileInputStream), jm_read, [l_b]))]).

    
jmethod('JcAbFileInputStream', i, jm_read, [l_buffer, l_offset, l_count],
    [nop,
        ret(send(fld(this, f_fileInputStream), jm_read, [l_buffer, l_offset, l_count]))]).

    
jmethod('JcAbFileInputStream', i, jm_skip, [l_n],
    [nop,
        ret(send(fld(this, f_fileInputStream), jm_skip, [l_n]))]).

