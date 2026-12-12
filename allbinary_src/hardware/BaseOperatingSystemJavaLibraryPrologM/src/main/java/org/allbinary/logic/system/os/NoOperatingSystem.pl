% Generated Code Do Not Modify

jclass('JcNoOperatingSystem', 'JcGenericOperatingSystem', [], [], ['NO_OPERATING_SYSTEM' = null], 'org.allbinary.logic.system.os', class).

jmethod('JcNoOperatingSystem', s, jclinit, [],
    [nop,
        do(scall('JcGenericOperatingSystem', jclinit, [])),
        set(sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM'), new('JcGenericOperatingSystem', []))]).

    
jmethod('JcNoOperatingSystem', s, jnew, [],
    [ret(alloc('JcNoOperatingSystem', jinit_JcNoOperatingSystem, [], false))]).

jmethod('JcNoOperatingSystem', i, jinit_JcNoOperatingSystem, [],
    [nop,
        do(nv(this, 'JcGenericOperatingSystem', jinit_JcGenericOperatingSystem, []))]).

