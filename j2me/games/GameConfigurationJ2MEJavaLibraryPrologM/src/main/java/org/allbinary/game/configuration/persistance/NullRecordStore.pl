% Generated Code Do Not Modify

jclass('JcNullRecordStore', 'JcRecordStore', [], [], ['NULL_RECORD_STORE' = null], 'org.allbinary.game.configuration.persistance', class).

jmethod('JcNullRecordStore', s, jclinit, [],
    [nop,
        do(scall('JcRecordStore', jclinit, [])),
        set(sf('JcNullRecordStore', 'NULL_RECORD_STORE'), new('JcNullRecordStore', []))]).

jmethod('JcNullRecordStore', s, jnew, [],
    [ret(alloc('JcNullRecordStore', jinit_JcNullRecordStore, [], false))]).

jmethod('JcNullRecordStore', i, jinit_JcNullRecordStore, [],
    [do(nv(this, 'JcRecordStore', jinit_JcRecordStore, []))]).

