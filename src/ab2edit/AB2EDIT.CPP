// ============================================================================
// AB2EDIT.CPP - Arrow Bridge ][ Offline Player Editor
//
// Standalone DOS utility for listing, inspecting, editing, and deleting
// character records in PLAYERS.ABR (with starting town lookup from TOWNS.ABR).
// Yields CPU time slices when running under OS/2, DESQview, or Windows.
// ============================================================================
#include <dos.h>
#include <stdlib.h>
#include <stdio.h>
#include <constrea.h>
#include <fstream.h>
#include <iomanip.h>

char *systems[39] = {"DOS","OS/2 DOS","DESQview","Windows Std","Windows 386Enh"};
int detected, host;
struct Version { int major, minor; } version[5];
constream screen, title, footer;

// Detect the active DOS multitasker (OS/2, DESQview, Windows) for idle yields.
int detect()
{
    union REGS r;
    detected = 0;
    host = 0;
    if (_osmajor < 10) {
        version[0].major = _osmajor;
        version[0].minor = _osminor;
        detected = detected | 1;
    } else {
        detected = detected | 2;
        version[1].major = _osmajor / 10;
        version[1].minor = _osminor;
    }
    r.x.ax = 0x4680;
    int86(0x2f, &r, &r);
    if (!r.x.ax) {
        version[3].major = 3;
        version[3].minor = 0;
        detected = detected | 8;
    } else {
        r.x.ax = 0x1600;
        int86(0x2f, &r, &r);
        switch (r.h.al) {
        case 0: case 1: case 0x80: case 0xff: break;
        default:
            detected = detected | 16;
            version[4].major = r.h.al;
            version[4].minor = r.h.ah;
            break;
        }
    }
    r.x.cx = 0x4445;
    r.x.dx = 0x5351;
    r.x.ax = 0x2b01;
    intdos(&r, &r);
    if (r.h.al != 255) {
        detected = detected | 4;
        version[2].major = r.h.bh;
        version[2].minor = r.h.bl;
    }
    if (detected & 1) host = 0;
    if (detected & 8) host = 3;
    if (detected & 16) host = 4;
    if (detected & 4) host = 2;
    if (detected & 2) host = 1;
    return host - 1;
}

// Release the remainder of the current time slice to the host multitasker.
void idle()
{
    union REGS r;
    switch (host) {
    case 0: break;
    case 1: case 3: case 4:
        r.x.ax = 0x1680; int86(0x2f, &r, &r); break;
    case 2:
        r.x.ax = 0x1000; int86(0x15, &r, &r); break;
    }
}

// Display a status-line pause prompt and wait for a keypress.
void pauseEditor()
{
    footer.window(1,24,80,25);
    textbackground(0);
    footer.clrscr();
    textbackground(5);
    textcolor(15);
    footer << "[Pause]";
    while (!kbhit()) idle();
    if (!getch()) getch();
}

// On-disk character record layout in PLAYERS.ABR (932 bytes per record,
// stored on 1000-byte stride boundaries).
struct Player {
    char owner[30], reserved1[28];
    int x,y,shipX,shipY,insideX,insideY,unused,minutes,turns;
    char reserved2[10];
    int location;
    char reserved3[112], name[18], reserved4[418];
    int keys;
    char reserved5[294];
};
struct Town { char name[31], flags, spare[2], x[3], y[3], rest[2]; };

// Display the current player's BBS owner name and character name.
void show(Player p)
{
    int i;
    textcolor(15);
    screen << "Owner......: ";
    textbackground(1);
    for (i=0;i<30;i++) screen << p.owner[i];
    screen << endl;
    textbackground(0);
    textcolor(15);
    screen << "Character..: ";
    textbackground(4);
    for (i=0;i<17;i++) screen << p.name[i];
    textbackground(0);
    textcolor(7);
    screen << endl;
}

