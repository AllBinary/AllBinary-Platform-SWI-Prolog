% Generated Code Do Not Modify

jclass('JcCpuInfo', 'JObject', [], [f_name = null], ['PROCESSOR' = null, 'VENDORID' = null, 'CPUFAMILY' = null, 'MODEL' = null, 'MODELNAME' = null, 'STEPPING' = null, 'CPUMHZ' = null, 'CACHESIZE' = null, 'FDIVBUG' = null, 'HLTBUG' = null, 'F00FBUG' = null, 'COMABUG' = null, 'FPU' = null, 'FPUEXCEPTION' = null, 'CPUIDLEVEL' = null, 'WP' = null, 'FLAGS' = null, 'BOGOMIPS' = null], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcCpuInfo', s, jclinit, [],
    [nop,
        set(sf('JcCpuInfo', 'PROCESSOR'), new('JcCpuInfo', ["processor"])),
        set(sf('JcCpuInfo', 'VENDORID'), new('JcCpuInfo', ["vendor_id"])),
        set(sf('JcCpuInfo', 'CPUFAMILY'), new('JcCpuInfo', ["cpu family"])),
        set(sf('JcCpuInfo', 'MODEL'), new('JcCpuInfo', ["model"])),
        set(sf('JcCpuInfo', 'MODELNAME'), new('JcCpuInfo', ["model name"])),
        set(sf('JcCpuInfo', 'STEPPING'), new('JcCpuInfo', ["stepping"])),
        set(sf('JcCpuInfo', 'CPUMHZ'), new('JcCpuInfo', ["cpu MHz"])),
        set(sf('JcCpuInfo', 'CACHESIZE'), new('JcCpuInfo', ["cache size"])),
        set(sf('JcCpuInfo', 'FDIVBUG'), new('JcCpuInfo', ["fdiv_bug"])),
        set(sf('JcCpuInfo', 'HLTBUG'), new('JcCpuInfo', ["hlt_bug"])),
        set(sf('JcCpuInfo', 'F00FBUG'), new('JcCpuInfo', ["f00f_bug"])),
        set(sf('JcCpuInfo', 'COMABUG'), new('JcCpuInfo', ["coma_bug"])),
        set(sf('JcCpuInfo', 'FPU'), new('JcCpuInfo', ["fpu"])),
        set(sf('JcCpuInfo', 'FPUEXCEPTION'), new('JcCpuInfo', ["fpu_exception"])),
        set(sf('JcCpuInfo', 'CPUIDLEVEL'), new('JcCpuInfo', ["cache size"])),
        set(sf('JcCpuInfo', 'WP'), new('JcCpuInfo', ["yes"])),
        set(sf('JcCpuInfo', 'FLAGS'), new('JcCpuInfo', ["flags"])),
        set(sf('JcCpuInfo', 'BOGOMIPS'), new('JcCpuInfo', ["bogomips"]))]).

    
jmethod('JcCpuInfo', s, jnew, [l_name],
    [ret(alloc('JcCpuInfo', jinit_JcCpuInfo, [l_name], false))]).

jmethod('JcCpuInfo', i, jinit_JcCpuInfo, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcCpuInfo', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

