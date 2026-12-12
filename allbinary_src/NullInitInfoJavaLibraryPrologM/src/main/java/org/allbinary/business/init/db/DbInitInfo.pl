% Generated Code Do Not Modify

jclass('JcDbInitInfo', 'JcDbConnectionInfo', [], [], [], 'org.allbinary.business.init.db', class).

jmethod('JcDbInitInfo', s, jclinit, [],
    [nop,
        do(scall('JcDbConnectionInfo', jclinit, []))]).

    
jmethod('JcDbInitInfo', s, jnew, [l_initFileName, l_read],
    [ret(alloc('JcDbInitInfo', jinit_JcDbInitInfo, [l_initFileName, l_read], false))]).

jmethod('JcDbInitInfo', i, jinit_JcDbInitInfo, [l_initFileName, l_read],
    [nop,
        do(nv(this, 'JcDbConnectionInfo', jinit_JcDbConnectionInfo, []))]).

    
jmethod('JcDbInitInfo', i, jm_getUrl, [],
    [nop,
        local(l_url, sup(this, 'JcDbConnectionInfo', jm_getUrl, [])),
        do(scall('JcPreLogUtil', jm_put, [cat(str("Url: "), str(l_url)), this, "getUrl"])),
        ret(l_url)]).

    
jmethod('JcDbInitInfo', i, jm_write, [],
    [nop]).

    
jmethod('JcDbInitInfo', i, jm_load, [],
    [nop]).

    
jmethod('JcDbInitInfo', i, jm_setHasRead, [l_value],
    [nop]).