// Relocate the player to the starting town flagged in TOWNS.ABR.
void moveToTown(Player &p)
{
    int i,a,b,c;
    fstream file;
    Town town;
    file.open("towns.abr",ios::in|ios::binary|ios::nocreate);
    if (file.fail()) { cerr << "Error: File 'TOWNS.ABR' could not be opened" << endl; exit(1); }
    for (i=0;i<99;i++) {
        file.read((char *)&town,sizeof town);
        if (town.flags & 1) i=99;
    }
    file.close();
    a=(town.x[0]-48)*100; b=(town.x[1]-48)*10; c=town.x[2]-48;
    p.x=a+b+c;
    a=(town.y[0]-48)*100; b=(town.y[1]-48)*10; c=town.y[2]-48;
    p.y=a+b+c;
    screen << endl;
    p.location=0;
    textcolor(14);
    screen << "Player Successfully moved to " << p.x << ", " << p.y << " - ";
    for (i=0;i<31;i++) screen << town.name[i];
    screen << endl;
    pauseEditor();
}

// Grant 9999 turns to the selected player.
void turns(Player &p)
{
    screen << endl;
    p.turns=9999;
    textcolor(14);
    screen << "Player Given 9999 turns" << endl;
    pauseEditor();
}
// Grant 199 minutes of daily play time to the selected player.
void minutes(Player &p)
{
    screen << endl;
    p.minutes=199;
    textcolor(14);
    screen << "Player Given 199 minutes" << endl;
    pauseEditor();
}
// Increment the player's key count by one.
void key(Player &p)
{
    screen << endl;
    p.keys++;
    textcolor(14);
    screen << "Player Given an extra key" << endl;
    pauseEditor();
}
// Teleport the player aboard their frigate if one is recorded.
void frigate(Player &p)
{
    screen << endl;
    if (p.shipX>0 && p.shipY>0) {
        p.x=p.shipX; p.y=p.shipY; p.location=2;
        textcolor(14); screen << "Player Successfully moved to Frigate" << endl; pauseEditor();
    } else {
        textcolor(140); screen << "Error: Player has no Frigate on record" << endl; pauseEditor();
    }
}

// Prompt for a new 30-character BBS owner name (ESC cancels, CR pads spaces).
void owner(Player &p)
{
    int i;
    char buf[30];
    screen << endl << "Enter new owner name: ";
    for (unsigned char n=0;n<30;n++) {
        while (!kbhit()) idle();
        buf[n]=getch();
        switch (buf[n]) {
        case 27: for (n=0;n<30;n++) buf[n]=p.owner[n]; break;
        case 13: for (;n<30;n++) buf[n]=' '; break;
        case 8: screen << buf[n] << " " << buf[n]; n--; n--; break;
        case 0: getch(); n--; break;
        default: screen << buf[n];
        }
    }
    screen << endl;
    for (i=0;i<30;i++) {
        if (buf[i]==0) {
            for (int j=i;j<30;j++) p.owner[j]=20; // (sic) decimal 20 instead of 0x20 space
            i=30;
        } else p.owner[i]=buf[i];
    }
}

// Nudge the player one map square in the chosen cardinal direction.
void moveOne(Player &p)
{
    char ch;
    screen << "Direction (NSEW) -> ";
    while (!kbhit()) idle();
    ch=getch();
    textcolor(7);
    screen << ch << endl;
    textcolor(14);
    screen << "Player Moved 1 square to the ";
    switch(ch) {
    case 0: getch(); break;
    case 'W': case 'w':
        screen << "West";
        switch(p.location) {
        case 1: p.insideX++; break;
        case 2: p.shipX++;
        case 0: p.x++; break;
        default: screen << "Error: unknown user status" << endl;
        }
        break;
    case 'E': case 'e':
        screen << "East";
        switch(p.location) {
        case 1: p.insideX--; break;
        case 2: p.shipX--;
        case 0: p.x--; break;
        default: screen << "Error: unknown user status" << endl;
        }
        break;
    case 'N': case 'n':
        screen << "North";
        switch(p.location) {
        case 1: p.insideY--; break;
        case 2: p.shipY--;
        case 0: p.y--; break;
        default: screen << "Error: unknown user status" << endl;
        }
        break;
    case 'S': case 's':
        screen << "South";
        switch(p.location) {
        case 1: p.insideY++; break;
        case 2: p.shipY++;
        case 0: p.y++; break;
        default: screen << "Error: unknown user status" << endl;
        }
        break;
    default: screen << endl << "Error: Invalid key hit" << endl;
    }
    screen << endl;
    pauseEditor();
}

