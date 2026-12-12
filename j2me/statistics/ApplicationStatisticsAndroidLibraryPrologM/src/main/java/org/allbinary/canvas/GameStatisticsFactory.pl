% Generated Code Do Not Modify

jclass('JcGameStatisticsFactory', 'JcAndroidGameStatistics', [], [f_stringBuffer = null], ['SINGLETON' = null], 'org.allbinary.canvas', class).

jmethod('JcGameStatisticsFactory', s, jclinit, [],
    [nop,
        do(scall('JcAndroidGameStatistics', jclinit, [])),
        set(sf('JcGameStatisticsFactory', 'SINGLETON'), new('JcGameStatisticsFactory', []))]).

jmethod('JcGameStatisticsFactory', s, jnew, [],
    [ret(alloc('JcGameStatisticsFactory', jinit_JcGameStatisticsFactory, [], false))]).

jmethod('JcGameStatisticsFactory', i, jinit_JcGameStatisticsFactory, [],
    [do(nv(this, 'JcAndroidGameStatistics', jinit_JcAndroidGameStatistics, [])),
        set(fld(this, f_stringBuffer), new('JcStringMaker', []))]).

    
jmethod('JcGameStatisticsFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameStatisticsFactory', 'SINGLETON'))]).

    
jmethod('JcGameStatisticsFactory', i, jm_add, [l_string],
    [nop,
        if(cmp(gt, send(fld(this, f_stringBuffer), jm_length, []), 12000), [
            do(send(fld(this, f_stringBuffer), jm_delete, [0, send(fld(this, f_stringBuffer), jm_length, [])])),
            do(send(fld(this, f_stringBuffer), jm_append, ["Old Stats Cleared"]))], []),
        do(send(fld(this, f_stringBuffer), jm_append, [l_string]))]).

    
jmethod('JcGameStatisticsFactory', i, jm_toString, [],
    [nop,
        ret(send(send(send(new('JcStringMaker', []), jm_append, [sup(this, 'JcAndroidGameStatistics', jm_toString, [])]), jm_append, [send(fld(this, f_stringBuffer), jm_toString, [])]), jm_toString, []))]).

