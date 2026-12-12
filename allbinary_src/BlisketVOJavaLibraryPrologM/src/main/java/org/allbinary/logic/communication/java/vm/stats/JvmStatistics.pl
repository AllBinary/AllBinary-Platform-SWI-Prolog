% Generated Code Do Not Modify

jclass('JcJvmStatistics', 'JObject', [], [f_runtime = null], [], 'org.allbinary.logic.communication.java.vm.stats', class).

jmethod('JcJvmStatistics', s, jclinit, [],
    [nop]).

    
jmethod('JcJvmStatistics', s, jnew, [],
    [ret(alloc('JcJvmStatistics', jinit_JcJvmStatistics, [], false))]).

jmethod('JcJvmStatistics', i, jinit_JcJvmStatistics, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_runtime), scall('JcRuntime', jm_getRuntime, []))]).

    
jmethod('JcJvmStatistics', i, jm_getFreeMemoryBytes, [],
    [nop,
        ret(send(fld(this, f_runtime), jm_freeMemory, []))]).

    
jmethod('JcJvmStatistics', i, jm_getFreeMemoryKilobytes, [],
    [nop,
        ret(bin(l, div, send(this, jm_getFreeMemoryBytes, []), 1024))]).

    
jmethod('JcJvmStatistics', i, jm_getFreeMemoryMegabytes, [],
    [nop,
        ret(bin(l, div, send(this, jm_getFreeMemoryKilobytes, []), 1024))]).

    
jmethod('JcJvmStatistics', i, jm_getMaxMemoryBytes, [],
    [nop,
        ret(send(fld(this, f_runtime), jm_maxMemory, []))]).

    
jmethod('JcJvmStatistics', i, jm_getMaxMemoryKilobytes, [],
    [nop,
        ret(bin(l, div, send(this, jm_getMaxMemoryBytes, []), 1024))]).

    
jmethod('JcJvmStatistics', i, jm_getMaxMemoryMegabytes, [],
    [nop,
        ret(bin(l, div, send(this, jm_getMaxMemoryKilobytes, []), 1024))]).

    
jmethod('JcJvmStatistics', i, jm_getTotalMemoryBytes, [],
    [nop,
        ret(send(fld(this, f_runtime), jm_totalMemory, []))]).

    
jmethod('JcJvmStatistics', i, jm_getTotalMemoryKilobytes, [],
    [nop,
        ret(bin(l, div, send(this, jm_getTotalMemoryBytes, []), 1024))]).

    
jmethod('JcJvmStatistics', i, jm_getTotalMemoryMegabytes, [],
    [nop,
        ret(bin(l, div, send(this, jm_getTotalMemoryKilobytes, []), 1024))]).

    
jmethod('JcJvmStatistics', i, jm_getFreeMemoryBytesLong, [],
    [nop,
        ret(send(this, jm_getFreeMemoryBytes, []))]).

    
jmethod('JcJvmStatistics', i, jm_getFreeMemoryKilobytesLong, [],
    [nop,
        ret(send(this, jm_getFreeMemoryKilobytes, []))]).

    
jmethod('JcJvmStatistics', i, jm_getFreeMemoryMegabytesLong, [],
    [nop,
        ret(send(this, jm_getFreeMemoryMegabytes, []))]).

    
jmethod('JcJvmStatistics', i, jm_getMaxMemoryBytesLong, [],
    [nop,
        ret(send(this, jm_getMaxMemoryBytes, []))]).

    
jmethod('JcJvmStatistics', i, jm_getMaxMemoryKilobytesLong, [],
    [nop,
        ret(send(this, jm_getMaxMemoryKilobytes, []))]).

    
jmethod('JcJvmStatistics', i, jm_getMaxMemoryMegabytesLong, [],
    [nop,
        ret(send(this, jm_getMaxMemoryMegabytes, []))]).

    
jmethod('JcJvmStatistics', i, jm_getTotalMemoryBytesLong, [],
    [nop,
        ret(send(this, jm_getTotalMemoryBytes, []))]).

    
jmethod('JcJvmStatistics', i, jm_getTotalMemoryKilobytesLong, [],
    [nop,
        ret(send(this, jm_getTotalMemoryKilobytes, []))]).

    
jmethod('JcJvmStatistics', i, jm_getTotalMemoryMegabytesLong, [],
    [nop,
        ret(send(this, jm_getTotalMemoryMegabytes, []))]).

    
jmethod('JcJvmStatistics', i, jm_getFreeMemoryBytesString, [],
    [nop,
        ret(send(send(this, jm_getFreeMemoryBytesLong, []), jm_toString, []))]).

    
jmethod('JcJvmStatistics', i, jm_getFreeMemoryKilobytesString, [],
    [nop,
        ret(send(send(this, jm_getFreeMemoryKilobytesLong, []), jm_toString, []))]).

    
jmethod('JcJvmStatistics', i, jm_getFreeMemoryMegabytesString, [],
    [nop,
        ret(send(send(this, jm_getFreeMemoryMegabytesLong, []), jm_toString, []))]).

    
jmethod('JcJvmStatistics', i, jm_getMaxMemoryBytesString, [],
    [nop,
        ret(send(send(this, jm_getMaxMemoryBytesLong, []), jm_toString, []))]).

    
jmethod('JcJvmStatistics', i, jm_getMaxMemoryKilobytesString, [],
    [nop,
        ret(send(send(this, jm_getMaxMemoryKilobytesLong, []), jm_toString, []))]).

    
jmethod('JcJvmStatistics', i, jm_getMaxMemoryMegabytesString, [],
    [nop,
        ret(send(send(this, jm_getMaxMemoryMegabytesLong, []), jm_toString, []))]).

    
jmethod('JcJvmStatistics', i, jm_getTotalMemoryBytesString, [],
    [nop,
        ret(send(send(this, jm_getTotalMemoryBytesLong, []), jm_toString, []))]).

    
jmethod('JcJvmStatistics', i, jm_getTotalMemoryKilobytesString, [],
    [nop,
        ret(send(send(this, jm_getTotalMemoryKilobytesLong, []), jm_toString, []))]).

    
jmethod('JcJvmStatistics', i, jm_getTotalMemoryMegabytesString, [],
    [nop,
        ret(send(send(this, jm_getTotalMemoryMegabytesLong, []), jm_toString, []))]).

    
jmethod('JcJvmStatistics', i, jm_getNumberOfThreads, [],
    [nop,
        ret(conv(l, scall('JcThread', jm_activeCount, [])))]).

    
jmethod('JcJvmStatistics', i, jm_getNumberOfThreadsLong, [],
    [nop,
        ret(send(this, jm_getNumberOfThreads, []))]).

    
jmethod('JcJvmStatistics', i, jm_getNumberOfThreadsString, [],
    [nop,
        ret(send(send(this, jm_getNumberOfThreadsLong, []), jm_toString, []))]).

    
jmethod('JcJvmStatistics', i, jm_collectGarbage, [],
    [nop,
        do(send(fld(this, f_runtime), jm_gc, []))]).

