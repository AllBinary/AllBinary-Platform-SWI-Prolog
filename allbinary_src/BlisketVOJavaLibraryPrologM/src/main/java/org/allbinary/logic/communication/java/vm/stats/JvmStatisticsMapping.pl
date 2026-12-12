% Generated Code Do Not Modify

jclass('JcJvmStatisticsMapping', 'JcJvmStatistics', ['JcTableMappingInterface'], [], [], 'org.allbinary.logic.communication.java.vm.stats', class).

jmethod('JcJvmStatisticsMapping', s, jclinit, [],
    [nop,
        do(scall('JcJvmStatistics', jclinit, []))]).

    
jmethod('JcJvmStatisticsMapping', s, jnew, [],
    [ret(alloc('JcJvmStatisticsMapping', jinit_JcJvmStatisticsMapping, [], false))]).

jmethod('JcJvmStatisticsMapping', i, jinit_JcJvmStatisticsMapping, [],
    [nop,
        do(nv(this, 'JcJvmStatistics', jinit_JcJvmStatistics, []))]).

    
jmethod('JcJvmStatisticsMapping', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcJvmStatisticsData', 'FREE_MEMORY_BYTES'), send(this, jm_getFreeMemoryBytesString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcJvmStatisticsData', 'FREE_MEMORY_KILOBYTES'), send(this, jm_getFreeMemoryKilobytesString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcJvmStatisticsData', 'FREE_MEMORY_MEGABYTES'), send(this, jm_getFreeMemoryMegabytesString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcJvmStatisticsData', 'MAX_MEMORY_BYTES'), send(this, jm_getMaxMemoryBytesString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcJvmStatisticsData', 'MAX_MEMORY_KILOBYTES'), send(this, jm_getMaxMemoryKilobytesString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcJvmStatisticsData', 'MAX_MEMORY_MEGABYTES'), send(this, jm_getMaxMemoryMegabytesString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcJvmStatisticsData', 'NUMBER_OF_THREADS'), send(this, jm_getNumberOfThreadsString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcJvmStatisticsData', 'TOTAL_MEMORY_BYTES'), send(this, jm_getTotalMemoryBytesString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcJvmStatisticsData', 'TOTAL_MEMORY_KILOBYTES'), send(this, jm_getTotalMemoryKilobytesString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcJvmStatisticsData', 'TOTAL_MEMORY_MEGABYTES'), send(this, jm_getTotalMemoryMegabytesString, [])])),
        ret(l_hashMap)]).

    
jmethod('JcJvmStatisticsMapping', i, jm_getKey, [],
    [nop,
        ret(sf('JcJvmStatisticsData', 'NAME'))]).

    
jmethod('JcJvmStatisticsMapping', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [send(this, jm_getFreeMemoryBytesString, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getFreeMemoryKilobytesString, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getFreeMemoryMegabytesString, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getMaxMemoryBytesString, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getMaxMemoryKilobytesString, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getMaxMemoryMegabytesString, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getNumberOfThreadsString, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getTotalMemoryBytesString, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getTotalMemoryKilobytesString, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getTotalMemoryMegabytesString, [])])),
        ret(l_vector)]).

