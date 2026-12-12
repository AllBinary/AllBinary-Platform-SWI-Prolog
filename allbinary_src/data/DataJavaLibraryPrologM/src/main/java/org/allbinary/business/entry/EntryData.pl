% Generated Code Do Not Modify

jclass('JcEntryData', 'JObject', [], [f_ID = null, f_ENCRYPTION = null, f_TIMECREATED = null, f_LASTMODIFIED = null, f_DEFAULT = null, f_SPECIAL = null, f_ENABLE = null, f_YES = null, f_NO = null], ['instance' = null], 'org.allbinary.business.entry', class).

jmethod('JcEntryData', s, jclinit, [],
    [nop,
        set(sf('JcEntryData', 'instance'), new('JcEntryData', []))]).

    
jmethod('JcEntryData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcEntryData', 'instance'))]).

    
jmethod('JcEntryData', s, jnew, [],
    [ret(alloc('JcEntryData', jinit_JcEntryData, [], false))]).

jmethod('JcEntryData', i, jinit_JcEntryData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ID), "ENTRY_ID"),
        set(fld(this, f_ENCRYPTION), "ENTRY_ENCRYPTION"),
        set(fld(this, f_TIMECREATED), "ENTRY_TIMECREATED"),
        set(fld(this, f_LASTMODIFIED), "ENTRY_LASTMODIFIED"),
        set(fld(this, f_DEFAULT), "ENTRY_DEFAULT"),
        set(fld(this, f_SPECIAL), "ENTRY_SPECIAL"),
        set(fld(this, f_ENABLE), "ENTRY_ENABLE"),
        set(fld(this, f_YES), "Yes"),
        set(fld(this, f_NO), "No")]).

