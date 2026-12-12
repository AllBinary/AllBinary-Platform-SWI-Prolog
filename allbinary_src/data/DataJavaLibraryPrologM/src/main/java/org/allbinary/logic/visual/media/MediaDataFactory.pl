% Generated Code Do Not Modify

jclass('JcMediaDataFactory', 'JObject', [], [f_AVI = null, f_BMP = null, f_CEL = null, f_FITS = null, f_FLI = null, f_GBR = null, f_GIF = null, f_GIH = null, f_JPG = null, f_PIX = null, f_PNG = null, f_PNM = null, f_PSD = null, f_PSP = null, f_PS = null, f_SGI = null, f_SWF = null, f_TGA = null, f_TIFF = null, f_WMF = null], ['instance' = null], 'org.allbinary.logic.visual.media', class).

jmethod('JcMediaDataFactory', s, jclinit, [],
    [nop,
        set(sf('JcMediaDataFactory', 'instance'), new('JcMediaDataFactory', []))]).

jmethod('JcMediaDataFactory', s, jnew, [],
    [ret(alloc('JcMediaDataFactory', jinit_JcMediaDataFactory, [], false))]).

jmethod('JcMediaDataFactory', i, jinit_JcMediaDataFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_AVI), new('JcMediaData', ["avi"])),
        set(fld(this, f_BMP), new('JcMediaData', ["bmp"])),
        set(fld(this, f_CEL), new('JcMediaData', ["cel"])),
        set(fld(this, f_FITS), new('JcMediaData', ["fits"])),
        set(fld(this, f_FLI), new('JcMediaData', ["fli"])),
        set(fld(this, f_GBR), new('JcMediaData', ["gbr"])),
        set(fld(this, f_GIF), new('JcMediaData', ["gif"])),
        set(fld(this, f_GIH), new('JcMediaData', ["gih"])),
        set(fld(this, f_JPG), new('JcMediaData', ["jpg"])),
        set(fld(this, f_PIX), new('JcMediaData', ["pix"])),
        set(fld(this, f_PNG), new('JcMediaData', ["png"])),
        set(fld(this, f_PNM), new('JcMediaData', ["pnm"])),
        set(fld(this, f_PSD), new('JcMediaData', ["psd"])),
        set(fld(this, f_PSP), new('JcMediaData', ["psp"])),
        set(fld(this, f_PS), new('JcMediaData', ["ps"])),
        set(fld(this, f_SGI), new('JcMediaData', ["SGI"])),
        set(fld(this, f_SWF), new('JcMediaData', ["swf"])),
        set(fld(this, f_TGA), new('JcMediaData', ["tga"])),
        set(fld(this, f_TIFF), new('JcMediaData', ["tiff"])),
        set(fld(this, f_WMF), new('JcMediaData', ["wmf"]))]).

    
jmethod('JcMediaDataFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMediaDataFactory', 'instance'))]).

