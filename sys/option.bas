rem Create a settings window
screenres 640, 480
const WindowActive=1
sub DrawAsettingsWindow(active_color as integer)
    draw "BM 240,150"
    draw "C15"
    draw "R170 D200 L170 U200"
    draw "BM +1,1"
    draw "P8,15"
    draw string(244,154),"Settings",15
end sub
Sub Arrow_Left()
    draw "BM 307,200"
    draw "c22"
    draw "r12 d12 l12 u12"
    draw "BM +1,1"
    draw "P 7,22"
    draw "BM 314,203"
    draw "c0"
    draw "g3 f3"
end sub
Sub Arrow_Right()
    
    draw "BM 363,200"
    draw "c22"
    draw "r12 d12 l12 u12"
    draw "BM +1,1"
    draw "P 7,22"
    draw "BM 368,203"
    draw "c0"
    draw "f3 g3"
    
end sub
DrawAsettingsWindow(WindowActive)
sub Factorial()
        draw "BM " & (240) & "," & (150):draw "C15":draw "R170 D13 L170 U13":draw "BM +1,1":draw "P 1,15"
        draw "BM " & (398) & "," & (151):draw "C15":draw "R12 D12 L12 U12":draw "BM +1,1":draw "P 4,15"
        draw "BM " & (398) & "," & (151):draw "C15":draw "F6 G6"
        draw "BM " & (410) & "," & (151):draw "C15":draw "G6 F6"
        draw "BM " & (386) & "," & (151):draw "C15":draw "R12 D12 L12 U12":draw "BM +1,1":draw "P 3,15"
        draw "BM " & (389) & "," & (157):draw "C15":draw "R7 L7" 
end sub
Sub Button_Action()
        dim x as integer, y as integer
        draw "BM " & (x+352) & "," & (y+323):draw "C28":draw "R53 D16 L53 U16":draw "BM +1,1":draw "P 31,28"
        draw "BM " & (x+352) & "," & (y+300):draw "C28":draw "R53 D16 L53 U16":draw "BM +1,1":draw "P 31,28"
        draw string(x + 356, y + 328),"Cancel",16
        draw string(x + 372, y + 304.5),"Ok",16
end sub
Sub Parametrs()
        draw string(254,203),"Volume   " & 100 & "%",15
        draw string(254,230),"Display: " & 640 & "x" & 480,15
        draw string(254,260),"Mode " & 8 & "bit",15
        draw string(254,277),"System: FBOS",15
        draw string(254,287),"Version: v0.4.1",15
end sub
Factorial()
Button_Action()
Arrow_Left()
Arrow_Right()
Parametrs()
sleep