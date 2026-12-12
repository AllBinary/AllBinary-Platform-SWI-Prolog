% Generated Code Do Not Modify

jclass('JcSolarisOS', 'JcGenericOperatingSystem', [], [], [], 'org.allbinary.logic.system.os.solaris', class).

jmethod('JcSolarisOS', s, jclinit, [],
    [nop,
        do(scall('JcGenericOperatingSystem', jclinit, []))]).

    
jmethod('JcSolarisOS', s, jnew, [],
    [ret(alloc('JcSolarisOS', jinit_JcSolarisOS, [], false))]).

jmethod('JcSolarisOS', i, jinit_JcSolarisOS, [],
    [nop,
        do(nv(this, 'JcGenericOperatingSystem', jinit_JcGenericOperatingSystem, [])),
        set(fld(this, f_scalable), true)]).

    
jmethod('JcSolarisOS', i, jm_isAutoHide, [],
    [nop,
        ret(true)]).