// Prompt for a player slot and run the interactive player-editing menu.
int edit(fstream &file,long size,long count)
{
    textbackground(0); title.clrscr(); textbackground(4); title << "Arrowbridge ][ Player Editor - Edit Player";
    int number=0;
    unsigned char done=0;
    long pos=0;
    char input[6], confirm, ch;
    Player p;
    screen.clrscr();
    do {
        textcolor(7); screen << endl << "Enter player number to edit: ";
        gets(input); number=atol(input); screen << endl;
        if (!number) return 2;
        if (number>count) { number=0; textcolor(140); screen << "No such player" << endl; }
    } while (!number);
    pos=number*1000-1000;
    if (pos>=size) { cerr << "Error: Tried to seek past end of file"; exit(2); }
    file.seekg(pos); file.read((char *)&p,sizeof p);
    show(p); textcolor(7); screen << endl << "Edit this user? (Y/n) ";
    while (!kbhit()) idle();
    confirm=getch(); screen << confirm << endl;
    switch (confirm) {
    case 'Y': case 'y': break;
    case 0: getch(); break;
    case 'N': case 'n': default: return 0;
    }
    do {
        screen.clrscr(); screen << endl; show(p);
        screen << endl << "[M] Move player to Starting Town" << endl << "[F] Move player to their Frigate" << endl << "[O] Owner name change"
               << endl << "[G] Give player 9999 Turns" << endl << "[T] Give player 199 Minutes" << endl << "[K] Give player an extra key"
               << endl << "[D] Move player 1 map square" << endl << endl;
        textcolor(11); screen << "[S]ave & Exit" << endl << "[Q]uit (no save)" << endl << endl;
        textcolor(10); screen << "Choice: ";
        while (!kbhit()) idle();
        ch=getch(); textcolor(7); screen << ch << endl;
        switch (ch) {
        case 'M': case 'm': moveToTown(p); break;
        case 'F': case 'f': frigate(p); break;
        case 'G': case 'g': turns(p); break;
        case 'T': case 't': minutes(p); break;
        case 'K': case 'k': key(p); break;
        case 'O': case 'o': owner(p); break;
        case 'D': case 'd': moveOne(p); break;
        case 'S': case 's':
            screen << endl << "Saving..." << endl;
            file.seekg(pos); file.write((char *)&p,sizeof p);
            done=1; break;
        case 0: getch(); break;
        case 'Q': case 'q': default: done=1;
        }
    } while (!done);
    return 0;
}

// Prompt for a player slot and mark the record deleted ('#') after confirmation.
int removePlayer(fstream &file,long size,int count)
{
    textbackground(0); title.clrscr(); textbackground(4); title << "Arrowbridge ][ Player Editor - Delete Player";
    int number=0,i;
    unsigned char done=0;
    long pos=0;
    char confirm,ch,input[6];
    Player p;
    screen.clrscr();
    do {
        textcolor(7); screen << endl << "Enter player number to delete: ";
        gets(input); number=atol(input); screen << endl;
        if (!number) return 2;
        if (number>count) { number=0; textcolor(140); screen << "No such player" << endl; }
    } while (!number);
    pos=number*1000-1000;
    if (pos>=size) { cerr << "Error: Tried to seek past end of file"; exit(3); }
    file.seekg(pos); file.read((char *)&p,sizeof p);
    show(p); textcolor(7); screen << endl << "Delete this user? (Y/n) ";
    while (!kbhit()) idle();
    confirm=getch(); screen << confirm << endl;
    switch (confirm) {
    case 'Y': case 'y': break;
    case 'N': case 'n': default: return 0;
    }
    do {
        screen.clrscr(); screen << endl; show(p);
        screen << endl << "Are you sure? (y/n)" << endl << endl;
        textcolor(10); screen << "Choice: ";
        while (!kbhit()) idle();
        ch=getch(); textcolor(7); screen << ch << endl;
        switch (ch) {
        case 'N': case 'n': screen << endl << "Aborting Delete..." << endl; done=1; break;
        case 'Y': case 'y':
            screen << endl << "Deleting..." << endl;
            p.x=0; p.y=0; p.name[0]='#';
            for (i=1;i<18;i++) p.name[i]=' ';
            file.seekg(pos); file.write((char *)&p,sizeof p);
            done=1; break;
        case 0: getch();
        }
    } while (!done);
    return 0;
}

