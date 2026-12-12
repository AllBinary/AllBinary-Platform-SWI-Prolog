% Generated Code Do Not Modify

jclass('JcLogData', 'JObject', [], [f_MAX = 0, f_extension = null, f_backupFileExt = null, f_ALLBINARY = null, f_NAME = null, f_DESCRIPTION = null], [], 'org.allbinary.logic.communication.log', class).

jmethod('JcLogData', s, jclinit, [],
    [nop]).

jmethod('JcLogData', s, jnew, [],
    [ret(alloc('JcLogData', jinit_JcLogData, [], false))]).

jmethod('JcLogData', i, jinit_JcLogData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MAX), 5000000),
        set(fld(this, f_extension), "log"),
        set(fld(this, f_backupFileExt), cat(str(cat(str(cat(str(fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)), str("bak"))), str(fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)))), str("txt"))),
        set(fld(this, f_ALLBINARY), "allbinary"),
        set(fld(this, f_NAME), "LOG_NAME"),
        set(fld(this, f_DESCRIPTION), "LOG_DESCRIPTION")]).

