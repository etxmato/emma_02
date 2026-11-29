/*
 *******************************************************************
 *** This software is copyright 2008 by Marcel van Tongeren      ***
 *** You have permission to use, modify, copy, and distribute    ***
 *** this software so long as this copyright notice is retained. ***
 *** This software may not be used in commercial applications    ***
 *** without express written permission from the author.         ***
 *******************************************************************
*/

#include "wx/wxprec.h"

#ifdef __BORLANDC__
    #pragma hdrstop
#endif

#ifndef WX_PRECOMP
    #include "wx/wx.h"
#endif

#include "wx/platinfo.h"

#include "main.h"
#include "statusbar.h"
#include "pushbutton.h"

#include <stdio.h>      // TEMP-LOG (todo 12.24); remove with the TEMP-LOG lines

// TEMP-LOG (todo 12.24): bumped each time displayLeds() rebuilds the Cidelsa
// LED buttons. A press/release pair that spans two generations means the
// button was deleted and recreated while the press was still in flight.
static int cidelsaDebugGeneration = 0;

// Horizontal LED position: count pitches of (width + spacing), rounded to whole
// pixels. Spacing may be fractional (e.g. /Bar/ledSpacingDiag=4.5).
static int ledPitch(int count, int width, double spacing)
{
    return (int)(count*(width+spacing)+0.5);
}

EmmaStatusBar::EmmaStatusBar(wxWindow *parent)
: wxStatusBar(parent, wxID_ANY, 0)
{
    ledOffPointer = NULL;
    ledOnPointer = NULL;

#if defined(__WXMAC__)
    // wxStatusBarMac creates a transparent, non-opaque view, and since macOS 26
    // its OnPaint() no longer draws a background ("handled by the OS"). The view
    // then shows whatever the frame paints behind it, which is the video frames'
    // emulated screen colour (black) - so the bar stayed black in light mode.
    // The transparent style can't be changed afterwards and SetBackgroundColour()
    // is ignored for it, so on macOS 26 and later onPaint() paints the background,
    // separator and text itself and does not skip the event. On older macOS it
    // skips, so wxStatusBarMac::OnPaint() draws the bar exactly as before.
    // onSysColourChanged() refreshes the bar when the system appearance changes.
    // See bug_fix_macos_statusbar_black.md.
    Bind(wxEVT_PAINT, &EmmaStatusBar::onPaint, this);
    Bind(wxEVT_SYS_COLOUR_CHANGED, &EmmaStatusBar::onSysColourChanged, this);
#endif
}

#if defined(__WXMAC__)
void EmmaStatusBar::onPaint(wxPaintEvent& event)
{
    // Only macOS 26 and later need this: wxStatusBarMac no longer paints the bar
    // background there and uses a very light grey for the text. On older macOS
    // releases let wx paint the bar exactly as before.
    if (!wxPlatformInfo::Get().CheckOSVersion(26, 0))
    {
        event.Skip();
        return;
    }

    wxPaintDC dc(this);

    // Background: the transparent wx view would otherwise show the frame
    // background (the emulated screen colour, normally black).
    dc.SetBackground(wxBrush(wxSystemSettings::GetColour(wxSYS_COLOUR_FRAMEBK)));
    dc.Clear();

    // Separator line at the top of the bar.
    dc.SetPen(wxPen(wxSystemSettings::GetColour(wxSYS_COLOUR_3DSHADOW)));
    dc.DrawLine(0, 0, GetSize().x, 0);

    // Text: wxStatusBarMac would use its own light grey (#808080 light /
    // #9B9F9F dark) and ignores the window foreground colour, so draw the
    // fields ourselves with the normal window text colour. DrawField() still
    // does the pane layout, ellipsizing and clipping.
    dc.SetTextForeground(wxSystemSettings::GetColour(wxSYS_COLOUR_WINDOWTEXT));
    dc.SetBackgroundMode(wxBRUSHSTYLE_TRANSPARENT);

    const int textHeight = dc.GetCharHeight();
    for (int field = 0; field < GetFieldsCount(); field++)
        DrawField(dc, field, textHeight);
}

void EmmaStatusBar::onSysColourChanged(wxSysColourChangedEvent& event)
{
    // Repaint with the colours of the new appearance, then let the base class
    // (wxStatusBarMac::InitColours) refresh its cached text/separator colours.
    Refresh();
    event.Skip();
}
#endif

EmmaStatusBar::~EmmaStatusBar()
{
    delete ledOffPointer;
    delete ledOnPointer;
    // deleteBitmaps() is NOT called here: it deletes the LED bitmap buttons, which
    // are child windows of the statusbar. A window that still owns children must
    // not have them destroyed by hand while it is being destroyed itself - wx
    // destroys them from its own child list (and drops already-deleted children),
    // and doing both corrupts the GDI refcounts, which surfaced as
    // "assert m_count > 0 failed in DecRef(): invalid ref data count" in
    // wxFontBase::~wxFontBase via wxStockGDI::DeleteAll() on exit.
    // Each derived class calls deleteBitmaps() from its own destructor instead,
    // while it is still fully constructed.
}

BEGIN_EVENT_TABLE(ComxStatusBar, wxStatusBar)
    EVT_COMMAND(1, wxEVT_ButtonDownEvent, ComxStatusBar::onStatusLed)
    EVT_COMMAND(3, wxEVT_ButtonDownEvent, ComxStatusBar::onStatusLed)
    EVT_COMMAND(5, wxEVT_ButtonDownEvent, ComxStatusBar::onStatusLed)
    EVT_COMMAND(7, wxEVT_ButtonDownEvent, ComxStatusBar::onStatusLed)
    EVT_COMMAND(0, wxEVT_ButtonDownEvent, ComxStatusBar::onSlotLed)
    EVT_COMMAND(2, wxEVT_ButtonDownEvent, ComxStatusBar::onSlotLed)
    EVT_COMMAND(4, wxEVT_ButtonDownEvent, ComxStatusBar::onSlotLed)
    EVT_COMMAND(6, wxEVT_ButtonDownEvent, ComxStatusBar::onSlotLed)
