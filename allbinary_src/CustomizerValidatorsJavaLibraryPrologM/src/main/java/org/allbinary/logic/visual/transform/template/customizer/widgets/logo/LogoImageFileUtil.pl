% Generated Code Do Not Modify

jclass('JcLogoImageFileUtil', 'JObject', [], [f_directory = null, f_fileName = null, f_imageFileAbPath = null], [], 'org.allbinary.logic.visual.transform.template.customizer.widgets.logo', class).

jmethod('JcLogoImageFileUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcLogoImageFileUtil', s, jnew, [l_imageAbPath, l_imageFile],
    [ret(alloc('JcLogoImageFileUtil', jinit_JcLogoImageFileUtil, [l_imageAbPath, l_imageFile], false))]).

jmethod('JcLogoImageFileUtil', i, jinit_JcLogoImageFileUtil, [l_imageAbPath, l_imageFile],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, [])),
        set(fld(this, f_fileName), l_imageFile),
        set(fld(this, f_imageFileAbPath), l_imageAbPath)]).

    
jmethod('JcLogoImageFileUtil', i, jm_saveFiles, [l_fileItem],
    [nop,
        if(eq(fld(this, f_fileName), null), [
            throw(new('JcException', ["Image File Name Was Null"]))], []),
        if(not(send(fld(this, f_directory), jm_create, [fld(this, f_imageFileAbPath)])), [
            throw(new('JcException', ["Unable to save file to non creatable directory"]))], []),
        local(l_originalImageFile, scall('JcAbFile', jm_createAbFile, [cat(str(send(fld(this, f_imageFileAbPath), jm_toString, [])), str(fld(this, f_fileName)))])),
        do(send(l_originalImageFile, jm_createNewFile, [])),
        do(send(scall('JcFileUtil', jm_getInstance, []), jm_write, [new('JcByteArrayInputStream', [send(l_fileItem, jm_get, [])]), l_originalImageFile]))]).

