% Generated Code Do Not Modify

jclass('JcNullRecordFilter', 'JObject', ['JcRecordFilter'], [], ['NULL_RECORD_FILTER' = null], 'org.allbinary.game.configuration.persistance', class).

jmethod('JcNullRecordFilter', s, jclinit, [],
    [nop,
        set(sf('JcNullRecordFilter', 'NULL_RECORD_FILTER'), new('JcNullRecordFilter', []))]).

jmethod('JcNullRecordFilter', s, jnew, [],
    [ret(alloc('JcNullRecordFilter', jinit_JcNullRecordFilter, [], false))]).

jmethod('JcNullRecordFilter', i, jinit_JcNullRecordFilter, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullRecordFilter', i, jm_matches, [l_candidate],
    [nop,
        ret(true)]).

