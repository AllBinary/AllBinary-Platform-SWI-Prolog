% Generated Code Do Not Modify

jclass('JcTimeLastModified', 'JcTime', [], [], [], 'org.allbinary.business.time.modified', class).

jmethod('JcTimeLastModified', s, jclinit, [],
    [nop,
        do(scall('JcTime', jclinit, []))]).

    
jmethod('JcTimeLastModified', s, jnew, [l_time],
    [ret(alloc('JcTimeLastModified', jinit_JcTimeLastModified, [l_time], false))]).

jmethod('JcTimeLastModified', i, jinit_JcTimeLastModified, [l_time],
    [ret(overload(this, [jinit_JcTimeLastModified__1, jinit_JcTimeLastModified__2], [['T'], ['J']], [l_time]))]).

jmethod('JcTimeLastModified', i, jinit_JcTimeLastModified__1, [l_time],
    [nop,
        do(nv(this, 'JcTime', jinit_JcTime, [scall('JcLong', jm_parseLong, [l_time])]))]).

    
jmethod('JcTimeLastModified', i, jinit_JcTimeLastModified__2, [l_time],
    [nop,
        do(nv(this, 'JcTime', jinit_JcTime, [l_time]))]).

