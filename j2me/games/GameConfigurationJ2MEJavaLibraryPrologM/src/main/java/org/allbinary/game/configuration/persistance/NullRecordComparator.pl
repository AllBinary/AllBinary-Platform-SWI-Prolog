% Generated Code Do Not Modify

jclass('JcNullRecordComparator', 'JObject', ['JcRecordComparator'], [], ['NULL_RECORD_COMPARATOR' = null], 'org.allbinary.game.configuration.persistance', class).

jmethod('JcNullRecordComparator', s, jclinit, [],
    [nop,
        set(sf('JcNullRecordComparator', 'NULL_RECORD_COMPARATOR'), new('JcNullRecordComparator', []))]).

jmethod('JcNullRecordComparator', s, jnew, [],
    [ret(alloc('JcNullRecordComparator', jinit_JcNullRecordComparator, [], false))]).

jmethod('JcNullRecordComparator', i, jinit_JcNullRecordComparator, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullRecordComparator', i, jm_compare, [l_rec1, l_rec2],
    [nop,
        ret(0)]).