// Display a paginated table of all active players in PLAYERS.ABR.
void listPlayers(fstream &file, long size)
{
    textbackground(0); title.clrscr(); textbackground(4); title << "Arrowbridge ][ Player Editor - User list";
    int i,lines=0,number=1;
    long pos=0;
    Player p;
    textbackground(0); screen.clrscr();
    textcolor(15); screen << "Number    Username                           Character" << endl;
    textcolor(10); screen << "-------------------------------------------------------------" << endl;
    while (!file.eof() && pos<size) {
        file.seekg(pos); file.read((char *)&p,sizeof p); pos=file.tellg()+68;
        if (p.name[0]!='#') {
            textcolor(7); screen << setw(3) << number << "      ";
            textcolor(14);
            for (i=0;i<30;i++) screen << p.owner[i];
            screen << "     ";
            textcolor(13);
            for (i=0;i<17;i++) screen << p.name[i];
            screen << endl;
            lines++;
        }
        if (lines>18) {
            textcolor(10); screen << "-------------------------------------------------------------" << endl; pauseEditor();
            textbackground(0); screen.clrscr();
            textcolor(15); screen << "Number    Username                           Character" << endl;
            textcolor(10); screen << "-------------------------------------------------------------" << endl; lines=0;
        }
        number++;
    }
    textcolor(10); screen << "-------------------------------------------------------------" << endl; pauseEditor();
}

// Open PLAYERS.ABR read/write and compute file size and record count.
void openPlayers(fstream *file,long &size,int &count)
{
    file->open("players.abr",ios::in|ios::out|ios::binary|ios::nocreate);
    if (((ios *)file)->fail()) { cerr << "Error: File 'PLAYERS.ABR' could not be opened" << endl; exit(1); }
    file->seekg(0,ios::end); size=file->tellg();
    count=(size-932)/1000+1;
}

int main()
{
    detect();
    fstream file;
    long size;
    int count;
    unsigned char done=0;
    char ch;
    title.window(1,1,80,2); textbackground(0); title.clrscr();
    screen.window(1,2,80,25); textbackground(0); screen.clrscr();
    openPlayers(&file,size,count);
    do {
        textbackground(0); title.clrscr(); textbackground(4); textcolor(15);
        title << "Arrowbridge ][ Player Editor v" << 1.03 << " running under " << systems[host] << " v"
              << version[host].major << "." << version[host].minor << endl;
        screen.clrscr(); textcolor(7);
        screen << endl << "[L]ist Players" << endl << "[E]dit Player" << endl << "[D]elete Player" << endl << "[Q]uit" << endl << endl;
        textcolor(10); screen << "Choice: "; textcolor(7);
        while (!kbhit()) idle();
        ch=getch(); screen << ch << endl;
        switch(ch) {
        case 0: getch(); break;
        case 'L': case 'l': listPlayers(file,size); break;
        case 'Q': case 'q': done=1; break;
        case 'E': case 'e': if (edit(file,size,count)==2) return 2; break;
        case 'D': case 'd': if (removePlayer(file,size,count)==1) return 3; break;
        }
    } while (!done);
    file.close(); textcolor(7); screen << "Exiting" << endl;
    return 0;
}