END_EVENT_TABLE()

ComxStatusBar::ComxStatusBar(wxWindow *parent)
: EmmaStatusBar(parent)
{
    ledOffPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/comxledoff.png", wxBITMAP_TYPE_PNG);
    ledOnPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/comxledon.png", wxBITMAP_TYPE_PNG);
    ledDisabledPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/comxleddisabled.png", wxBITMAP_TYPE_PNG);

    ledsDefined_ = false;
    statusLedUpdate_ = true;
    slotLedUpdate_ = true;

    // Y comes from /Bar/ledPosComxY (Windows default 9 is in the platform ini files).
    led_pos_y_ = p_Main->getBarLedPosComxY();
    ledPosX1_ = p_Main->getBarLedPosComxX1();
    ledPosX2_ = p_Main->getBarLedPosComxX2();
    ledSpacing_ = p_Main->getBarLedSpacingComx();

    offsetField_ = 1;

    ledOffsetX_ = ledPosX2_;
    lastLedPosX_ = -1;

    leaderString_ = p_Main->getBarLeaderComx();
    
    for (int i=0; i<5; i++)
        statusBarElementMeasure[i] = p_Main->getStatusBarElementMeasure(i);
}

ComxStatusBar::~ComxStatusBar()
{
    // Delete the LED child buttons here, while this object is still alive (see
    // the comment on EmmaStatusBar::~EmmaStatusBar). Doing it from the base
    // destructor left the child windows to be destroyed twice on exit.
    deleteBitmaps();
    delete ledDisabledPointer;
}

void ComxStatusBar::init(bool expansionConfiguration_defined)
{
    expansionConfiguration_defined_ = expansionConfiguration_defined;
    SetFieldsCount(5);
    displayLeds();
    displayText();
}

void ComxStatusBar::updateLedStatus(bool status, int card, int i)
{
    if (!statusLedUpdate_ && (i == 1))
        return;

    if (i == 0)
        ledStatus_[card] = status;

    if (!slotLedUpdate_ && (i == 0))
        return;

    if (status)
    {
#if wxCHECK_VERSION(2, 9, 0)
        ledBitmapPointers [card][i]->SetBitmap(*ledOnPointer);
#else
        ledBitmapPointers [card][i]->SetBitmapLabel(*ledOnPointer);
#endif
    }
    else
    {
#if wxCHECK_VERSION(2, 9, 0)
        ledBitmapPointers [card][i]->SetBitmap(*ledOffPointer);
#else
        ledBitmapPointers [card][i]->SetBitmapLabel(*ledOffPointer);
#endif
    }
}

void ComxStatusBar::displayText()
{
#if defined(__linux__)
    wxFont defaultFont(8, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_NORMAL);
    SetFont(defaultFont);
#endif
    wxRect rect;
    this->GetFieldRect (1, rect);
    if (expansionConfiguration_defined_)
    {
        if (rect.GetWidth() < statusBarElementMeasure[0])
            SetStatusText("EB", 0);
        else
        {
            if (rect.GetWidth() < statusBarElementMeasure[2])
                SetStatusText("E-Box", 0);
            else
                SetStatusText("Expansion Box", 0);
        }
    }
    else
    {
        if (rect.GetWidth() < statusBarElementMeasure[0])
            SetStatusText("EC", 0);
        else
        {
            if (rect.GetWidth() < statusBarElementMeasure[2])
                SetStatusText("E-Card", 0);
            else
                SetStatusText("Expansion Card", 0);
        }
    }
}

