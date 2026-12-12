% Generated Code Do Not Modify

jclass('JcFileUploadData', 'JObject', [], [f_FILE = null, f_UPLOAD_TO_FILE_PATH = null, f_FILE_DATA = null], ['instance' = null], 'org.allbinary.logic.communication.http.file.upload', class).

jmethod('JcFileUploadData', s, jclinit, [],
    [nop,
        set(sf('JcFileUploadData', 'instance'), new('JcFileUploadData', []))]).

jmethod('JcFileUploadData', s, jnew, [],
    [ret(alloc('JcFileUploadData', jinit_JcFileUploadData, [], false))]).

jmethod('JcFileUploadData', i, jinit_JcFileUploadData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_FILE), "download_file_permissions.xml"),
        set(fld(this, f_UPLOAD_TO_FILE_PATH), "FILE_UPLOAD_UPLOAD_TO_FILE_PATH"),
        set(fld(this, f_FILE_DATA), "FILE_UPLOAD_FILE_DATA")]).

    
jmethod('JcFileUploadData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileUploadData', 'instance'))]).

