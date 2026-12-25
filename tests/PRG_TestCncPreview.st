PROGRAM PRG_TestCncPreview
VAR
    fbTest : FB_CncPreview;
    uiFailures : UINT;
    xFinished : BOOL;
END_VAR

(* Her çağrı aynı örneğe uygulanan bir giriş adımıdır. *)
IF NOT xFinished THEN
    fbTest(xStep := FALSE, xReset := FALSE, uiBlockCount := 2);
    IF (fbTest.uiCompleted <> 0) OR fbTest.xDone THEN
        uiFailures := uiFailures + 1;
    END_IF;

    fbTest(xStep := TRUE, xReset := FALSE, uiBlockCount := 2);
    fbTest(xStep := TRUE, xReset := FALSE, uiBlockCount := 2);
    IF (fbTest.uiCompleted <> 1) OR fbTest.xDone THEN
        uiFailures := uiFailures + 1;
    END_IF;

    fbTest(xStep := FALSE, xReset := FALSE, uiBlockCount := 2);
    fbTest(xStep := TRUE, xReset := FALSE, uiBlockCount := 2);
    IF (fbTest.uiCompleted <> 2) OR NOT fbTest.xDone THEN
        uiFailures := uiFailures + 1;
    END_IF;

    fbTest(xStep := FALSE, xReset := FALSE, uiBlockCount := 2);
    fbTest(xStep := TRUE, xReset := FALSE, uiBlockCount := 2);
    IF (fbTest.uiCompleted <> 2) OR NOT fbTest.xDone THEN
        uiFailures := uiFailures + 1;
    END_IF;

    fbTest(xStep := FALSE, xReset := FALSE, uiBlockCount := 2);
    fbTest(xStep := FALSE, xReset := FALSE, uiBlockCount := 1);
    IF (fbTest.uiCompleted <> 1) OR NOT fbTest.xDone THEN
        uiFailures := uiFailures + 1;
    END_IF;

    fbTest(xStep := TRUE, xReset := TRUE, uiBlockCount := 2);
    fbTest(xStep := TRUE, xReset := FALSE, uiBlockCount := 2);
    IF (fbTest.uiCompleted <> 0) OR fbTest.xDone THEN
        uiFailures := uiFailures + 1;
    END_IF;

    fbTest(xStep := FALSE, xReset := FALSE, uiBlockCount := 0);
    fbTest(xStep := TRUE, xReset := FALSE, uiBlockCount := 0);
    IF (fbTest.uiCompleted <> 0) OR fbTest.xDone THEN
        uiFailures := uiFailures + 1;
    END_IF;

    xFinished := TRUE;
END_IF;
END_PROGRAM
