% Generated Code Do Not Modify

jclass('JcChoiceGroupImageFactory', 'JObject', [], [f_multiOff = null, f_multiOn = null, f_radioOff = null, f_radioOn = null, f_midpUtil = null, f_imgMultiOffO = null, f_imgMultiOnO = null, f_imgRadioOffO = null, f_imgRadioOnO = null, f_imgMultiOff = null, f_imgMultiOn = null, f_imgRadioOff = null, f_imgRadioOn = null, f_imageArray = null], ['instance' = null], 'javax.microedition.lcdui', class).

jmethod('JcChoiceGroupImageFactory', s, jclinit, [],
    [nop,
        set(sf('JcChoiceGroupImageFactory', 'instance'), new('JcChoiceGroupImageFactory', []))]).

jmethod('JcChoiceGroupImageFactory', s, jnew, [],
    [ret(alloc('JcChoiceGroupImageFactory', jinit_JcChoiceGroupImageFactory, [], false))]).

jmethod('JcChoiceGroupImageFactory', i, jinit_JcChoiceGroupImageFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_multiOff), arr([conv(b, neg(i, 119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, conv(b, neg(i, 12)), conv(b, neg(i, 117)), 0, 0, 0, 6, 80, 76, 84, 69, conv(b, neg(i, 1)), conv(b, neg(i, 1)), conv(b, neg(i, 1)), conv(b, neg(i, 69)), conv(b, neg(i, 69)), conv(b, neg(i, 69)), conv(b, neg(i, 57)), 75, conv(b, neg(i, 33)), conv(b, neg(i, 8)), 0, 0, 0, 30, 73, 68, 65, 84, 120, conv(b, neg(i, 38)), 99, 96, 96, 96, 96, 12, 101, conv(b, neg(i, 8)), conv(b, neg(i, 51)), conv(b, neg(i, 32)), conv(b, neg(i, 64)), 32, conv(b, neg(i, 64)), conv(b, neg(i, 60)), conv(b, neg(i, 64)), conv(b, neg(i, 64)), conv(b, neg(i, 128)), 11, 51, conv(b, neg(i, 122)), 50, conv(b, neg(i, 4)), 6, 0, 63, 116, 3, 1, 53, conv(b, neg(i, 108)), 39, conv(b, neg(i, 26)), 0, 0, 0, 0, 73, 69, 78, 68, conv(b, neg(i, 82)), 66, 96, conv(b, neg(i, 126))])),
        set(fld(this, f_multiOn), arr([conv(b, neg(i, 119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, conv(b, neg(i, 12)), conv(b, neg(i, 117)), 0, 0, 0, 12, 80, 76, 84, 69, conv(b, neg(i, 1)), conv(b, neg(i, 1)), conv(b, neg(i, 1)), conv(b, neg(i, 69)), conv(b, neg(i, 69)), conv(b, neg(i, 69)), 106, 106, 106, 2, 2, 2, 106, conv(b, neg(i, 103)), 14, conv(b, neg(i, 47)), 0, 0, 0, 53, 73, 68, 65, 84, 120, conv(b, neg(i, 38)), 99, 96, 96, 124, conv(b, neg(i, 64)), conv(b, neg(i, 16)), conv(b, neg(i, 1)), conv(b, neg(i, 77)), 3, conv(b, neg(i, 45)), 65, conv(b, neg(i, 111)), 15, 76, 12, 108, 12, 76, 12, conv(b, neg(i, 4)), 12, 76, 12, 18, 12, 76, conv(b, neg(i, 68)), 127, 24, conv(b, neg(i, 104)), 126, 45, 96, 96, conv(b, neg(i, 7)), conv(b, neg(i, 11)), conv(b, neg(i, 109)), conv(b, neg(i, 127)), conv(b, neg(i, 23)), conv(b, neg(i, 65)), 3, 3, conv(b, neg(i, 29)), 127, conv(b, neg(i, 122)), conv(b, neg(i, 113)), 0, 5, 37, 12, conv(b, neg(i, 34)), 1, conv(b, neg(i, 99)), conv(b, neg(i, 83)), 100, 0, 0, 0, 0, 73, 69, 78, 68, conv(b, neg(i, 82)), 66, 96, conv(b, neg(i, 126))])),
        set(fld(this, f_radioOff), arr([conv(b, neg(i, 119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, conv(b, neg(i, 44)), conv(b, neg(i, 62)), conv(b, neg(i, 97)), conv(b, neg(i, 75)), 0, 0, 0, 9, 80, 76, 84, 69, conv(b, neg(i, 1)), conv(b, neg(i, 1)), conv(b, neg(i, 1)), conv(b, neg(i, 69)), conv(b, neg(i, 69)), conv(b, neg(i, 69)), 106, 106, 106, conv(b, neg(i, 44)), 13, conv(b, neg(i, 1)), conv(b, neg(i, 24)), 0, 0, 0, 42, 73, 68, 65, 84, 120, conv(b, neg(i, 38)), 99, 96, 90, conv(b, neg(i, 59)), conv(b, neg(i, 64)), 32, conv(b, neg(i, 63)), 48, conv(b, neg(i, 127)), 65, conv(b, neg(i, 127)), 65, conv(b, neg(i, 127)), 41, conv(b, neg(i, 127)), conv(b, neg(i, 31)), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, conv(b, neg(i, 6)), conv(b, neg(i, 63)), 80, conv(b, neg(i, 64)), conv(b, neg(i, 64)), conv(b, neg(i, 76)), conv(b, neg(i, 118)), 1, 0, 113, 24, 5, 61, 73, conv(b, neg(i, 68)), conv(b, neg(i, 100)), 98, 0, 0, 0, 0, 73, 69, 78, 68, conv(b, neg(i, 82)), 66, 96, conv(b, neg(i, 126))])),
        set(fld(this, f_radioOn), arr([conv(b, neg(i, 119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, conv(b, neg(i, 44)), conv(b, neg(i, 62)), conv(b, neg(i, 97)), conv(b, neg(i, 75)), 0, 0, 0, 12, 80, 76, 84, 69, conv(b, neg(i, 1)), conv(b, neg(i, 1)), conv(b, neg(i, 1)), conv(b, neg(i, 69)), conv(b, neg(i, 69)), conv(b, neg(i, 69)), 106, 106, 106, 2, 2, 2, 106, conv(b, neg(i, 103)), 14, conv(b, neg(i, 47)), 0, 0, 0, 50, 73, 68, 65, 84, 120, conv(b, neg(i, 38)), 5, conv(b, neg(i, 63)), 65, 13, 0, 32, 12, 4, conv(b, neg(i, 63)), conv(b, neg(i, 19)), conv(b, neg(i, 11)), conv(b, neg(i, 117)), 1, 18, 68, conv(b, neg(i, 100)), 10, 52, 19, 94, 72, 64, 17, 101, conv(b, neg(i, 122)), 44, conv(b, neg(i, 44)), conv(b, neg(i, 29)), 98, conv(b, neg(i, 52)), 89, 77, conv(b, neg(i, 102)), 40, 2, 85, conv(b, neg(i, 95)), conv(b, neg(i, 73)), conv(b, neg(i, 63)), conv(b, neg(i, 104)), conv(b, neg(i, 63)), 37, conv(b, neg(i, 117)), 15, conv(b, neg(i, 40)), 119, 10, 41, 78, 26, conv(b, neg(i, 79)), 59, 0, 0, 0, 0, 73, 69, 78, 68, conv(b, neg(i, 82)), 66, 96, conv(b, neg(i, 126))])),
        set(fld(this, f_midpUtil), scall('JcMIDPUtil', jm_getInstance, [])),
        set(fld(this, f_imgMultiOffO), send(fld(this, f_midpUtil), jm_createImageFromByteArray, [fld(this, f_multiOff), 0, alen(fld(this, f_multiOff))])),
        set(fld(this, f_imgMultiOnO), send(fld(this, f_midpUtil), jm_createImageFromByteArray, [fld(this, f_multiOn), 0, alen(fld(this, f_multiOn))])),
        set(fld(this, f_imgRadioOffO), send(fld(this, f_midpUtil), jm_createImageFromByteArray, [fld(this, f_radioOff), 0, alen(fld(this, f_radioOff))])),
        set(fld(this, f_imgRadioOnO), send(fld(this, f_midpUtil), jm_createImageFromByteArray, [fld(this, f_radioOn), 0, alen(fld(this, f_radioOn))])),
        set(fld(this, f_imgMultiOff), fld(this, f_imgMultiOffO)),
        set(fld(this, f_imgMultiOn), fld(this, f_imgMultiOnO)),
        set(fld(this, f_imgRadioOff), fld(this, f_imgRadioOffO)),
        set(fld(this, f_imgRadioOn), fld(this, f_imgRadioOnO)),
        set(fld(this, f_imageArray), arr([fld(this, f_imgMultiOff), fld(this, f_imgMultiOn), fld(this, f_imgRadioOff), fld(this, f_imgRadioOn)]))]).

    
jmethod('JcChoiceGroupImageFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcChoiceGroupImageFactory', 'instance'))]).

    
jmethod('JcChoiceGroupImageFactory', i, jm_getImageArray, [],
    [nop,
        ret(fld(this, f_imageArray))]).

    
jmethod('JcChoiceGroupImageFactory', i, jm_init, [l_imageArray],
    [nop,
        set(fld(this, f_imgMultiOff), idx(l_imageArray, 0)),
        set(idx(fld(this, f_imageArray), 0), fld(this, f_imgMultiOff)),
        set(fld(this, f_imgMultiOn), idx(l_imageArray, 1)),
        set(idx(fld(this, f_imageArray), 1), fld(this, f_imgMultiOn)),
        set(fld(this, f_imgRadioOff), idx(l_imageArray, 2)),
        set(idx(fld(this, f_imageArray), 2), fld(this, f_imgRadioOff)),
        set(fld(this, f_imgRadioOn), idx(l_imageArray, 3)),
        set(idx(fld(this, f_imageArray), 3), fld(this, f_imgRadioOn))]).

