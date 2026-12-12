% Generated Code Do Not Modify

jclass('JcFileData', 'JObject', [], [f_NAME = null, f_ISFILE = null, f_ISDIRECTORY = null, f_ISHIDDEN = null, f_ISABSOLUTE = null, f_ROOT_NAME = null, f_PATH = null, f_ABSOLUTE_PATH = null, f_CANONICAL_PATH = null, f_PARENT = null, f_MINLEN = 0, f_MAXLEN = 0, f_MAXIMAGEFILESIZE = 0, f_MINIMAGEFILESIZE = 0, f_MAXDOWNLOADABLEFILESIZE = 0, f_MINDOWNLOADABLEFILESIZE = 0], ['instance' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcFileData', s, jclinit, [],
    [nop,
        set(sf('JcFileData', 'instance'), new('JcFileData', []))]).

    
jmethod('JcFileData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileData', 'instance'))]).

    
jmethod('JcFileData', s, jnew, [],
    [ret(alloc('JcFileData', jinit_JcFileData, [], false))]).

jmethod('JcFileData', i, jinit_JcFileData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "FILE_NAME"),
        set(fld(this, f_ISFILE), "FILE_ISFILE"),
        set(fld(this, f_ISDIRECTORY), "FILE_ISDIRECTORY"),
        set(fld(this, f_ISHIDDEN), "FILE_ISHIDDEN"),
        set(fld(this, f_ISABSOLUTE), "FILE_ISABSOLUTE"),
        set(fld(this, f_ROOT_NAME), "FILE_ROOT_NAME"),
        set(fld(this, f_PATH), "FILE_PATH"),
        set(fld(this, f_ABSOLUTE_PATH), "FILE_ABSOLUTE_PATH"),
        set(fld(this, f_CANONICAL_PATH), "FILE_CANONICAL_PATH"),
        set(fld(this, f_PARENT), "FILE_PARENT"),
        set(fld(this, f_MINLEN), 1),
        set(fld(this, f_MAXLEN), 120),
        set(fld(this, f_MAXIMAGEFILESIZE), 1048576),
        set(fld(this, f_MINIMAGEFILESIZE), 32),
        set(fld(this, f_MAXDOWNLOADABLEFILESIZE), bin(i, mul, 1048576, 20)),
        set(fld(this, f_MINDOWNLOADABLEFILESIZE), 1)]).

