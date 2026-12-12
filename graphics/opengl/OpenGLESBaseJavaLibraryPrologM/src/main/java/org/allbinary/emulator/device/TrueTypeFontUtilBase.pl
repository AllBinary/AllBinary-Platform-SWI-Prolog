% Generated Code Do Not Modify

jclass('JcTrueTypeFontUtilBase', 'JObject', [], [f_shortPattern = null, f_patternAsBytes = null, f_pattern = null, f_charArray = null, f__characterWidth = null, f_characterArray = null, f_size = 0, f_lastCapIndex = 0, f_currentFont = null, f_scale = 0, f_CELLS_PER_ROW = 0, f_fontSize = 0, f_baseCharWidth = 0, f_cellSize = 0, f_textureSize = 0, f_actualCellsPerRow = 0], [], 'org.allbinary.emulator.device', class).

jmethod('JcTrueTypeFontUtilBase', s, jclinit, [],
    [nop]).

    
jmethod('JcTrueTypeFontUtilBase', s, jnew, [l_scale],
    [ret(alloc('JcTrueTypeFontUtilBase', jinit_JcTrueTypeFontUtilBase, [l_scale], false))]).

jmethod('JcTrueTypeFontUtilBase', i, jinit_JcTrueTypeFontUtilBase, [l_scale],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_patternAsBytes), arr([32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, conv(b, neg(i, 62)), conv(b, neg(i, 84)), conv(b, neg(i, 62)), conv(b, neg(i, 84)), 34, conv(b, neg(i, 62)), conv(b, neg(i, 93)), conv(b, neg(i, 62)), conv(b, neg(i, 93)), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, conv(b, neg(i, 62)), conv(b, neg(i, 82)), conv(b, neg(i, 62)), conv(b, neg(i, 82)), conv(b, neg(i, 62)), conv(b, neg(i, 87)), conv(b, neg(i, 62)), conv(b, neg(i, 87))])),
        set(fld(this, f_pattern), rt(newString, [fld(this, f_patternAsBytes)])),
        set(fld(this, f_charArray), arr([0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x6F, 0x50, 0x56, 0x6B, 0x51, 0x52, 0x5A, 0x6A, 0x5C, 0x60, 0x5B, 0x62, 0x72, 0x63, 0x4B, 0x73, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8, 0x9, 0xA, 0x6C, 0x69, 0x74, 0x64, 0x75, 0x4C, 0x70, 0xB, 0xC, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1A, 0x1B, 0x1C, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28, 0x29, 0x2A, 0x65, 0x76, 0x66, 0x59, 0x61, 0x53, 0x2B, 0x2C, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3A, 0x3B, 0x3C, 0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4A, 0x67, 0x77, 0x68, 0x71, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x58, 0x0, 0x0, 0x0, 0x0, 0x0, 0x7B, 0x0, 0x0, 0x55, 0x0, 0x79, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0])),
        set(fld(this, f__characterWidth), newarr([send(fld(this, f_pattern), jm_length, [])], 0)),
        set(fld(this, f_characterArray), newarr([1], 0)),
        set(fld(this, f_size), send(fld(this, f_pattern), jm_length, [])),
        set(fld(this, f_lastCapIndex), sendh(fld(this, f_pattern), jm_indexOf, [90], ['C'])),
        set(fld(this, f_currentFont), scall('JcFont', jm_getDefaultFont, [])),
        local(l_shortPattern, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        if(scall('JcAvianUtil', jm_isAvian, []), [
            local(l_shortPatterAsByteArray, arr([32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, conv(b, neg(i, 62)), conv(b, neg(i, 84)), conv(b, neg(i, 62)), conv(b, neg(i, 84)), 34, conv(b, neg(i, 62)), conv(b, neg(i, 93)), conv(b, neg(i, 62)), conv(b, neg(i, 93)), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, conv(b, neg(i, 62)), conv(b, neg(i, 82)), conv(b, neg(i, 62)), conv(b, neg(i, 82)), conv(b, neg(i, 62)), conv(b, neg(i, 87)), conv(b, neg(i, 62)), conv(b, neg(i, 87))])),
            set(l_shortPattern, rt(newString, [l_shortPatterAsByteArray]))], [
            local(l_shortPatterAsByteArray, arr([32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, conv(b, neg(i, 62)), conv(b, neg(i, 84)), 34, conv(b, neg(i, 62)), conv(b, neg(i, 93)), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, conv(b, neg(i, 62)), conv(b, neg(i, 82)), conv(b, neg(i, 62)), conv(b, neg(i, 87))])),
            set(l_shortPattern, rt(newString, [l_shortPatterAsByteArray]))]),
        set(fld(this, f_shortPattern), l_shortPattern),
        set(fld(this, f_scale), l_scale),
        set(fld(this, f_CELLS_PER_ROW), 16),
        set(fld(this, f_fontSize), bin(i, mul, bin(i, add, 20, 6), fld(this, f_scale))),
        set(fld(this, f_baseCharWidth), bin(i, add, fld(this, f_fontSize), bin(i, mul, 6, fld(this, f_scale)))),
        set(fld(this, f_cellSize), bin(i, add, fld(this, f_fontSize), bin(i, mul, 6, fld(this, f_scale)))),
        set(fld(this, f_textureSize), send(this, jm_getAsTextureSize, [bin(i, mul, fld(this, f_CELLS_PER_ROW), fld(this, f_cellSize))])),
        set(fld(this, f_actualCellsPerRow), bin(i, div, fld(this, f_textureSize), fld(this, f_cellSize)))]).

    
jmethod('JcTrueTypeFontUtilBase', i, jm_getAsTextureSize, [l_textureSize],
    [nop,
        if(cmp(le, l_textureSize, 64), [
            set(l_textureSize, 64)], [
            if(cmp(le, l_textureSize, 128), [
            set(l_textureSize, 128)], [
            if(cmp(le, l_textureSize, 256), [
            set(l_textureSize, 256)], [
            if(cmp(le, l_textureSize, 512), [
            set(l_textureSize, 512)], [
            if(cmp(le, l_textureSize, 1024), [
            set(l_textureSize, 1024)], [])])])])]),
        ret(l_textureSize)]).

    
jmethod('JcTrueTypeFontUtilBase', i, jm_getCellSize, [l_cellSize],
    [nop,
        if(cmp(le, l_cellSize, 16), [
            set(l_cellSize, 16)], [
            if(cmp(le, l_cellSize, 32), [
            set(l_cellSize, 32)], [
            if(cmp(le, l_cellSize, 64), [
            set(l_cellSize, 64)], [
            if(cmp(le, l_cellSize, 128), [
            set(l_cellSize, 128)], [
            if(cmp(le, l_cellSize, 256), [
            set(l_cellSize, 256)], [])])])])]),
        ret(l_cellSize)]).

    
jmethod('JcTrueTypeFontUtilBase', i, jm_getYOffset, [],
    [nop,
        ret(bin(i, mul, bin(i, sub, fld(this, f_scale), 1), fld(this, f_cellSize)))]).

