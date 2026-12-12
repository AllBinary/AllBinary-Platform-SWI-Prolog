% Generated Code Do Not Modify

jclass('JcTestInputAutomationWorker', 'JObject', [], [f_captureWorker = null, f_imageComparisonWorker = null, f_motionRectanglesWorker = null, f_changedPixelsImageComparisonResultsWorker = null, f_saveMotionRectanglesAsImagesWorker = null, f_moveMouseToFirstMotionRectanglesResultsWorker = null], [], 'org.allbinary.input.automation.module', class).

jmethod('JcTestInputAutomationWorker', s, jclinit, [],
    [nop]).

    
jmethod('JcTestInputAutomationWorker', s, jnew, [],
    [ret(alloc('JcTestInputAutomationWorker', jinit_JcTestInputAutomationWorker, [], false))]).

jmethod('JcTestInputAutomationWorker', i, jinit_JcTestInputAutomationWorker, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_captureWorker), new('JcScreenCaptureImagesWorker', [])),
        set(fld(this, f_changedPixelsImageComparisonResultsWorker), new('JcSaveImageComparisonWorker', [])),
        set(fld(this, f_saveMotionRectanglesAsImagesWorker), new('JcSaveMotionRectanglesResultsWorker', [])),
        set(fld(this, f_moveMouseToFirstMotionRectanglesResultsWorker), new('JcTestInputForMotionRectanglesResultsWorker', [])),
        do(send(fld(this, f_motionRectanglesWorker), jm_addListenerInterface, [fld(this, f_saveMotionRectanglesAsImagesWorker)])),
        do(send(fld(this, f_motionRectanglesWorker), jm_addListenerInterface, [fld(this, f_moveMouseToFirstMotionRectanglesResultsWorker)])),
        do(send(fld(this, f_imageComparisonWorker), jm_addListenerInterface, [fld(this, f_changedPixelsImageComparisonResultsWorker)])),
        do(send(fld(this, f_imageComparisonWorker), jm_addListenerInterface, [fld(this, f_motionRectanglesWorker)])),
        do(send(fld(this, f_captureWorker), jm_addListenerInterface, [fld(this, f_imageComparisonWorker)]))]).

