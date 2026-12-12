% Generated Code Do Not Modify

jclass('JcJvmStatisticsData', 'JObject', [], [], ['JVM_STATISTICS' = null, 'NAME' = null, 'TOTAL_MEMORY_BYTES' = null, 'TOTAL_MEMORY_KILOBYTES' = null, 'TOTAL_MEMORY_MEGABYTES' = null, 'FREE_MEMORY_BYTES' = null, 'FREE_MEMORY_KILOBYTES' = null, 'FREE_MEMORY_MEGABYTES' = null, 'MAX_MEMORY_BYTES' = null, 'MAX_MEMORY_KILOBYTES' = null, 'MAX_MEMORY_MEGABYTES' = null, 'NUMBER_OF_THREADS' = null], 'org.allbinary.logic.communication.java.vm.stats', class).

jmethod('JcJvmStatisticsData', s, jclinit, [],
    [nop,
        set(sf('JcJvmStatisticsData', 'JVM_STATISTICS'), "JVM_STATISTICS_"),
        set(sf('JcJvmStatisticsData', 'NAME'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("NAME"))),
        set(sf('JcJvmStatisticsData', 'TOTAL_MEMORY_BYTES'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("TOTAL_MEMORY_BYTES"))),
        set(sf('JcJvmStatisticsData', 'TOTAL_MEMORY_KILOBYTES'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("TOTAL_MEMORY_KILOBYTES"))),
        set(sf('JcJvmStatisticsData', 'TOTAL_MEMORY_MEGABYTES'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("TOTAL_MEMORY_MEGABYTES"))),
        set(sf('JcJvmStatisticsData', 'FREE_MEMORY_BYTES'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("FREE_MEMORY_BYTES"))),
        set(sf('JcJvmStatisticsData', 'FREE_MEMORY_KILOBYTES'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("FREE_MEMORY_KILOBYTES"))),
        set(sf('JcJvmStatisticsData', 'FREE_MEMORY_MEGABYTES'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("FREE_MEMORY_MEGABYTES"))),
        set(sf('JcJvmStatisticsData', 'MAX_MEMORY_BYTES'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("MAX_MEMORY_BYTES"))),
        set(sf('JcJvmStatisticsData', 'MAX_MEMORY_KILOBYTES'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("MAX_MEMORY_KILOBYTES"))),
        set(sf('JcJvmStatisticsData', 'MAX_MEMORY_MEGABYTES'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("MAX_MEMORY_MEGABYTES"))),
        set(sf('JcJvmStatisticsData', 'NUMBER_OF_THREADS'), cat(str(sf('JcJvmStatisticsData', 'JVM_STATISTICS')), str("NUMBER_OF_THREADS")))]).

    
jmethod('JcJvmStatisticsData', s, jnew, [],
    [ret(alloc('JcJvmStatisticsData', jinit_JcJvmStatisticsData, [], false))]).

jmethod('JcJvmStatisticsData', i, jinit_JcJvmStatisticsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

