% Generated Code Do Not Modify

jclass('JcWindowsOS', 'JcGenericOperatingSystem', [], [], [], 'org.allbinary.logic.system.os.windows', class).

jmethod('JcWindowsOS', s, jclinit, [],
    [nop,
        do(scall('JcGenericOperatingSystem', jclinit, []))]).

    
jmethod('JcWindowsOS', s, jnew, [],
    [ret(alloc('JcWindowsOS', jinit_JcWindowsOS, [], false))]).

jmethod('JcWindowsOS', i, jinit_JcWindowsOS, [],
    [nop,
        do(nv(this, 'JcGenericOperatingSystem', jinit_JcGenericOperatingSystem, [])),
        set(fld(this, f_scalable), true)]).

    
jmethod('JcWindowsOS', i, jm_isAutoHide, [],
    [nop,
        ret(true)]).

