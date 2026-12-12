% Generated Code Do Not Modify

jclass('JcCryptFileReader', 'JObject', [], [], [], 'org.allbinary.logic.control.crypt.file', class).

jmethod('JcCryptFileReader', s, jclinit, [],
    [nop]).

    
jmethod('JcCryptFileReader', s, jnew, [l_decryptedExtension, l_encryptedExtension],
    [ret(alloc('JcCryptFileReader', jinit_JcCryptFileReader, [l_decryptedExtension, l_encryptedExtension], false))]).

jmethod('JcCryptFileReader', i, jinit_JcCryptFileReader, [l_decryptedExtension, l_encryptedExtension],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCryptFileReader', i, jm_get, [l_fileAbPath],
    [nop,
        ret(null)]).

    
jmethod('JcCryptFileReader', i, jm_getInputStream, [l_fileAbPath],
    [nop,
        ret(null)]).

