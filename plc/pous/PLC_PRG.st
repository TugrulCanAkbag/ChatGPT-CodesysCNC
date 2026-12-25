PROGRAM PLC_PRG
VAR
    fbPreview : FB_CncPreview;
    xStep : BOOL;
    xReset : BOOL;
END_VAR

(* square.nc örneğindeki dört doğru parçası ve M30. *)
fbPreview(xStep := xStep, xReset := xReset, uiBlockCount := 5);
END_PROGRAM
