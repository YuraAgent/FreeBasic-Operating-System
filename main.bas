rem https://github.com/YuraAgent/FreeBasic-Operating-System/releases
rem This is a December update of FbOs!
dim as integer logfile=freefile
#define CPU_SPEED 15
width 40, 10
#if (CPU_SPEED >= 300)
 print "WARNING: High gate!"
#endif
dim as long memory_cash = 200
print "Cpu:" & CPU_SPEED
print "Memmory:" & memory_cash
if memory_cash > 8000 then
        print "High memmory!"
end if
windowtitle "FreeBasicOS V0.4.1_Alpha"
#include "sys\Cursor\Cursor.bas"
#include "GUI.bas"
#include "fbgfx.bi"

using FB
const WindowInactive = 11
const WindowActive = 1
dim as integer cpr_or_memmory = CPU_SPEED or memory_cash
Const wx = 640
const hy = 480
dim as integer usr_entryes
open "User\Root\log.txt" for binary access write as #logfile
        put #logfile,, "Date and time:" & time & date
        put #logfile,, "Vissiting:" & usr_entryes
        put #logfile,, "Warning:" & cpr_or_memmory
close #logfile

screenres wx, hy

Type ButtonTrigger
    ButtonX as ushort
    ButtonY as ushort
end type
Type MouseTrigger
        mouse_position_x as integer
        mouse_position_y as integer
        mouse_position_LButton as integer
end type
dim bt1 as ButtonTrigger 
bt1.ButtonX = 1
bt1.ButtonY = 1

dim bt2 as ButtonTrigger
bt2.ButtonX = 48
bt2.ButtonY = 1

dim clkbt as ButtonTrigger
clkbt.ButtonX = 73
clkbt.ButtonY = 2

dim bt3 as ButtonTrigger
bt3.ButtonX = 98
bt3.ButtonY = 1

dim SHt_Button_ok as ButtonTrigger
SHt_Button_ok.ButtonX = 263
SHt_Button_ok.ButtonY = 264

dim SHt_Button_Cancel as ButtonTrigger
SHt_Button_Cancel.ButtonX = 343
SHt_Button_Cancel.ButtonY = 264