void ComxStatusBar::displayLeds()
{
    // The buttons are created once and only moved afterwards. The previous
    // version deleted and recreated these child windows on every call, and
    // displayLeds() is reached from reDrawBar() on every status-bar redraw.
    // Manually deleting child windows on GTK corrupts the GDI refcounts (see
    // the comment on ~EmmaStatusBar), which surfaces at shutdown as
    // "m_count > 0 failed in DecRef()" from wxStockGDI::DeleteAll().
    wxRect rect;
    int number = 0;
    this->GetFieldRect (1, rect);

    for (int card = 0; card < 4; card++)
    {
        for (int i = 0; i < 2; i++)
        {
            wxPoint position;
#if defined(__linux__) || defined(__WXMAC__)
            position = wxPoint(ledPitch(card+offsetField_, (int)rect.GetWidth(), ledSpacing_)+i*14+ledOffsetX_+(card*3), led_pos_y_);
#else
            position = wxPoint(ledPitch(card+offsetField_, rect.GetWidth(), ledSpacing_)+i*14+ledOffsetX_, led_pos_y_);
#endif
            if (!ledsDefined_)
            {
#if defined(__linux__) || defined(__WXMAC__)
                ledBitmapPointers [card][i] = new PushBitmapButton(this, number, *ledOffPointer,
                                         position, wxSize(-1, -1),
                                         wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
#endif
#if defined(__WXMSW__)
#if !defined(EMMA_LED_BITMAP_BUTTON_W28)
                ledBitmapPointers [card][i] = new PushButton(this, number, wxEmptyString,
                                         position, wxSize(LED_SIZE_X, LED_SIZE_Y),
                                         wxBORDER_NONE);
                ledBitmapPointers [card][i]->SetBitmap(*ledOffPointer);
#else
                ledBitmapPointers [card][i] = new PushBitmapButton(this, number, *ledOffPointer,
                                         position, wxSize(LED_SIZE_X, LED_SIZE_Y),
                                         wxBORDER_NONE);
#endif
#endif
                if (i == 1)
                {
                    if (statusLedUpdate_)
#if wxCHECK_VERSION(2, 9, 0)
                        ledBitmapPointers [card][i]->SetBitmap(*ledOffPointer);
#else
                        ledBitmapPointers [card][i]->SetBitmapLabel(*ledOffPointer);
#endif
                    else
#if wxCHECK_VERSION(2, 9, 0)
                        ledBitmapPointers [card][i]->SetBitmap(*ledDisabledPointer);
#else
                        ledBitmapPointers [card][i]->SetBitmapLabel(*ledDisabledPointer);
#endif
                }
                else
                {
                    ledStatus_[card] = false;
                    if (slotLedUpdate_)
#if wxCHECK_VERSION(2, 9, 0)
                        ledBitmapPointers [card][i]->SetBitmap(*ledOffPointer);
#else
                        ledBitmapPointers [card][i]->SetBitmapLabel(*ledOffPointer);
#endif
                    else
#if wxCHECK_VERSION(2, 9, 0)
                        ledBitmapPointers [card][i]->SetBitmap(*ledDisabledPointer);
#else
                        ledBitmapPointers [card][i]->SetBitmapLabel(*ledDisabledPointer);
#endif
                }
            }
            else
                ledBitmapPointers [card][i]->SetPosition(position);

            if (!p_Computer->isXmlSlotCardDefined(card))
                ledBitmapPointers[card][i]->Hide();
            else if ((!expansionConfiguration_defined_) && (card > 0))
                ledBitmapPointers[card][i]->Hide();
            else
                ledBitmapPointers[card][i]->Show();
            number++;
        }
    }
    ledsDefined_ = true;
}

void ComxStatusBar::deleteBitmaps()
{
    if (!ledsDefined_)  return;
    for (int card = 0; card < 4; card++)
    {
        for (int i = 0; i < 2; i++)
        {
            delete ledBitmapPointers [card][i];
        }
    }
    ledsDefined_ = false;
}

void ComxStatusBar::reDrawBar()
{
    displayText();
    updateStatusBarText();
    displayLeds();
}

void ComxStatusBar::onStatusLed(wxCommandEvent&WXUNUSED(event))
{
    statusLedUpdate_ = !statusLedUpdate_;
    p_Main->setStatusLedUpdate(statusLedUpdate_);
    if (statusLedUpdate_)
    {
        for (int slot = 0; slot < 4; slot++)
        {
#if wxCHECK_VERSION(2, 9, 0)
            ledBitmapPointers [slot][1]->SetBitmap(*ledOffPointer);
#else
            ledBitmapPointers [slot][1]->SetBitmapLabel(*ledOffPointer);
#endif
        }
    }
    else
    {
        for (int slot = 0; slot < 4; slot++)
        {
#if wxCHECK_VERSION(2, 9, 0)
            ledBitmapPointers [slot][1]->SetBitmap(*ledDisabledPointer);
#else
            ledBitmapPointers [slot][1]->SetBitmapLabel(*ledDisabledPointer);
#endif
        }

    }
}

void ComxStatusBar::onSlotLed(wxCommandEvent&WXUNUSED(event))
{
    slotLedUpdate_ = !slotLedUpdate_;
    p_Main->setSlotLedUpdate(slotLedUpdate_);
    if (slotLedUpdate_)
    {
        for (int slot = 0; slot < 4; slot++)
        {
            if (ledStatus_[slot])
            {
#if wxCHECK_VERSION(2, 9, 0)
                ledBitmapPointers [slot][0]->SetBitmap(*ledOnPointer);
#else
                ledBitmapPointers [slot][0]->SetBitmapLabel(*ledOnPointer);
#endif
            }
            else
            {
#if wxCHECK_VERSION(2, 9, 0)
                ledBitmapPointers [slot][0]->SetBitmap(*ledOffPointer);
#else
                ledBitmapPointers [slot][0]->SetBitmapLabel(*ledOffPointer);
#endif
            }
        }
    }
    else
    {
        for (int slot = 0; slot < 4; slot++)
        {
#if wxCHECK_VERSION(2, 9, 0)
            ledBitmapPointers [slot][0]->SetBitmap(*ledDisabledPointer);
#else
            ledBitmapPointers [slot][0]->SetBitmapLabel(*ledDisabledPointer);
#endif
        }

    }
}

void ComxStatusBar::updateStatusBarText()
{
    wxString buf;

    wxRect rect;
    this->GetFieldRect (1, rect);

#if defined(__linux__)
    wxFont defaultFont(8, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_NORMAL);
    SetFont(defaultFont);
#endif
#if defined(__WXMAC__)
    wxFont defaultFont(10, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_NORMAL);
    SetFont(defaultFont);
#endif 

    for (int slot = 0; slot < 4; slot++)
    {
        if (!((slot > 0) && !expansionConfiguration_defined_))
        {
            if (rect.GetWidth() < statusBarElementMeasure[1])
            {
                if (rect.GetWidth() < statusBarElementMeasure[0])
                {
                    if (lastLedPosX_ != ledPosX1_)
                    {
                        lastLedPosX_ = ledPosX1_;
                        ledOffsetX_ = ledPosX1_;
                        offsetField_ = 1;
                        displayLeds();
                    }
                    buf = "";
                }
                else
                {
                    if (lastLedPosX_ != ledPosX2_)
                    {
                        lastLedPosX_ = ledPosX2_;
                        ledOffsetX_ = ledPosX2_;
                        offsetField_ = 1;
                        displayLeds();
                    }
                    buf.Printf("%d:", slot+1);
                }
            }
            else
            {
                if (lastLedPosX_ != ledPosX2_)
                {
                    lastLedPosX_ = ledPosX2_;
                    ledOffsetX_ = ledPosX2_;
                    offsetField_ = 1;
                    displayLeds();
                }
                buf = getStatusBarTextXml(slot, rect);
            }
            SetStatusText(buf, slot+1);
        }
    }
}

wxString ComxStatusBar::getStatusBarTextXml(int slot, wxRect rect)
{
    wxString buf;
    int currentSlot;

    currentSlot = p_Computer->getSelectedSlot();
    p_Computer->setSelectedSlot(slot);
    
    if (p_Computer->getXmlSlotMemoryType(slot, 0) == RAM)
    {
        if (rect.GetWidth() < statusBarElementMeasure[3])
            buf.Printf(leaderString_ + "32K", slot+1);
        else
            buf.Printf(leaderString_ + "Ram 32K", slot+1);
    }
    else
    {
        switch(p_Computer->readMemDebug(0xC001))
        {
            case COMXFLOP:
                buf.Printf(leaderString_ + "FDC", slot+1);
            break;

            case COMXDIAG:
                buf.Printf(leaderString_ + "Diag", slot + 1);
            break;

            case PRINTER_PARALLEL:
                if (p_Computer->readMemDebug(0xC014) == 'P')
                {
                    if (rect.GetWidth() < statusBarElementMeasure[2])
                        buf.Printf(leaderString_ + "Pr", slot+1);
                    else
                        buf.Printf(leaderString_ + "Printer", slot+1);
                }
                if (p_Computer->readMemDebug(0xC014) == 'R')
                {
                    if (rect.GetWidth() < statusBarElementMeasure[2])
                        buf.Printf(leaderString_ + "232", slot+1);
                    else
                        buf.Printf(leaderString_ + "RS232", slot+1);
                }
            break;

            case COMXTHPRINTER:
                if (rect.GetWidth() < statusBarElementMeasure[2])
                    buf.Printf(leaderString_ + "T-P", slot+1);
                else
                    if (rect.GetWidth() < statusBarElementMeasure[4])
                        buf.Printf(leaderString_ + "Thermal", slot+1);
                    else
                        buf.Printf(leaderString_ + "Thermal Printer", slot+1);
            break;

            case COMX80COLUMN:
                if (rect.GetWidth() < statusBarElementMeasure[2])
                    buf.Printf(leaderString_ + "80", slot+1);
                else
                    if (rect.GetWidth() < statusBarElementMeasure[3])
                        buf.Printf(leaderString_ + "80 COL", slot+1);
                    else
                        buf.Printf(leaderString_ + "80 Column", slot+1);
            break;

            case COMXJOY:
                if (rect.GetWidth() < statusBarElementMeasure[2])
                    buf.Printf(leaderString_ + "Joy", slot+1);
                else
                    if (rect.GetWidth() < statusBarElementMeasure[4])
                        buf.Printf(leaderString_ + "JoyCard", slot+1);
                    else
                        buf.Printf(leaderString_ + "F&M JoyCard", slot+1);
            break;
            
            case COMXEPROMBOARD:
                if (rect.GetWidth() < statusBarElementMeasure[2])
                    buf.Printf(leaderString_ + "E-B", slot+1);
                else
                    if (rect.GetWidth() < statusBarElementMeasure[4])
                        buf.Printf(leaderString_ + "Eprom", slot+1);
                    else
                        buf.Printf(leaderString_ + "F&M Eprom Board", slot+1);
            break;

            case NETWORK:
                if (rect.GetWidth() < statusBarElementMeasure[2])
                    buf.Printf(leaderString_ + "NW", slot+1);
                else
                    buf.Printf(leaderString_ + "Network", slot+1);
            break;

            case COMXSUPERBOARD:
                if (rect.GetWidth() < statusBarElementMeasure[3])
                    buf.Printf(leaderString_ + "USB", slot+1);
                else
                    buf.Printf(leaderString_ + "USB Board", slot+1);
            break;
        }
    }
    p_Computer->setSelectedSlot(currentSlot);
    return buf;
}

BEGIN_EVENT_TABLE(CidelsaStatusBar, wxStatusBar)
    EVT_COMMAND(0, wxEVT_ButtonDownEvent, CidelsaStatusBar::onButtonPressA)
    EVT_COMMAND(0, wxEVT_ButtonUpEvent, CidelsaStatusBar::onButtonReleaseA)
    EVT_COMMAND(1, wxEVT_ButtonDownEvent, CidelsaStatusBar::onButtonPressB)
    EVT_COMMAND(1, wxEVT_ButtonUpEvent, CidelsaStatusBar::onButtonReleaseB)
    EVT_COMMAND(2, wxEVT_ButtonDownEvent, CidelsaStatusBar::onButtonPress1)
    EVT_COMMAND(2, wxEVT_ButtonUpEvent, CidelsaStatusBar::onButtonRelease1)
    EVT_COMMAND(3, wxEVT_ButtonDownEvent, CidelsaStatusBar::onButtonPress2)
    EVT_COMMAND(3, wxEVT_ButtonUpEvent, CidelsaStatusBar::onButtonRelease2)
    EVT_COMMAND(4, wxEVT_ButtonDownEvent, CidelsaStatusBar::onButtonPressFire)
    EVT_COMMAND(4, wxEVT_ButtonUpEvent, CidelsaStatusBar::onButtonReleaseFire)
END_EVENT_TABLE()

CidelsaStatusBar::CidelsaStatusBar(wxWindow *parent)
: EmmaStatusBar(parent)
{
    ledOffPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/comxledoff.png", wxBITMAP_TYPE_PNG);
    ledOnPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/comxledon.png", wxBITMAP_TYPE_PNG);

    ledsDefined_ = false;
    led_pos_y_ = p_Main->getBarLedPosCidelsaY();

    for (int i=0; i<5; i++)
        status_[i] = false;

    leaderString_ = p_Main->getBarLeaderCidelsa();
    statusBarElementMeasure0_ = p_Main->getStatusBarElementMeasure(0);
    statusBarElementMeasure1_ = p_Main->getStatusBarElementMeasure(1);
    ledSpacing_ = p_Main->getBarLedSpacingCidelsa();
}

CidelsaStatusBar::~CidelsaStatusBar()
{
    // See the comment on EmmaStatusBar::~EmmaStatusBar: the LED child buttons
    // must be deleted while this object is still fully constructed.
    deleteBitmaps();
}

void CidelsaStatusBar::onButtonPress1(wxCommandEvent&WXUNUSED(event))
{
    p_Computer->cidelsaStatusBarDown('1');
}

void CidelsaStatusBar::onButtonRelease1(wxCommandEvent&WXUNUSED(event))
{
    p_Computer->cidelsaStatusBarUp('1');
}

void CidelsaStatusBar::onButtonPress2(wxCommandEvent&WXUNUSED(event))
{
    p_Computer->cidelsaStatusBarDown('2');
}

void CidelsaStatusBar::onButtonRelease2(wxCommandEvent&WXUNUSED(event))
{
    p_Computer->cidelsaStatusBarUp('2');
}

void CidelsaStatusBar::onButtonPressA(wxCommandEvent&WXUNUSED(event))
{
    p_Computer->cidelsaStatusBarDown('A');
}

void CidelsaStatusBar::onButtonReleaseA(wxCommandEvent&WXUNUSED(event))
{
    p_Computer->cidelsaStatusBarUp('A');
}

void CidelsaStatusBar::onButtonPressB(wxCommandEvent&WXUNUSED(event))
{
    // TEMP-LOG (todo 12.24)
    fprintf(stderr, "TEMP-LOG ShuteB press bar=%p btn=%p gen=%d ledsDefined=%d p_Computer=%p\n",
            (void*)this, (void*)ledBitmapPointers[1], cidelsaDebugGeneration, (int)ledsDefined_, (void*)p_Computer);
    fflush(stderr);
    p_Computer->cidelsaStatusBarDown('B');
}

void CidelsaStatusBar::onButtonReleaseB(wxCommandEvent&WXUNUSED(event))
{
    // TEMP-LOG (todo 12.24)
    fprintf(stderr, "TEMP-LOG ShuteB release bar=%p btn=%p gen=%d ledsDefined=%d p_Computer=%p\n",
            (void*)this, (void*)ledBitmapPointers[1], cidelsaDebugGeneration, (int)ledsDefined_, (void*)p_Computer);
    fflush(stderr);
    p_Computer->cidelsaStatusBarUp('B');
}

void CidelsaStatusBar::onButtonPressFire(wxCommandEvent&WXUNUSED(event))
{
    p_Computer->cidelsaStatusBarDown(WXK_SPACE);
}

void CidelsaStatusBar::onButtonReleaseFire(wxCommandEvent&WXUNUSED(event))
{
    p_Computer->cidelsaStatusBarUp(WXK_SPACE);

}

void CidelsaStatusBar::init(bool WXUNUSED(expansionConfiguration_defined))
{
    SetFieldsCount(5);
    displayLeds();
    displayText();
}

void CidelsaStatusBar::configure(int ledOut)
{
    if (ledOut != -1)
    {
        wxString message;
        p_Main->message("Configuring Statusbar");
        message.Printf(" Output %d: led on/off\n", ledOut);
        p_Main->message(message);
        p_Computer->setOutType(ledOut, LED_CIDELSA_OUT);
    }
}

void CidelsaStatusBar::updateLedStatus(bool status, int number, int WXUNUSED(i))
{
    if (status)
    {
        if (!status_[number])
        {
#if wxCHECK_VERSION(2, 9, 0)
            ledBitmapPointers [number]->SetBitmap(*ledOnPointer);
#else
            ledBitmapPointers [number]->SetBitmapLabel(*ledOnPointer);
#endif
        }
    }
    else
    {
        if (status_[number])
        {
#if wxCHECK_VERSION(2, 9, 0)
            ledBitmapPointers [number]->SetBitmap(*ledOffPointer);
#else
            ledBitmapPointers [number]->SetBitmapLabel(*ledOffPointer);
#endif
        }
    }
    status_[number] = status;
}

void CidelsaStatusBar::displayText()
{
#if defined(__linux__)
    wxFont defaultFont(8, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_NORMAL);
    SetFont(defaultFont);
#endif
    wxRect rect;
    this->GetFieldRect (1, rect);

    if (rect.GetWidth() < statusBarElementMeasure0_)
    {
        SetStatusText("", 0);
        SetStatusText("", 1);
        SetStatusText("", 2);
        SetStatusText("", 3);
        SetStatusText("", 4);
    }
    else
    {
        if (rect.GetWidth() < statusBarElementMeasure1_)
        {
            SetStatusText(leaderString_ + "S A", 0);
            SetStatusText(leaderString_ + "S B", 1);
            SetStatusText(leaderString_ + "1 P", 2);
            SetStatusText(leaderString_ + "2 P", 3);
            SetStatusText(leaderString_ + "Fire", 4);
        }
        else
        {
            SetStatusText(leaderString_ + "Shute A", 0);
            SetStatusText(leaderString_ + "Shute B", 1);
            SetStatusText(leaderString_ + "1 Player", 2);
            SetStatusText(leaderString_ + "2 Players", 3);
            SetStatusText(leaderString_ + "Fire", 4);
        }
    }
}

void CidelsaStatusBar::displayLeds()
{
    deleteBitmaps();
    cidelsaDebugGeneration++;      // TEMP-LOG (todo 12.24)
    // TEMP-LOG (todo 12.24)
    fprintf(stderr, "TEMP-LOG displayLeds bar=%p gen=%d\n", (void*)this, cidelsaDebugGeneration);
    fflush(stderr);
    wxRect rect;
    this->GetFieldRect (1, rect);

    for (int number = 0; number < 5; number++)
    {
#if defined(__linux__)
        ledBitmapPointers [number] = new PushBitmapButton(this, number, *ledOnPointer,
                                     wxPoint(ledPitch(number, rect.GetWidth(), ledSpacing_)+3+number*3, led_pos_y_), wxSize(-1, -1),
                                     wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
#endif
#if defined(__WXMAC__)
        ledBitmapPointers [number] = new PushBitmapButton(this, number, *ledOnPointer,
                                                          wxPoint(ledPitch(number, rect.GetWidth(), ledSpacing_)+3+number*3, led_pos_y_), wxSize(-1, -1),
                                                          wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
#endif
#if defined(__WXMSW__)
        // Y comes from /Bar/ledPosCidelsaY; the fixed 9 here made the key dead on
        // Windows 2000 and XP (9 is still the Windows default when it is absent).
#if !defined(EMMA_LED_BITMAP_BUTTON_W28)
        ledBitmapPointers [number] = new PushButton(this, number, wxEmptyString,
                                     wxPoint(ledPitch(number, rect.GetWidth(), ledSpacing_)+3, led_pos_y_), wxSize(CIDELSA_LED_SIZE_X, CIDELSA_LED_SIZE_Y),
                                     wxBORDER_NONE);
#else
        ledBitmapPointers [number] = new PushBitmapButton(this, number, *ledOffPointer,
                                     wxPoint(ledPitch(number, rect.GetWidth(), ledSpacing_)+3, led_pos_y_), wxSize(CIDELSA_LED_SIZE_X, CIDELSA_LED_SIZE_Y),
                                     wxBORDER_NONE);
#endif
#endif
        if (status_[number])
#if wxCHECK_VERSION(2, 9, 0)
            ledBitmapPointers [number]->SetBitmap(*ledOnPointer);
#else
            ledBitmapPointers [number]->SetBitmapLabel(*ledOnPointer);
#endif
        else
#if wxCHECK_VERSION(2, 9, 0)
            ledBitmapPointers [number]->SetBitmap(*ledOffPointer);
#else
            ledBitmapPointers [number]->SetBitmapLabel(*ledOffPointer);
#endif
    }
    ledsDefined_ = true;
}

void CidelsaStatusBar::deleteBitmaps()
{
    if (!ledsDefined_)  return;
    // TEMP-LOG (todo 12.24)
    fprintf(stderr, "TEMP-LOG deleteBitmaps bar=%p gen=%d btn1=%p\n",
            (void*)this, cidelsaDebugGeneration, (void*)ledBitmapPointers[1]);
    fflush(stderr);
    for (int number = 0; number <5; number++)
    {
        delete ledBitmapPointers [number];
    }
    ledsDefined_ = false;
}

void CidelsaStatusBar::reDrawBar()
{
    // TEMP-LOG (todo 12.24)
    fprintf(stderr, "TEMP-LOG reDrawBar bar=%p gen=%d\n", (void*)this, cidelsaDebugGeneration);
    fflush(stderr);
    displayText();
    deleteBitmaps();
    displayLeds();
}

// X of diag LED `led`: led*(width+spacing)+2, rounded to whole pixels so a
// fractional /Bar/ledSpacingDiag (e.g. 4.5) lands on the nearest pixel.
static int diagLedX(int led, int width, double spacing)
{
    return ledPitch(led, width, spacing)+2;
}

DiagStatusBar::DiagStatusBar(wxWindow *parent)
: EmmaStatusBar (parent)
{
    wxString linuxExtension = "";
#if defined (__linux__)
    linuxExtension = "_linux";
#endif
    
    wxColour white(255, 0, 255);
    ledOffPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/diagledoff.png", wxBITMAP_TYPE_PNG);
    ledOnPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/diagledon.png", wxBITMAP_TYPE_PNG);
    maskOn = new wxMask(*ledOnPointer, white);
    maskOff = new wxMask(*ledOffPointer, white);
    ledOnPointer->SetMask(maskOn);
    ledOffPointer->SetMask(maskOff);
    ledsDefined_ = false;
    
    led_pos_y_ = p_Main->getBarLedPosDiagY();
    ledSpacingDiag_ = p_Main->getBarLedSpacingDiag();
    leaderString_ = p_Main->getBarLeaderDiag();
    statusBarElementMeasure0_ = p_Main->getStatusBarElementMeasure(0);
    statusBarElementMeasure1_ = p_Main->getStatusBarElementMeasure(1);
}

DiagStatusBar::~DiagStatusBar()
{
    // See the comment on EmmaStatusBar::~EmmaStatusBar: the LED child buttons
    // must be deleted while this object is still fully constructed.
    deleteBitmaps();
}

void DiagStatusBar::init(bool WXUNUSED(expansionConfiguration_defined))
{
    SetFieldsCount(NUMBER_OF_DIAG_LEDS);
    for (int i=0; i<NUMBER_OF_DIAG_LEDS; i++)
        ledStatus_[i] = false;
    displayLeds();
    displayText();
}

void DiagStatusBar::updateLedStatus(bool status, int led, int WXUNUSED(i))
{
    if (!ledsDefined_)
        return;
    
    if (status == ledStatus_[led])
        return;
    
    ledStatus_[led] = status;

    if (status)
    {
#if wxCHECK_VERSION(2, 9, 0)
        diagLedPointer [led]->SetBitmap(*ledOnPointer);
#else
        diagLedPointer [led]->SetBitmapLabel(*ledOnPointer);
#endif
    }
    else
    {
#if wxCHECK_VERSION(2, 9, 0)
        diagLedPointer [led]->SetBitmap(*ledOffPointer);
#else
        diagLedPointer [led]->SetBitmapLabel(*ledOffPointer);
#endif
    }
}

void DiagStatusBar::displayText()
{
#if defined(__linux__)
    wxFont defaultFont(8, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_NORMAL);
    SetFont(defaultFont);
#endif
    wxRect rect;
    this->GetFieldRect (1, rect);
    
    if (rect.GetWidth() < statusBarElementMeasure0_)
    {
        SetStatusText("", 0);
        SetStatusText("", 1);
        SetStatusText("", 2);
        SetStatusText("", 3);
        SetStatusText("", 4);
        SetStatusText("", 5);
    }
    else
    {
        if (rect.GetWidth() < statusBarElementMeasure1_)
        {
            SetStatusText(leaderString_ + "V++", 0);
            SetStatusText(leaderString_ + "EXT", 1);
            SetStatusText(leaderString_ + "DM", 2);
            SetStatusText(leaderString_ + "INT", 3);
            SetStatusText(leaderString_ + "I-A", 4);
            SetStatusText(leaderString_ + "CLR", 5);
        }
        else
        {
            SetStatusText(leaderString_ + "V++", 0);
            SetStatusText(leaderString_ + "EXT ROM", 1);
            SetStatusText(leaderString_ + "DMA ACK", 2);
            SetStatusText(leaderString_ + "INT", 3);
            SetStatusText(leaderString_ + "INT ACK", 4);
            SetStatusText(leaderString_ + "CLEAR", 5);
        }
    }
}

void DiagStatusBar::displayLeds()
{
    deleteBitmaps();

    wxRect rect;
    this->GetFieldRect (1, rect);

    for (int led = 0; led < NUMBER_OF_DIAG_LEDS; led++)
    {
#if defined(__linux__)
       if (ledStatus_[led])
           diagLedPointer [led] = new PushBitmapButton(this, led, *ledOnPointer, wxPoint(diagLedX(led, (int)rect.GetWidth(), ledSpacingDiag_), led_pos_y_), wxSize(-1, -1), wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
        else
            diagLedPointer [led] = new PushBitmapButton(this, led, *ledOffPointer, wxPoint(diagLedX(led, (int)rect.GetWidth(), ledSpacingDiag_), led_pos_y_), wxSize(-1, -1), wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
#endif
#if defined(__WXMAC__)
        if (ledStatus_[led])
            diagLedPointer [led] = new PushBitmapButton(this, led, *ledOnPointer, wxPoint(diagLedX(led, (int)rect.GetWidth(), ledSpacingDiag_), led_pos_y_), wxSize(-1, -1), wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
        else
            diagLedPointer [led] = new PushBitmapButton(this, led, *ledOffPointer, wxPoint(diagLedX(led, (int)rect.GetWidth(), ledSpacingDiag_), led_pos_y_), wxSize(-1, -1), wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
#endif
#if defined(__WXMSW__)
        // LED pitch = field width + ledSpacingDiag_ (/Bar/ledSpacingDiag, default 4,
        // may be fractional, e.g. 4.5), the same on every platform.
#if !defined(EMMA_LED_BITMAP_BUTTON_W28)
        diagLedPointer [led] = new PushButton(this, led, wxEmptyString, wxPoint(diagLedX(led, (int)rect.GetWidth(), ledSpacingDiag_), led_pos_y_), wxSize(DIAG_LED_SIZE_X, DIAG_LED_SIZE_Y), wxBORDER_NONE);
#else
        diagLedPointer [led] = new PushBitmapButton(this, led, *ledOffPointer, wxPoint(diagLedX(led, (int)rect.GetWidth(), ledSpacingDiag_), led_pos_y_), wxSize(DIAG_LED_SIZE_X, DIAG_LED_SIZE_Y), wxBORDER_NONE);
#endif
#endif

        if (ledStatus_[led])
        {
    #if wxCHECK_VERSION(2, 9, 0)
            diagLedPointer [led]->SetBitmap(*ledOnPointer);
    #else
            diagLedPointer [led]->SetBitmapLabel(*ledOnPointer);
    #endif
        }
        else
        {
    #if wxCHECK_VERSION(2, 9, 0)
            diagLedPointer [led]->SetBitmap(*ledOffPointer);
    #else
            diagLedPointer [led]->SetBitmapLabel(*ledOffPointer);
    #endif
        }
    }
    ledsDefined_ = true;
}

void DiagStatusBar::deleteBitmaps()
{
    if (!ledsDefined_)  return;
      for (int led = 0; led < NUMBER_OF_DIAG_LEDS; led++)
    {
        delete diagLedPointer [led];
    }
    ledsDefined_ = false;
}

void DiagStatusBar::reDrawBar()
{
    displayText();
    displayLeds();
}

VipIIStatusBar::VipIIStatusBar(wxWindow *parent)
: EmmaStatusBar(parent)
{
    wxString linuxExtension = "";
#if defined (__linux__)
    linuxExtension = "_linux";
#endif

    wxColour white(255, 255, 255);
    ledOffPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/ledoff.png", wxBITMAP_TYPE_PNG);
    ledOnPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/ledon.png", wxBITMAP_TYPE_PNG);
    maskOn = new wxMask(*ledOnPointer, white);
    maskOff = new wxMask(*ledOffPointer, white);
    ledOnPointer->SetMask(maskOn);
    ledOffPointer->SetMask(maskOff);
    ledsDefined_ = false;
    
    leaderString_ = p_Main->getBarLeaderVIP2();
    statusBarElementMeasure0_ = p_Main->getStatusBarElementMeasure(0);
    statusBarElementMeasure1_ = p_Main->getStatusBarElementMeasure(1);
    ledSpacing_ = p_Main->getBarLedSpacingVip2();

    led_pos_y_ = p_Main->getBarLedPosVip2Y();
}

VipIIStatusBar::~VipIIStatusBar()
{
    delete ledOffPointer;
    delete ledOnPointer;
    deleteBitmaps();
}

void VipIIStatusBar::initVipIIBar(bool runLed)
{
    SetFieldsCount(3);
    ledStatus[0] = runLed;
    for (int led = 1; led < 3; led++)
        ledStatus[led] = false;
    displayLeds();
    displayText();
}

void VipIIStatusBar::updateLedStatus(bool status, int led, int WXUNUSED(i))
{
    if (!ledsDefined_)
        return;

    ledStatus[led] = status;
    if (status)
    {
#if wxCHECK_VERSION(2, 9, 0)
        ledBitmapPointers [led]->SetBitmap(*ledOnPointer);
#else
        ledBitmapPointers [led]->SetBitmapLabel(*ledOnPointer);
#endif
    }
    else
    {
#if wxCHECK_VERSION(2, 9, 0)
        ledBitmapPointers [led]->SetBitmap(*ledOffPointer);
#else
        ledBitmapPointers [led]->SetBitmapLabel(*ledOffPointer);
#endif
    }
}

void VipIIStatusBar::displayText()
{
#if defined(__linux__)
    wxFont defaultFont(8, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_NORMAL);
    SetFont(defaultFont);
#endif
    wxRect rect;
    this->GetFieldRect (1, rect);

    if (rect.GetWidth() < statusBarElementMeasure1_)
    {
        SetStatusText(leaderString_ + "R", 0);
        SetStatusText(leaderString_ + "Q", 1);
        SetStatusText(leaderString_ + "T", 2);
    }
    else
    {
        SetStatusText(leaderString_ + "RUN", 0);
        SetStatusText(leaderString_ + "Q", 1);
        SetStatusText(leaderString_ + "TAPE", 2);
    }
}

void VipIIStatusBar::displayLeds()
{
    deleteBitmaps();

    wxRect rect;
    this->GetFieldRect (1, rect);

    for (int led = 0; led < 3; led++)
    {
#if defined(__linux__)
        if (ledStatus[led])
            ledBitmapPointers [led] = new PushBitmapButton(this, led, *ledOnPointer,
                                     wxPoint(ledPitch(led, (int)rect.GetWidth(), ledSpacing_)+2+(led*3), led_pos_y_), wxSize(-1, -1),
                                     wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
        else
            ledBitmapPointers [led] = new PushBitmapButton(this, led, *ledOffPointer,
                                     wxPoint(ledPitch(led, (int)rect.GetWidth(), ledSpacing_)+2+(led*3), led_pos_y_), wxSize(-1, -1),
                                     wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
#endif
#if defined(__WXMAC__)
        if (ledStatus[led])
            ledBitmapPointers [led] = new PushBitmapButton(this, led, *ledOnPointer,
                                     wxPoint(ledPitch(led, (int)rect.GetWidth(), ledSpacing_)+2+(led*3), led_pos_y_), wxSize(-1, -1),
                                     wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
        else
            ledBitmapPointers [led] = new PushBitmapButton(this, led, *ledOffPointer,
                                     wxPoint(ledPitch(led, (int)rect.GetWidth(), ledSpacing_)+2+(led*3), led_pos_y_), wxSize(-1, -1),
                                     wxNO_BORDER | wxBU_EXACTFIT | wxBU_TOP);
#endif
#if defined(__WXMSW__)
        // Y must come from /Bar/ledPosVip2Y like the other platforms; the fixed 6
        // here made the ini key dead on Windows 2000 and XP.
#if !defined(EMMA_LED_BITMAP_BUTTON_W28)
        ledBitmapPointers [led] = new PushButton(this, led, wxEmptyString,
                                 wxPoint(ledPitch(led, rect.GetWidth(), ledSpacing_)+2, led_pos_y_), wxSize(12, 12),
                                 wxBORDER_NONE);
#else
        ledBitmapPointers [led] = new PushBitmapButton(this, led, *ledOffPointer,
                                 wxPoint(ledPitch(led, rect.GetWidth(), ledSpacing_)+2, led_pos_y_), wxSize(12, 12),
                                 wxBORDER_NONE);
#endif
#endif

        if (ledStatus[led])
        {
    #if wxCHECK_VERSION(2, 9, 0)
            ledBitmapPointers [led]->SetBitmap(*ledOnPointer);
    #else
            ledBitmapPointers [led]->SetBitmapLabel(*ledOnPointer);
    #endif
        }
        else
        {
    #if wxCHECK_VERSION(2, 9, 0)
            ledBitmapPointers [led]->SetBitmap(*ledOffPointer);
    #else
            ledBitmapPointers [led]->SetBitmapLabel(*ledOffPointer);
    #endif
        }
    }
    ledsDefined_ = true;
}

void VipIIStatusBar::deleteBitmaps()
{
    if (!ledsDefined_)  return;
    for (int led = 0; led < 3; led++)
    {
        delete ledBitmapPointers [led];
    }
    ledsDefined_ = false;
}

void VipIIStatusBar::reDrawBar()
{
    displayText();
    displayLeds();
}
