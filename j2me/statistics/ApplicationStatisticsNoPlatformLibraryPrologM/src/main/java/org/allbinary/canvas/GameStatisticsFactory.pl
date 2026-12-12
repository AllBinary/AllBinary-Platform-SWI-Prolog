% Generated Code Do Not Modify

jclass('JcGameStatisticsFactory', 'JcBaseGameStatistics', [], [], ['instance' = null], 'org.allbinary.canvas', class).

jmethod('JcGameStatisticsFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseGameStatistics', jclinit, [])),
        set(sf('JcGameStatisticsFactory', 'instance'), new('JcGameStatisticsFactory', []))]).

jmethod('JcGameStatisticsFactory', s, jnew, [],
    [ret(alloc('JcGameStatisticsFactory', jinit_JcGameStatisticsFactory, [], false))]).

jmethod('JcGameStatisticsFactory', i, jinit_JcGameStatisticsFactory, [],
    [do(nv(this, 'JcBaseGameStatistics', jinit_JcBaseGameStatistics, []))]).

    
jmethod('JcGameStatisticsFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameStatisticsFactory', 'instance'))]).

    
jmethod('JcGameStatisticsFactory', i, jm_add, [l_string],
    [nop]).

    
jmethod('JcGameStatisticsFactory', i, jm_toString, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

