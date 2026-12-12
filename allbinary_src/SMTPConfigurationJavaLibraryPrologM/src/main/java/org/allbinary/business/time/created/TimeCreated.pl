% Generated Code Do Not Modify

jclass('JcTimeCreated', 'JcTime', [], [], [], 'org.allbinary.business.time.created', class).

jmethod('JcTimeCreated', s, jclinit, [],
    [nop,
        do(scall('JcTime', jclinit, []))]).

    
jmethod('JcTimeCreated', s, jnew, [l_time],
    [ret(alloc('JcTimeCreated', jinit_JcTimeCreated, [l_time], false))]).

jmethod('JcTimeCreated', i, jinit_JcTimeCreated, [l_time],
    [ret(overload(this, [jinit_JcTimeCreated__1, jinit_JcTimeCreated__2], [['T'], ['J']], [l_time]))]).

jmethod('JcTimeCreated', i, jinit_JcTimeCreated__1, [l_time],
    [nop,
        do(nv(this, 'JcTime', jinit_JcTime, [scall('JcLong', jm_parseLong, [l_time])]))]).

    
jmethod('JcTimeCreated', i, jinit_JcTimeCreated__2, [l_time],
    [nop,
        do(nv(this, 'JcTime', jinit_JcTime, [l_time]))]).

