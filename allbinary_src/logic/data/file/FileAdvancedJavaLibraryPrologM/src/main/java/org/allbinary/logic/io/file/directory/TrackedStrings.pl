% Generated Code Do Not Modify

jclass('JcTrackedStrings', 'JObject', [], [f_TARGET_PATH_WINDOWS = null, f_TARGET_PATH_UNIX = null, f_HTML_TEMP = null, f_APPLICATION = null, f_APP = null, f_GIT_COMMAND = null, f_CHANGE_DIRECTORY_OPTION = null, f_LIST_FILES_COMMAND = null, f_ERROR_UNMATCH_OPTION = null, f_PATHSPEC_SEPARATOR = null, f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = null], ['instance' = null], 'org.allbinary.logic.io.file.directory', class).

jmethod('JcTrackedStrings', s, jclinit, [],
    [nop,
        set(sf('JcTrackedStrings', 'instance'), new('JcTrackedStrings', []))]).

jmethod('JcTrackedStrings', s, jnew, [],
    [ret(alloc('JcTrackedStrings', jinit_JcTrackedStrings, [], false))]).

jmethod('JcTrackedStrings', i, jinit_JcTrackedStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TARGET_PATH_WINDOWS), jesc("\\\\target\\\\")),
        set(fld(this, f_TARGET_PATH_UNIX), "/target/"),
        set(fld(this, f_HTML_TEMP), "HTMLTemp"),
        set(fld(this, f_APPLICATION), "Application"),
        set(fld(this, f_APP), jesc("\\\\app")),
        set(fld(this, f_GIT_COMMAND), "git"),
        set(fld(this, f_CHANGE_DIRECTORY_OPTION), "-C"),
        set(fld(this, f_LIST_FILES_COMMAND), "ls-files"),
        set(fld(this, f_ERROR_UNMATCH_OPTION), "--error-unmatch"),
        set(fld(this, f_PATHSPEC_SEPARATOR), "--"),
        set(fld(this, f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE), "-z")]).

    
jmethod('JcTrackedStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTrackedStrings', 'instance'))]).

