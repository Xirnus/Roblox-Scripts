#Requires AutoHotkey v2.0

#Include patterns.ahk
#Include mainfunctions.ahk


goToEvent(){
    ToolTip("Waiting for lobby...")
    while !checkImage(lobby, 736, 166, 788, 220){
        ToolTip("Lobby Not found", 100, 100)
        Sleep(500)
    }

    if checkImage(xButtonMatchMaking){
        Sleep(500)
        BetterClick(585, 190)
    }
    while true{
        Sleep(1000)
        BetterClick(767, 475)
        Sleep(300)
        BetterClick(492, 333)
        Sleep(300)
        Send("{a down}")
        Sleep(3500)
        Send("{a up}")
        Sleep(1000)
        Send("{w down}")
        Sleep(4500)
        Send("{w up}")
        ToolTip("")
        if (checkImage(matchFind, 238, 245, 316, 292)){
            ToolTip("Matchmaking found", 100, 100)
            break
        }
    }
}

goToStory(){
    ToolTip("Waiting for lobby...")
    while !checkImage(lobby, 736, 166, 788, 220){
        ToolTip("Lobby Not found", 100, 100)
        Sleep(500)
    }
    while true{
        Sleep(5000)
        BetterClick(767, 475)
        Sleep(300)
        BetterClick(492, 333)
        Sleep(300)
        BetterClick(412, 340)
        Sleep(300)
        Send("{d down}")
        Sleep(2000)
        Send("{d up}")
        Sleep(500)
        Send("{w down}")
        Sleep(3000)
        Send("{w up}")
        ToolTip("")
        BetterClick(785, 326)
        Sleep(300)
        Send "{WheelDown 20}"
        Sleep(300)
        BetterClick(700, 420)
        Sleep(300)
        BetterClick(285, 237)
        Sleep(300)
        BetterClick(400, 440)
        Sleep(300)
        BetterClick(335, 325)
        Sleep(300)
        BetterClick(400, 470)
        Sleep(5000)
        break
    }
}

goToPortal(){
    skipTierPortals:=[t8Portal, t9Portal, t12Portal]
    X := 0
    Y := 0
    portalName := MyGui["PortalName"].Value
    BetterClick(40, 300)
    Sleep(500)
    BetterClick(530, 230)
    Sleep(500)
    BetterClick(513, 183)
    Sleep(500)
    Send(portalName)
    Sleep(1000)
    for (portal in skipTierPortals){
        if (!FindText(&X, &Y, 0, 0, 809, 627, 0, 0, portal)){
            BetterClick(x,y)
            Sleep(2000)
            if (FindText(&X, &Y, 0, 0, 809, 627, 0, 0, useBtnPortals)){
                CoordMode("Mouse", "Client")
                Sleep(500)
                BetterClick(x,y-30)
            }
        }
    }
    Sleep(500)
    BetterClick(250, 355)
    Sleep(500)
    BetterClick(408, 470)
    Sleep(500)
}

nextPortal(){
    skipTierPortals:=[t8Portal, t9Portal, t12Portal]
    X := 0
    Y := 0
    portalName := MyGui["PortalName"].Value
    BetterClick(323, 399)
    Loop 5{
        BetterClick(100,100)
    }
    Sleep(500)
    Send("f")
    Sleep(500)
    BetterClick(486, 121)
    Sleep(500)
    BetterClick(470, 186)
    Sleep(500)
    Send(portalName)
    Sleep(2000)
    for (portal in skipTierPortals){
        if (!FindText(&X, &Y, 0, 0, 809, 627, 0, 0, portal)){
            ToolTip("Portal Found")
            CoordMode("Mouse", "Client")
            BetterClick(x,y)
            Sleep(2000)
            ToolTip("")
            if (FindText(&X, &Y, 0, 0, 809, 627, 0, 0, selectPortal)){
                CoordMode("Mouse", "Client")
                Sleep(500)
                BetterClick(x,y-30)
            }
        }
    }
}
findMatch(){
    while true{
        BetterClick(467, 323)
        Sleep(800)
        try {
            text := OCR(237, 290, 341, 49)
            text := RegExReplace(String(text), "[^0-9]")

            ToolTip("Detected text:`n`n" text, 100, 100)
            BetterClick(399, 341)
            Sleep(300)
            TypeNumberCaptcha(text)
            Sleep(300)
            BetterClick(316, 389)
        } catch Error as err {
            ToolTip("OCR error:`n" err.Message, 100, 100)
        }

        Sleep(20000)

        if (checkImage(lobby, 736, 166, 788, 220)){
            return true ; lobby is still found
        }
        return false ; left lobby
    }
}

runFinished(){
    while true{
        Sleep(300)
        BetterClick(320, 400)
        Sleep(300)
        Loop 5{
            BetterClick(100, 100)
        Sleep(300)
        }
        Sleep(300)
        BetterClick(310, 122)

        Sleep(10000)

        if (!checkImage(lobby, 736, 166, 788, 220)){
            return true ; lobby not found, retry
        }
        return false ; lobby found, restart loop
    }
}

returnToLobby(){
    Sleep(300)
    Send("f")
    Sleep(300)
    BetterClick(30, 575)
    Sleep(300)
    BetterClick(405, 211)
    Sleep(300)
    Send "{WheelDown 2}"
    Sleep(300)
    BetterClick(530, 279)
}
