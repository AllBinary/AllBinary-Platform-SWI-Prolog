% Generated Code Do Not Modify

jclass('JcLogoData', 'JObject', [], [f_NAME = null, f_IMAGEPATH = null, f_IMAGEFILENAME = null, f_IMAGE = null], ['instance' = null], 'org.allbinary.logic.visual.transform.template.customizer.widgets.logo', class).

jmethod('JcLogoData', s, jclinit, [],
    [nop,
        set(sf('JcLogoData', 'instance'), new('JcLogoData', []))]).

    
jmethod('JcLogoData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogoData', 'instance'))]).

    
jmethod('JcLogoData', s, jnew, [],
    [ret(alloc('JcLogoData', jinit_JcLogoData, [], false))]).

jmethod('JcLogoData', i, jinit_JcLogoData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "LOGO_NAME"),
        set(fld(this, f_IMAGEPATH), "LOGO_IMAGE_PATH"),
        set(fld(this, f_IMAGEFILENAME), "LOGO_IMAGE_FILE_NAME"),
        set(fld(this, f_IMAGE), "LOGO_IMAGE")]).