dim tg_button_selector as ButtonTrigger
tg_button_selector.ButtonX = 8
tg_button_selector.ButtonY = 52
Setmouse 310,245, 0
dim Default as MouseTrigger
dim as integer tag_active,shutdown_arive
dim as integer FolderX, FolderY
do
    screenlock
    cls
    dim as integer x,y,last_mb = 0
    Desktop_color()
    getmouse (Default.mouse_position_x, Default.mouse_position_y,,Default.mouse_position_LButton)
    usr_entryes = +1
    'Setup main system
    Storage(FolderX,FolderY)
    Panel()
    'Setup panel and choise-box
    if last_mb = 0 then
        if Default.mouse_position_LButton and 1 then
            if Default.mouse_position_x <= bt1.ButtonX + 46 and Default.mouse_position_x >= bt1.ButtonX and Default.mouse_position_y <= bt1.ButtonY + 15 and Default.mouse_position_y >= bt1.ButtonY then
                Button_tag(bt1.ButtonX, bt1.ButtonY)
                tag_active = 1
            elseif not Default.mouse_position_x <= bt1.ButtonX + 46 and Default.mouse_position_x >= bt1.ButtonX and Default.mouse_position_y <= bt1.ButtonY + 15 and Default.mouse_position_y >= bt1.ButtonY then
                last_mb = 0
            end if
        end if
    end if
    if Default.mouse_position_x <= bt2.ButtonX + 49 and Default.mouse_position_x >= bt2.ButtonX and _
        Default.mouse_position_y <= bt2.ButtonY + 15 and Default.mouse_position_y >= bt2.ButtonY then
        if Default.mouse_position_LButton and 1 then
            Button_tag2(bt2.ButtonX, bt2.ButtonY)
        end if
        last_mb = not last_mb
    end if
    if Default.mouse_position_x <= bt3.Buttonx + 52 and Default.mouse_position_x >= bt3.ButtonX and _
        Default.mouse_position_y <= bt3.ButtonY + 15 and Default.mouse_position_y >= bt3.ButtonY then
        if Default.mouse_position_LButton and 1 then
            Button_tag3(bt3.ButtonX, Bt3.ButtonY)
        end if
        last_mb = not last_mb
    end if
    if tag_active then
                    Tag_list_content(0,7)
                            if Default.mouse_position_LButton and 1 then
                                if Default.mouse_position_x <= tg_button_selector.ButtonX + 75 and Default.mouse_position_x >= tg_button_selector.ButtonX and Default.mouse_position_y <= tg_button_selector.ButtonY + 48 and Default.mouse_position_y >= tg_button_selector.ButtonY then
                                    Tag_selector(tg_button_selector.ButtonX, tg_button_selector.ButtonY)
                                        tag_active = 0
                                        shutdown_arive = 1
                                elseif not Default.mouse_position_x <= tg_button_selector.ButtonX + 75 and Default.mouse_position_x >= tg_button_selector.ButtonX and Default.mouse_position_y <= tg_button_selector.ButtonY + 48 and Default.mouse_position_y >= tg_button_selector.ButtonY then
                                    tag_active = 0
                                end if
                        end if
                    last_mb = not last_mb
                    Tag_text_content()
                    end if
    if shutdown_arive then
        ContentsForTheShutDown()
        if last_mb = 0 then
            if Default.mouse_position_LButton and 1 then
                if Default.mouse_position_x <= SHt_Button_ok.ButtonX + 53 and Default.mouse_position_x >= SHt_Button_ok.ButtonX and Default.mouse_position_y <= SHt_Button_ok.ButtonY + 16 and Default.mouse_position_y >= SHt_Button_ok.ButtonY then
                    ButtonSHT_tag(SHt_Button_ok.ButtonX, SHt_Button_ok.ButtonY)
                    exit do
                elseif not Default.mouse_position_x <= SHt_Button_ok.ButtonX + 53 and Default.mouse_position_x >= SHt_Button_ok.ButtonX and Default.mouse_position_y <= SHt_Button_ok.ButtonY + 16 and Default.mouse_position_y >= SHt_Button_ok.ButtonY then
                last_mb = 0
                end if
                if Default.mouse_position_x <= SHt_Button_Cancel.ButtonX + 53 and Default.mouse_position_x >= SHt_Button_Cancel.ButtonX and Default.mouse_position_y <= SHt_Button_Cancel.ButtonY + 16 and Default.mouse_position_y >= SHt_Button_Cancel.ButtonY then
                        ButtonSHT_tag(SHt_Button_Cancel.ButtonX, SHt_Button_Cancel.ButtonY)
                        shutdown_arive = 0
                        memory_cash = -1
                elseif not Default.mouse_position_x <= SHt_Button_Cancel.ButtonX + 53 and Default.mouse_position_x >= SHt_Button_Cancel.ButtonX and Default.mouse_position_y <= SHt_Button_Cancel.ButtonY + 16 and Default.mouse_position_y >= SHt_Button_Cancel.ButtonY then
                        last_mb = 0
                end if
                last_mb = not last_mb
                end if
        end if
        Button_Action()
    end if
'    if last_mb = 0 then
'            if Default.mouse_position_LButton and 1 then
'                    
'                    Default.mouse_position_x = FolderX
'                    Default.mouse_position_y = FolderY
'                    
'                    FolderX = 0
'                    FolderY = 0
'                    
'            end if
'    end if
    line(48,0)-(48,16),16
    line(98,0)-(98,16),16
    line(150,0)-(150,16),16
    
    Digital_Clock()
    Button(x,y)'Set current name Button
    
    Mouse(Default.mouse_position_x,Default.mouse_position_y)'setup mouse
    
    screenunlock
    sleep CPU_SPEED
loop