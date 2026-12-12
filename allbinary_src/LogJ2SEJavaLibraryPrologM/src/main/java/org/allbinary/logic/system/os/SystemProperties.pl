% Generated Code Do Not Modify

jclass('JcSystemProperties', 'JObject', [], [f_OS_NAME = null, f_OS_ARCH = null, f_OS_VERSION = null, f_USER_HOME = null], ['instance' = null], 'org.allbinary.logic.system.os', class).

jmethod('JcSystemProperties', s, jclinit, [],
    [nop,
        set(sf('JcSystemProperties', 'instance'), new('JcSystemProperties', []))]).

    
jmethod('JcSystemProperties', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSystemProperties', 'instance'))]).

    
jmethod('JcSystemProperties', s, jnew, [],
    [ret(alloc('JcSystemProperties', jinit_JcSystemProperties, [], false))]).

jmethod('JcSystemProperties', i, jinit_JcSystemProperties, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_OS_NAME), "os.name"),
        set(fld(this, f_OS_ARCH), "os.arch"),
        set(fld(this, f_OS_VERSION), "os.version"),
        set(fld(this, f_USER_HOME), "user.home")]).

    
jmethod('JcSystemProperties', i, jm_getName, [],
    [nop,
        ret(scall('JcSystem', jm_getProperty, [fld(this, f_OS_NAME)]))]).

    
jmethod('JcSystemProperties', i, jm_getArch, [],
    [nop,
        ret(scall('JcSystem', jm_getProperty, [fld(this, f_OS_ARCH)]))]).

    
jmethod('JcSystemProperties', i, jm_getVersion, [],
    [nop,
        ret(scall('JcSystem', jm_getProperty, [fld(this, f_OS_VERSION)]))]).

    
jmethod('JcSystemProperties', i, jm_getUserHomePath, [],
    [nop,
        ret(scall('JcSystem', jm_getProperty, [fld(this, f_USER_HOME)]))]).

