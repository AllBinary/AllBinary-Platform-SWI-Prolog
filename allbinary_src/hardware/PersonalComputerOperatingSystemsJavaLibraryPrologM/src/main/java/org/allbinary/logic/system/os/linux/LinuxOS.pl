% Generated Code Do Not Modify

jclass('JcLinuxOS', 'JcGenericOperatingSystem', [], [], [], 'org.allbinary.logic.system.os.linux', class).

jmethod('JcLinuxOS', s, jclinit, [],
    [nop,
        do(scall('JcGenericOperatingSystem', jclinit, []))]).

    
jmethod('JcLinuxOS', s, jnew, [],
    [ret(alloc('JcLinuxOS', jinit_JcLinuxOS, [], false))]).

jmethod('JcLinuxOS', i, jinit_JcLinuxOS, [],
    [nop,
        do(nv(this, 'JcGenericOperatingSystem', jinit_JcGenericOperatingSystem, [])),
        set(fld(this, f_scalable), true)]).

    
jmethod('JcLinuxOS', i, jm_isAutoHide, [],
    [nop,
        ret(true)]).

