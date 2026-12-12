% Generated Code Do Not Modify

jclass('JcPreGameScrollSelectionForm', 'JcScrollCurrentSelectionForm', [], [], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcPreGameScrollSelectionForm', s, jclinit, [],
    [nop,
        do(scall('JcScrollCurrentSelectionForm', jclinit, []))]).

    
jmethod('JcPreGameScrollSelectionForm', s, jnew, [l_title, l_items, l_formPaintableFactory, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcPreGameScrollSelectionForm', jinit_JcPreGameScrollSelectionForm, [l_title, l_items, l_formPaintableFactory, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcPreGameScrollSelectionForm', i, jinit_JcPreGameScrollSelectionForm, [l_title, l_items, l_formPaintableFactory, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcScrollCurrentSelectionForm', jinit_JcScrollCurrentSelectionForm, [l_title, l_items, l_formPaintableFactory, 0, 3, false, l_backgroundBasicColor, l_foregroundBasicColor]))]).

    
jmethod('JcPreGameScrollSelectionForm', i, jm_init, [l_rectangle],
    [nop,
        do(sup(this, 'JcScrollCurrentSelectionForm', jm_init, [l_rectangle, fld(scall('JcFormTypeFactory', jm_getInstance, []), f_TEMP_HORIZONTAL_FORM)]))]).

