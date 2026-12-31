/*
 *******************************************************************
 *** This software is copyright 2008 by Marcel van Tongeren      ***
 *** You have permission to use, modify, copy, and distribute    ***
 *** this software so long as this copyright notice is retained. ***
 *** This software may not be used in commercial applications    ***
 *** wFthout express written permission from the author.         ***
 ***                                                             ***
 *** 1802 Code based on elf emulator by Michael H Riley with     ***
 *** copyright as below                                          ***
 *******************************************************************
*/

#include "wx/wxprec.h"

#ifdef __BORLANDC__
    #pragma hdrstop
#endif

#ifndef WX_PRECOMP
    #include "wx/wx.h"
#endif

#include "wx/frame.h"
#include "wx/dir.h"
#include "wx/graphics.h"
#include "wx/image.h"
#include "wx/fontenum.h"

#include "main.h"
#include "panel.h"
#include "pushbutton.h"
#include <memory>

#if defined(__linux__)
#include "app_icon.xpm"
#endif

// Corner size used when stretching a rectangle button bitmap with a nine slice (hex_button_wide.png
// is 34x30 with a rounded border of about 4 pixels plus a one pixel outer edge).
static const int HEX_BUTTON_SLICE_INSET = 6;

// Rectangle push buttons are drawn from a PNG (hex_button_wide.png / hex_button_uc1800.png). When
// a front panel item asks for a different size, that artwork is stretched with a nine slice: the
// four corners are copied 1:1, the edges stretch along one axis and the centre along both.
// Nearest neighbour sampling is deliberate: the edge strips are single row/column gradients, so
// replicating them keeps the border pixel exact instead of smearing it like wxImage::Rescale does.
static void copyScaledRegion(wxImage& destination, const wxImage& source, int sourceX, int sourceY,
                             int sourceWidth, int sourceHeight, int destinationX, int destinationY,
                             int width, int height)
{
    if (width <= 0 || height <= 0 || sourceWidth <= 0 || sourceHeight <= 0)
        return;

    const unsigned char *sourceData = source.GetData();
    const unsigned char *sourceAlpha = source.HasAlpha() ? source.GetAlpha() : NULL;
    unsigned char *destinationData = destination.GetData();
    unsigned char *destinationAlpha = destination.HasAlpha() ? destination.GetAlpha() : NULL;
    if (sourceData == NULL || destinationData == NULL)
        return;

    for (int y = 0; y < height; y++)
    {
        int sourceRow = sourceY + ((2 * y + 1) * sourceHeight) / (2 * height);

        for (int x = 0; x < width; x++)
        {
            int sourceColumn = sourceX + ((2 * x + 1) * sourceWidth) / (2 * width);
            int sourcePixel = (sourceRow * source.GetWidth() + sourceColumn) * 3;
            int destinationPixel = ((destinationY + y) * destination.GetWidth() + destinationX + x) * 3;

            destinationData[destinationPixel] = sourceData[sourcePixel];
            destinationData[destinationPixel + 1] = sourceData[sourcePixel + 1];
            destinationData[destinationPixel + 2] = sourceData[sourcePixel + 2];

            if (destinationAlpha != NULL && sourceAlpha != NULL)
                destinationAlpha[destinationPixel / 3] = sourceAlpha[sourceRow * source.GetWidth() + sourceColumn];
        }
    }
}

static wxImage nineSliceImage(const wxImage& source, int width, int height, int inset)
{
    int insetX = inset;
    int insetY = inset;

    if (insetX > (source.GetWidth() - 1) / 2)
        insetX = (source.GetWidth() - 1) / 2;
    if (insetY > (source.GetHeight() - 1) / 2)
        insetY = (source.GetHeight() - 1) / 2;
    if (insetX > (width - 1) / 2)
        insetX = (width - 1) / 2;
    if (insetY > (height - 1) / 2)
        insetY = (height - 1) / 2;
    if (insetX < 0)
        insetX = 0;
    if (insetY < 0)
        insetY = 0;

    wxImage result(width, height);
    if (source.HasAlpha())
    {
        result.InitAlpha();
        if (result.HasAlpha())
        {
            unsigned char *alpha = result.GetAlpha();
            for (int i = 0; i < width * height; i++)
                alpha[i] = 255;
        }
    }

    const int sourceColumns[3] = { 0, insetX, source.GetWidth() - insetX };
    const int sourceColumnWidths[3] = { insetX, source.GetWidth() - 2 * insetX, insetX };
    const int resultColumns[3] = { 0, insetX, width - insetX };
    const int resultColumnWidths[3] = { insetX, width - 2 * insetX, insetX };
    const int sourceRows[3] = { 0, insetY, source.GetHeight() - insetY };
    const int sourceRowHeights[3] = { insetY, source.GetHeight() - 2 * insetY, insetY };
    const int resultRows[3] = { 0, insetY, height - insetY };
    const int resultRowHeights[3] = { insetY, height - 2 * insetY, insetY };

    for (int column = 0; column < 3; column++)
    {
        for (int row = 0; row < 3; row++)
        {
            if ((resultColumnWidths[column] > 0) && (resultRowHeights[row] > 0))
                copyScaledRegion(result, source, sourceColumns[column], sourceRows[row],
                                 sourceColumnWidths[column], sourceRowHeights[row],
                                 resultColumns[column], resultRows[row],
                                 resultColumnWidths[column], resultRowHeights[row]);
        }
    }

    return result;
}

BEGIN_EVENT_TABLE(HexButton, wxEvtHandler )
    EVT_TIMER(wxID_ANY, HexButton::OnTimer)

END_EVENT_TABLE()

HexButton::HexButton(wxDC& dc, int type, wxCoord x, wxCoord y, wxString label, wxSize requestedSize, wxString label2, wxString icon, int labelFont,
                     int keypadSize, int keypadIconSize, wxPoint keypadLabelPos, wxPoint keypadLabel2Margin, wxPoint keypadIconMargin)
{
    wxBitmap *upBitmap;
    wxBitmap *downBitmap;
    wxBitmap *disabledBitmap;
    wxSize buttonSize(30, 30);
    
    machine_ = currentMachine();
    buttonType_ = type;
    labelFont_ = labelFont;
    keypadSize_ = keypadSize;
    keypadIconSize_ = keypadIconSize;
    keypadLabelPos_ = keypadLabelPos;
    keypadLabel2Margin_ = keypadLabel2Margin;
    keypadIconMargin_ = keypadIconMargin;
    switch (buttonType_)
    {
        case PUSH_BUTTON_RED:
            upBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/resetButtonUp.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/resetButtonDown.png", wxBITMAP_TYPE_PNG);
            buttonSize.x = 30;
            buttonSize.y = 30;
        break;
            
        case PUSH_BUTTON_ORANGE:
            upBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/runButtonUp.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/runButtonDown.png", wxBITMAP_TYPE_PNG);
            buttonSize.x = 30;
            buttonSize.y = 30;
        break;

        case PUSH_BUTTON_YELLOW:
            upBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/mpButtonUp.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/mpButtonDown.png", wxBITMAP_TYPE_PNG);
            buttonSize.x = 30;
            buttonSize.y = 30;
        break;
            
        case PUSH_BUTTON_GREEN:
            upBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/inButtonUp.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/inButtonDown.png", wxBITMAP_TYPE_PNG);
            buttonSize.x = 30;
            buttonSize.y = 30;
        break;
            
        case PUSH_BUTTON_BLUE:
            upBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/loadButtonUp.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/loadButtonDown.png", wxBITMAP_TYPE_PNG);
            buttonSize.x = 30;
            buttonSize.y = 30;
        break;
            
        case PUSH_BUTTON_SMALL:
        case PUSH_BUTTON_PIO:
            upBitmap = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + "/hex_button_small.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + "/hex_button_small_pushed.png", wxBITMAP_TYPE_PNG);
            buttonSize.x = 26;
            buttonSize.y = 26;
        break;
            
        case PUSH_BUTTON_RECTANGLE_SMALL:
            upBitmap = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + "/hex_button_uc1800.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + "/hex_button_uc1800_pushed.png", wxBITMAP_TYPE_PNG);
            buttonSize.x = 26;
            buttonSize.y = 20;
        break;
            
        case PUSH_BUTTON_RECTANGLE:
            upBitmap = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + "/hex_button_wide.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + "/hex_button_wide_pushed.png", wxBITMAP_TYPE_PNG);
            buttonSize.x = 34;
            buttonSize.y = 30;
        break;
            
        default:
            upBitmap = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + "/hex_button.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + "/hex_button_pushed.png", wxBITMAP_TYPE_PNG);
            buttonSize.x = 30;
            buttonSize.y = 30;
        break;
   }

    // <size> in the front panel item is authoritative for every bitmap push button; the form only
    // selects the artwork. Stretch the artwork with a nine slice instead of leaving it at its native
    // size, so form="rectangle" is not needed just to get a non standard size.
    if (upBitmap->IsOk() && downBitmap->IsOk() &&
        requestedSize.x > 0 && requestedSize.y > 0 &&
        ((requestedSize.x != buttonSize.x) || (requestedSize.y != buttonSize.y)))
    {
        wxImage upImage = upBitmap->ConvertToImage();
        wxImage downImage = downBitmap->ConvertToImage();

        delete upBitmap;
        delete downBitmap;

        upBitmap = new wxBitmap(nineSliceImage(upImage, requestedSize.x, requestedSize.y, HEX_BUTTON_SLICE_INSET));
        downBitmap = new wxBitmap(nineSliceImage(downImage, requestedSize.x, requestedSize.y, HEX_BUTTON_SLICE_INSET));

        buttonSize = requestedSize;
    }
    buttonSize_ = buttonSize;

    upBitmapPointer = new EMMA_BITMAP_SIZE(buttonSize);
    downBitmapPointer = new EMMA_BITMAP_SIZE(buttonSize);
    
    wxMemoryDC memDC(*upBitmapPointer);
    memDC.Clear();
    memDC.DrawBitmap(*upBitmap, 0, 0);
    if (buttonType_ >= PUSH_BUTTON_RED && buttonType_ <= PUSH_BUTTON_BLUE)
        memDC.SetTextForeground(*wxWHITE);
    drawLabel(memDC, label, label2, icon);
    memDC.SelectObject(wxNullBitmap);
    
    memDC.SelectObject(*downBitmapPointer);
    memDC.Clear();
    memDC.DrawBitmap(*downBitmap, 0, 0);
    if (buttonType_ >= PUSH_BUTTON_RED && buttonType_ <= PUSH_BUTTON_BLUE)
        memDC.SetTextForeground(*wxWHITE);
    drawLabel(memDC, label, label2, icon);
    memDC.SelectObject(wxNullBitmap);
    
    if (type == PUSH_BUTTON_PIO)
    {
        disabledBitmapPointer = new EMMA_BITMAP_SIZE(buttonSize);
        
        disabledBitmap = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + "/hex_button_small_disabled.png", wxBITMAP_TYPE_PNG);
        
        memDC.SelectObject(*disabledBitmapPointer);
        memDC.Clear();
        memDC.DrawBitmap(*disabledBitmap, 0, 0);
        memDC.SetTextForeground(*wxLIGHT_GREY);
        drawLabel(memDC, label, label2, icon);
        memDC.SelectObject(wxNullBitmap);

        delete disabledBitmap;
    }

    delete upBitmap;
    delete downBitmap;
    
    enabled_ = true;
    
    x_ = x;
    y_ = y;
    
    state_ = BUTTON_UP;
    focusTimer = new wxTimer(this, wxID_ANY);

    dc.DrawBitmap(*upBitmapPointer, x, y);
}

static wxString mephistoPieceGlyph(const wxString& name)
{
#if wxUSE_UNICODE
    // Solid (black-series) Unicode chess glyphs; colour follows the button text colour.
    wxUint32 code = 0;
    if (name == "pawn")        code = 0x265F;
    else if (name == "knight") code = 0x265E;
    else if (name == "bishop") code = 0x265D;
    else if (name == "rook")   code = 0x265C;
    else if (name == "queen")  code = 0x265B;
    else if (name == "king")   code = 0x265A;
    else return name;

    wxString glyph;
    glyph += wxUniChar(code);
    return glyph;
#else
    // wx 2.8 ANSI build (W2K line): chess glyphs are not available; use a piece letter.
    if (name == "pawn")        return "P";
    if (name == "knight")      return "N";
    if (name == "bishop")      return "B";
    if (name == "rook")        return "R";
    if (name == "queen")       return "Q";
    if (name == "king")        return "K";
    return name;
#endif
}

void HexButton::drawLabel(wxDC& dc, const wxString& label, const wxString& label2, const wxString& icon)
{
    // Platform defaults for the keypad layout, used when the XML item does not override them
    // with the <type> attributes keypadsize / iconsize / labelpos / label2margin / iconmargin
    // (see parseXml_FrontPanelItem; the _mac / _win / _linux attribute suffix selects a value
    // for one platform only).
#if defined(__WXMSW__)
    int keypadFontSize = 12;
    int pieceFontSize = 12;
    int labelY = 3;
    int iconY = 2;
    int digitBottomMargin = 2;
#elif defined(__linux__)
    int keypadFontSize = 12;
    int pieceFontSize = 12;
    int labelY = 1;
    int iconY = 0;
    int digitBottomMargin = 0;
#else
    int keypadFontSize = 14;
    int pieceFontSize = 20;
    int labelY = 5;
    int iconY = 0;
    int digitBottomMargin = 4;
#endif
    int labelX = 5;
    int digitRightMargin = 5;
    int pieceRightMargin = 4;

    // Platform / piece specific defaults (overridden by the XML attributes when present)
#if defined(__linux__)
    // The pawn glyph renders larger than the other pieces on Linux: 2 pt smaller, 2 px lower
    if (icon == "pawn")
    {
        pieceFontSize -= 2;
        iconY += 2;
    }
#elif defined(__WXMAC__)
    // The king glyph renders smaller than the other pieces on macOS: 24 pt and 3 px higher
    if (icon == "king")
    {
        pieceFontSize = 24;
        iconY -= 3;
    }
#endif
    if (keypadSize_ > 0)
        keypadFontSize = keypadSize_;
    if (keypadIconSize_ > 0)
        pieceFontSize = keypadIconSize_;
    if (keypadLabelPos_.x != -1000)
        labelX = keypadLabelPos_.x;
    if (keypadLabelPos_.y != -1000)
        labelY = keypadLabelPos_.y;
    if (keypadLabel2Margin_.x != -1000)
        digitRightMargin = keypadLabel2Margin_.x;
    if (keypadLabel2Margin_.y != -1000)
        digitBottomMargin = keypadLabel2Margin_.y;
    if (keypadIconMargin_.x != -1000)
        pieceRightMargin = keypadIconMargin_.x;
    if (keypadIconMargin_.y != -1000)
        iconY = keypadIconMargin_.y;

    if (label2.IsEmpty())
    {
        if (labelFont_ == 1)
        {
            wxFont font(keypadFontSize, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_NORMAL);
            dc.SetFont(font);
            wxSize labelSize = dc.GetTextExtent(label);
            dc.DrawText(label, (buttonSize_.x - labelSize.x) / 2, (buttonSize_.y - labelSize.y) / 2);
            return;
        }

        wxSize labelSize = dc.GetTextExtent(label);
        dc.DrawText(label, (buttonSize_.x - labelSize.x) / 2, (buttonSize_.y - labelSize.y) / 2);
        return;
    }

    // Quadrant layout: letter top-left, digit bottom-right, piece glyph top-right.
    wxFont quadrantFont(keypadFontSize, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_NORMAL);
    dc.SetFont(quadrantFont);
    dc.DrawText(label, labelX, labelY);

    wxSize digitSize = dc.GetTextExtent(label2);
    dc.DrawText(label2, buttonSize_.x - digitSize.x - digitRightMargin, buttonSize_.y - digitSize.y - digitBottomMargin);

    if (!icon.IsEmpty())
    {
        wxString glyph = mephistoPieceGlyph(icon);
#if defined(__linux__)
        // Draw all chess piece glyphs with one installed family that covers U+265A..U+265F:
        // the wxGTK default font's per-character fallback can pick a different (lighter and
        // larger) font for the pawn (U+265F) than for the other pieces.
        static wxString pieceFaceName;
        static bool pieceFaceNameChecked = false;
        if (!pieceFaceNameChecked)
        {
            pieceFaceNameChecked = true;
            const wxChar* candidates[] = { wxT("Noto Sans"), wxT("DejaVu Sans"), wxT("Noto Sans Symbols2"),
                                           wxT("Noto Sans Symbols"), wxT("FreeSerif"), NULL };
            for (int i = 0; candidates[i] != NULL; i++)
            {
                if (wxFontEnumerator::IsValidFacename(candidates[i]))
                {
                    pieceFaceName = candidates[i];
                    break;
                }
            }
        }
        wxFont iconFont(pieceFontSize, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_NORMAL,
                        false, pieceFaceName);
#else
        wxFont iconFont(pieceFontSize, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_NORMAL);
#endif
        dc.SetFont(iconFont);
        wxSize iconSize = dc.GetTextExtent(glyph);
        dc.DrawText(glyph, buttonSize_.x - iconSize.x - pieceRightMargin, iconY);
    }
}

HexButton::~HexButton()
{
    delete upBitmapPointer;
    delete downBitmapPointer;
    delete focusTimer;

    if (buttonType_ == PUSH_BUTTON_PIO)
        delete disabledBitmapPointer;
}

void HexButton::onPaint(wxDC& dc)
{
    if (enabled_)
    {
        if (state_ == BUTTON_UP)
        {
            dc.DrawBitmap(*upBitmapPointer, x_, y_);
        }
        else
        {
            dc.DrawBitmap(*downBitmapPointer, x_, y_);
        }
    }
    else
    {
        dc.DrawBitmap(*disabledBitmapPointer, x_, y_);
    }
}

bool HexButton::onMousePress(wxDC& dc, wxCoord x, wxCoord y)
{
    focusTimer->Stop();
    if ((x >= x_) && (x < (x_ + buttonSize_.x)) && (y >= y_) && (y < (y_ + buttonSize_.y)))
    {
        state_ = BUTTON_DOWN;
        dc.DrawBitmap(*downBitmapPointer, x_, y_);
        return true;
    }
    return false;
}

bool HexButton::onMouseRelease(wxDC& WXUNUSED(dc), wxCoord x, wxCoord y)
{
    if ((x >= x_) && (x < (x_ + buttonSize_.x)) && (y >= y_) && (y < (y_ + buttonSize_.y)))
    {
        focusTimer->Start(50, wxTIMER_ONE_SHOT);
        return true;
    }
    return false;
}

void HexButton::OnTimer(wxTimerEvent& WXUNUSED(event))
{
    MachineScope scope(machine_);
    state_ = BUTTON_UP;
    if (p_Computer == NULL)
        return;
    p_Computer->releaseButtonOnScreen(this);
}

void HexButton::releaseButtonOnScreen(wxDC& dc)
{
    dc.DrawBitmap(*upBitmapPointer, x_, y_);
}

void HexButton::enable(wxDC& dc, bool enabled)
{
    enabled_ = enabled;
    if (enabled_)
    {
        if (state_ == BUTTON_UP)
        {
            dc.DrawBitmap(*upBitmapPointer, x_, y_);
        }
        else
        {
            dc.DrawBitmap(*downBitmapPointer, x_, y_);
        }
    }
    else
    {
        dc.DrawBitmap(*disabledBitmapPointer, x_, y_);
    }
}

// State-only variant for the paint-handler path. onPaint() chooses the
// enabled or disabled bitmap from enabled_.
void HexButton::enable(bool enabled)
{
    enabled_ = enabled;
}

BEGIN_EVENT_TABLE(HexButtonCdp1851, wxEvtHandler )
    EVT_TIMER(wxID_ANY, HexButtonCdp1852::OnTimer)
END_EVENT_TABLE()

HexButtonCdp1851::HexButtonCdp1851(wxDC& dc, int type, wxCoord x, wxCoord y, wxString label, int pioNumber)
: HexButton(dc, type, x, y, label)
{
    pioNumber_ = pioNumber;
}

void HexButtonCdp1851::OnTimer(wxTimerEvent& WXUNUSED(event))
{
    MachineScope scope(machine_);
    state_ = BUTTON_UP;
    if (p_Computer == NULL)
        return;
    p_Computer->releaseButtonOnScreen1851(this, buttonType_, pioNumber_);
}

BEGIN_EVENT_TABLE(HexButtonCdp1852, wxEvtHandler )
    EVT_TIMER(wxID_ANY, HexButtonCdp1852::OnTimer)
END_EVENT_TABLE()

HexButtonCdp1852::HexButtonCdp1852(wxDC& dc, int type, wxCoord x, wxCoord y, wxString label, int pioNumber)
: HexButton(dc, type, x, y, label)
{
    pioNumber_ = pioNumber;
}

void HexButtonCdp1852::OnTimer(wxTimerEvent& WXUNUSED(event))
{
    MachineScope scope(machine_);
    state_ = BUTTON_UP;
    if (p_Computer == NULL)
        return;
    p_Computer->releaseButtonOnScreen1852(this, buttonType_, pioNumber_);
}

SwitchButton::SwitchButton(wxDC& dc, int type, wxColour bkgrClr, bool state, wxCoord x, wxCoord y, wxString label)
{
    (void)bkgrClr;
    wxBitmap *upBitmap;
    wxBitmap *downBitmap;

    wxString linuxExtension = "";
#if defined (__linux__)
    linuxExtension = "_linux";
#endif
    
    buttonSize_.x = 30;
    buttonSize_.y = 30;
    buttonStartX_ = 0;
    buttonStartY_ = 0;
    
    enabled_ = true;
    wxColour maskColour(255, 0, 255);

    switch (type)
    {
        case SWITCH_BUTTON_VERTICAL:
            upBitmapPointer = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swup.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swdown.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 22;
            buttonSize_.y = 22;
            buttonStartX_ = 3;
            buttonStartY_ = 3;
            maskBitmap();
        break;

        case SWITCH_BUTTON_VERTICAL_RED:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swupred.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swdownred.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 22;
            buttonSize_.y = 22;
            buttonStartX_ = 3;
            buttonStartY_ = 3;
            maskBitmap();
        break;
            
        case SWITCH_BUTTON_VERTICAL_PIO:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swupred.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swdownred.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 22;
            buttonSize_.y = 22;
            buttonStartX_ = 3;
            buttonStartY_ = 3;
            maskBitmap();
            disabledUpBitmapPointer = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swdisabledup.png", wxBITMAP_TYPE_PNG);
            disabledDownBitmapPointer = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swdisableddown.png", wxBITMAP_TYPE_PNG);
            
            // Mask each disabled bitmap from its own artwork: the images_linux
            // disabled PNGs are alpha-keyed (no magenta key), and the enabled
            // bitmaps are not the disabled silhouette anyway.
            maskDisabledUp = new wxMask (*disabledUpBitmapPointer, maskColour);
            maskDisabledDown = new wxMask (*disabledDownBitmapPointer, maskColour);
            disabledUpBitmapPointer->SetMask(maskDisabledUp);
            disabledDownBitmapPointer->SetMask(maskDisabledDown);
        break;

        case SWITCH_BUTTON_VERTICAL_GREEN:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swupgreen.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swdowngreen.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 22;
            buttonSize_.y = 22;
            buttonStartX_ = 3;
            buttonStartY_ = 3;
            maskBitmap();
        break;

        case SWITCH_BUTTON_HORIZONTAL:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/swright.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/swleft.png", wxBITMAP_TYPE_PNG);
            maskBitmap();
        break;

        case PUSH_BUTTON_ROUND_RED:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/pushup.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/pushdown.png", wxBITMAP_TYPE_PNG);
            maskBitmap();
        break;

        case PUSH_BUTTON_ROUND_RED_LARGE:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/pushupLarge.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/pushdownLarge.png", wxBITMAP_TYPE_PNG);
            maskBitmap();
        break;

        case PUSH_BUTTON_ROUND_GREEN_LARGE:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/pushupLargeGreen.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/pushdownLargeGreen.png", wxBITMAP_TYPE_PNG);
            maskBitmap();
        break;

        case PUSH_BUTTON_ROUND_BLACK:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/pushupblack.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/pushdownblack.png", wxBITMAP_TYPE_PNG);
            maskBitmap();
            type = PUSH_BUTTON_ROUND_RED;
        break;

        case ELF2K_POWER_BUTTON:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/Elf2Kon.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/Elf2Koff.png", wxBITMAP_TYPE_PNG);
            maskBitmap();
        break;

        case ELF2K_LOAD_BUTTON:
        case SWITCH_BUTTON_BLUE:
            upBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/loadButtonUp.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/loadButtonDown.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 30;
            buttonSize_.y = 30;
            maskBitmap(label, upBitmap, downBitmap);
        break;

        case ELF2K_MP_BUTTON:
        case SWITCH_BUTTON_YELLOW:
            upBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/mpButtonUp.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/mpButtonDown.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 30;
            buttonSize_.y = 30;
            maskBitmap(label, upBitmap, downBitmap);
        break;

        case ELF2K_RUN_BUTTON:
        case SWITCH_BUTTON_ORANGE:
            upBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/runButtonUp.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/runButtonDown.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 30;
            buttonSize_.y = 30;
            maskBitmap(label, upBitmap, downBitmap);
        break;

        case ELF2K_IN_BUTTON:
        case SWITCH_BUTTON_SQUARE_GREEN:
            upBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/inButtonUp.png", wxBITMAP_TYPE_PNG);
            downBitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/inButtonDown.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 30;
            buttonSize_.y = 30;
            maskBitmap(label, upBitmap, downBitmap);
        break;

        case DIP_SWITCH_BUTTON:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/dip_switch_on.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/dip_switch_off.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 8;
            buttonSize_.y = 20;
            maskBitmap();
        break;

        case THUMB_MINUS_BUTTON:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/thumb-minus.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/thumb-minus_down.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 18;
            buttonSize_.y = 14;
            maskBitmap();
        break;
            
        case THUMB_PLUS_BUTTON:
            upBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/thumb-plus.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/thumb-plus_down.png", wxBITMAP_TYPE_PNG);
            buttonSize_.x = 18;
            buttonSize_.y = 14;
            maskBitmap();
        break;

        default:
            upBitmapPointer = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swup.png", wxBITMAP_TYPE_PNG);
            downBitmapPointer = new wxBitmap (p_Main->getApplicationDir() + IMAGES_FOLDER + linuxExtension + "/swdown.png", wxBITMAP_TYPE_PNG);
            maskBitmap();
        break;
    }
    
    x_ = x;
    y_ = y;
    state_ = state;
    type_ = type;

    if (state == BUTTON_UP)
        dc.DrawBitmap(*upBitmapPointer, x, y, true);
    else
        dc.DrawBitmap(*downBitmapPointer, x, y, true);
}

void SwitchButton::maskBitmap(wxString label, wxBitmap *upBitmap, wxBitmap *downBitmap)
{
    upBitmapPointer = new EMMA_BITMAP_SIZE(buttonSize_);

    wxMemoryDC memDC(*upBitmapPointer);
    wxSize labelSize = memDC.GetTextExtent(label);
    wxCoord xPosition = (buttonSize_.x - labelSize.x)/2;
    wxCoord yPosition = (buttonSize_.y - labelSize.y)/2;
    memDC.Clear();
    memDC.DrawBitmap(*upBitmap, 0, 0);
    memDC.SetTextForeground(*wxWHITE);
    memDC.DrawText(label, xPosition, yPosition);
    memDC.SelectObject(wxNullBitmap);
    
    downBitmapPointer = new EMMA_BITMAP_SIZE(buttonSize_);

    memDC.SelectObject(*downBitmapPointer);
    memDC.Clear();
    memDC.DrawBitmap(*downBitmap, 0, 0);
    memDC.SetTextForeground(*wxWHITE);
    memDC.DrawText(label, xPosition, yPosition);
    memDC.SelectObject(wxNullBitmap);
    
    delete upBitmap;
    delete downBitmap;
}

void SwitchButton::maskBitmap()
{
    wxColour maskColour(255, 0, 255);

    maskUp = new wxMask (*upBitmapPointer, maskColour);
    upBitmapPointer->SetMask(maskUp);
    maskDown = new wxMask (*downBitmapPointer, maskColour);
    downBitmapPointer->SetMask(maskDown);
}

SwitchButton::~SwitchButton()
{
    delete upBitmapPointer;
    delete downBitmapPointer;
    if (type_ == SWITCH_BUTTON_VERTICAL_PIO)
    {
        delete disabledUpBitmapPointer;
        delete disabledDownBitmapPointer;
    }
}

void SwitchButton::onPaint(wxDC& dc)
{
    if (enabled_)
    {
        if (state_ == BUTTON_UP)
            dc.DrawBitmap(*upBitmapPointer, x_, y_, true);
        else
            dc.DrawBitmap(*downBitmapPointer, x_, y_, true);
    }
    else
    {
        if (state_ == BUTTON_UP)
            dc.DrawBitmap(*disabledUpBitmapPointer, x_, y_, true);
        else
            dc.DrawBitmap(*disabledDownBitmapPointer, x_, y_, true);
    }
}

bool SwitchButton::onMousePress(wxDC& dc, wxCoord x, wxCoord y)
{
    if ((x >= (x_+buttonStartX_)) &&(x <= (x_+buttonSize_.x)) &&(y >= (y_+buttonStartY_)) &&(y <= (y_+buttonSize_.y)))
    {
        if (type_ >= PUSH_SWITCH_BUTTON)
        {
            state_ = !state_;
            if (state_ == BUTTON_UP)
                dc.DrawBitmap(*upBitmapPointer, x_, y_, true);
            else
                dc.DrawBitmap(*downBitmapPointer, x_, y_, true);
        }
        return true;
    }
    return false;
}

bool SwitchButton::onMouseRelease(wxDC& dc, wxCoord x, wxCoord y)
{
    if ((x >= (x_+buttonStartX_)) &&(x <= (x_+buttonSize_.x)) &&(y >= (y_+buttonStartY_)) &&(y <= (y_+buttonSize_.y)))
    {
        state_ = !state_;
        if (state_ == BUTTON_UP)
            dc.DrawBitmap(*upBitmapPointer, x_, y_, true);
        else
            dc.DrawBitmap(*downBitmapPointer, x_, y_, true);
        return true;
    }
    return false;
}

void SwitchButton::setState(wxDC& dc, bool state)
{
    state_ = state;
    if (enabled_)
    {
        if (state_ == BUTTON_UP)
        {
            dc.DrawBitmap(*upBitmapPointer, x_, y_, true);
        }
        else
        {
            dc.DrawBitmap(*downBitmapPointer, x_, y_, true);
        }
    }
    else
    {
        if (state_ == BUTTON_UP)
        {
            dc.DrawBitmap(*disabledUpBitmapPointer, x_, y_, true);
        }
        else
        {
            dc.DrawBitmap(*disabledDownBitmapPointer, x_, y_, true);
        }
    }
}

// State-only variant, used on the paint-handler path (macOS and Linux): the caller asks
// the GUI thread for a repaint and onPaint() draws the item from the current state. The
// wxDC variant above still draws immediately, which is what Windows keeps using.
void SwitchButton::setState(bool state)
{
    state_ = state;
}

void SwitchButton::enable(wxDC& dc, bool enabled)
{
    enabled_ = enabled;
    if (enabled_)
    {
        if (state_ == BUTTON_UP)
        {
            dc.DrawBitmap(*upBitmapPointer, x_, y_, true);
        }
        else
        {
            dc.DrawBitmap(*downBitmapPointer, x_, y_, true);
        }
    }
    else
    {
        if (state_ == BUTTON_UP)
        {
            dc.DrawBitmap(*disabledUpBitmapPointer, x_, y_, true);
        }
        else
        {
            dc.DrawBitmap(*disabledDownBitmapPointer, x_, y_, true);
        }
    }
}

// State-only variant, used on the paint-handler path. The next onPaint() draws
// the enabled/disabled artwork from this stored state.
void SwitchButton::enable(bool enabled)
{
    enabled_ = enabled;
}

RotButton::RotButton(wxDC& dc, int state, wxCoord x, wxCoord y)
{
    wxBitmap *bitmap;
/*    wxString linuxExtension = "";
#if defined (__linux__)
    linuxExtension = "_linux";
#endif*/
    
    buttonSize_.x = 60;
    buttonSize_.y = 60;
    buttonStartX_ = 0;
    buttonStartY_ = 0;
    
    wxString number;
   
    state_ = state & 0xf;

    for (int i=0; i<16; i++)
    {
        number.Printf("%01X", i);
        bitmap = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + "/16_pos_rot_"+ number +".png", wxBITMAP_TYPE_PNG);
        
        bitmapPointer[i] = new wxBitmap(bitmap->GetWidth(), bitmap->GetHeight());

        wxMemoryDC memDC(*bitmapPointer[i]);
        memDC.Clear();
        memDC.DrawBitmap(*bitmap, 0, 0, true);
        memDC.SelectObject(wxNullBitmap);
        
        delete bitmap;
    }
    
    x_ = x;
    y_ = y;

    dc.DrawBitmap(*bitmapPointer[state_], x, y);
}

RotButton::~RotButton()
{
}

void RotButton::onPaint(wxDC& dc)
{
    dc.DrawBitmap(*bitmapPointer[state_], x_, y_);
}

bool RotButton::onMouseLeftRelease(wxDC& dc, wxCoord x, wxCoord y)
{
    if ((x >= (x_+buttonStartX_)) &&(x <= (x_+buttonSize_.x)) &&(y >= (y_+buttonStartY_)) &&(y <= (y_+buttonSize_.y)))
    {
        state_++;
        state_ &= 0xf;
        dc.DrawBitmap(*bitmapPointer[state_], x_, y_);
        return true;
    }
    return false;
}

bool RotButton::onMouseRightRelease(wxDC& dc, wxCoord x, wxCoord y)
{
    if ((x >= (x_+buttonStartX_)) &&(x <= (x_+buttonSize_.x)) &&(y >= (y_+buttonStartY_)) &&(y <= (y_+buttonSize_.y)))
    {
        state_--;
        state_ &= 0xf;
        dc.DrawBitmap(*bitmapPointer[state_], x_, y_);
        return true;
    }
    return false;
}

void RotButton::setState(wxDC& dc, int state)
{
    state_ = state & 0xf;
    dc.DrawBitmap(*bitmapPointer[state_], x_, y_);
}

void *RunComputer::Entry()
{
    // Make currentMachine() resolve to this computer's Machine for everything
    // the emulation thread calls (devices, config, debugger).
    Machine *machine = (computer_ != NULL) ? computer_->machine : NULL;
    Machine *savedMachine = currentMachineTls;
    if (machine != NULL)
        currentMachineTls = machine;

    while(!p_Main->emuClosing() && (machine == NULL || !machine->stopRequested))
    {
        if (computer_ != NULL)
            computer_->cpuInstruction();
        else
            p_Computer->cpuInstruction();
    }
    if (machine != NULL)
        currentMachineTls = savedMachine;
    // The run thread is done with the Computer; its owner deletes the
    // Computer on the GUI thread (Main::killComputer for the primary).
    p_Main->guiKillMachine(machine);
    return NULL;
}

BEGIN_EVENT_TABLE(Panel, wxWindow)
    EVT_PAINT(Panel::onPaint)
    EVT_CHAR(Panel::onChar)
    EVT_KEY_DOWN(Panel::onKeyDown)
    EVT_KEY_UP(Panel::onKeyUp)
    EVT_LEFT_DOWN(Panel::onMousePress)
    EVT_LEFT_UP(Panel::onMouseRelease)
    EVT_RIGHT_UP(Panel::onMouseRightRelease)

    EVT_SPINCTRL(0x70, Panel::onAdiChannel)
    EVT_TEXT(0x70, Panel::onAdiChannelText)
    EVT_SPINCTRL(0x71, Panel::onAdiVolt)
    EVT_TEXT(0x71, Panel::onAdiVoltText)

    EVT_SPINCTRL(0x72, Panel::onAdsChannel)
    EVT_TEXT(0x72, Panel::onAdsChannelText)
    EVT_SPINCTRL(0x73, Panel::onAdsVolt)
    EVT_TEXT(0x74, Panel::onAdsVoltText)

    EVT_COMMAND_SCROLL_THUMBTRACK(0x75, Panel::onClockChange)
    EVT_COMMAND_SCROLL_CHANGED(0x75, Panel::onClockChange)

END_EVENT_TABLE()

Panel::Panel(wxWindow *parent, const wxSize& size)
: wxWindow(parent, wxID_ANY, wxDefaultPosition, size)
{
    machine_ = currentMachine();
    backgroundColorCode_ = -1;
    updateQLed_ = false;
    updateReadyLed_ = false;
    updateStopLed_ = false;
    updateMnLed_ = false;
    updateNbLed_ = false;
    updatePowerLed_ = false;
    updateErrorLed_ = false;
    for (int i=0; i<MAX_DATA_TIL; i++)
    {
        tilDataPointerDefined[i] = false;
        nibbleLedPointerDefined[i] = false;
        nibbleLedStatus[i] = 0;
        updateNibbleLed_[i] = false;
        mathLedPointerDefined[i] = false;
        mathLedStatus[i] = 0;
        updateMathLed_[i] = false;
        updateDp313_[i] = false;
        dpStatus[i] = false;
    }
    for (int i=0; i<MAX_BIT_LEDS; i++)
    {
        ledPointerDefined[i] = false;
        ledStatus[i] = 0;
        updateLed_[i] = false;
    }
    for (int output=0; output<8; output++)
    {
        for (int i=0; i<8; i++)
        {
            ledOutPointerDefined[output][i] = false;
            updateOutLed_[output][i] = false;
            bitTextStatus[output][i] = false;
        }
        for (int i=0; i<2; i++)
            tilOutPointerDefined[output][i] = false;
        updateTilOut_[output] = false;
    }
    for (int i=0; i<MAX_ADDRESS_TIL; i++)
    {
        tilAddressPointerDefined[i] = false;
    }
    for (int i=0; i<MAX_CPU_STATE_LEDS; i++)
    {
        stateLedPointerDefined[i] = false;
        stateLedStatus[i] = 0;
        updateStateLed_[i] = false;
    }
    for (int i=0; i<MAX_MULTI_TIL; i++)
    {
        segStatus[i] = 0;
        updateSeg_[i] = false;
        tilMultiPointerDefined[i] = false;
        lcdColonPointerDefined[i] = false;
        updateMulti_[i] = false;
    }
    updateAddress_ = false;
    updateData_ = false;

    qLedStatus = 0;
    readyLedStatus = 0;
    stopLedStatus = 0;
    powerLedStatus = 0;
    errorLedStatus = 0;
    mnLedStatus = 0;
    nbLedStatus = 0;
    addressStatus = 0;
    dataStatus = 0;
    ms_ = 100;
    fastClock_ = true;
    sliderValue_ = 1;

    functionKeyReleaseTwo_ = false;
    xmlButtonDefined_ = false;

    // PIO push buttons are platform specific: the text_* wxButtons are created on
    // Windows/Linux and the osx_* HexButtons on macOS, never both. Start all six at NULL
    // so an unguarded use is a predictable null instead of an indeterminate value.
    text_stbButtonPointer = NULL;
    text_ardyButtonPointer = NULL;
    text_brdyButtonPointer = NULL;
    osx_stbButtonPointer = NULL;
    osx_ardyButtonPointer = NULL;
    osx_brdyButtonPointer = NULL;
}

Panel::~Panel()
{
    for (std::vector<GuiItemConfiguration>::iterator button = guiItemConfiguration.begin (); button != guiItemConfiguration.end (); ++button)
    {
        switch (button->type)
        {
            case SWITCH_BUTTON_VERTICAL:
            case SWITCH_BUTTON_VERTICAL_RED:
            case SWITCH_BUTTON_VERTICAL_GREEN:
            case SWITCH_BUTTON_HORIZONTAL:
            case PUSH_BUTTON_ROUND_RED:
            case PUSH_BUTTON_ROUND_BLACK:
            case PUSH_BUTTON_ROUND_RED_LARGE:
            case PUSH_BUTTON_ROUND_GREEN_LARGE:
            case ELF2K_POWER_BUTTON:
            case SWITCH_BUTTON_ORANGE:
            case SWITCH_BUTTON_YELLOW:
            case SWITCH_BUTTON_SQUARE_GREEN:
            case SWITCH_BUTTON_BLUE:
            case THUMB_MINUS_BUTTON:
            case THUMB_PLUS_BUTTON:
                delete button->switchButton;
            break;

            case DIP_SWITCH_BUTTON:
                delete button->dipSwitchButton;
            break;

            case ROT_SWITCH_BUTTON:
                delete button->rotButton;
            break;

            case ADI_SPINCTRL:
                delete spinCtrlAdi;
            break;

            case ADI_VOLT_SPINCTRL:
                delete spinCtrlAdiVolt;
            break;

            case ADS_SPINCTRL:
                delete spinCtrlAds;
            break;

            case ADS_VOLT_SPINCTRL:
                delete spinCtrlAdsVolt;
            break;

            case CPU_SLIDER:
                delete cpuSlider;
            break;

            case PUSH_BUTTON:
            case PUSH_SWITCH_BUTTON:
            case PUSH_BUTTON_SMALL:
            case PUSH_BUTTON_RECTANGLE:
            case PUSH_BUTTON_RECTANGLE_SMALL:
//#if defined (__WXMAC__)
                delete button->hexButton;
//#else
//                delete button->windowsButton;
//#endif
            break;

            case PUSH_BUTTON_FLEX:
                 delete button->windowsButton;
            break;
                
            case PUSH_BUTTON_RED:
            case PUSH_BUTTON_ORANGE:
            case PUSH_BUTTON_YELLOW:
            case PUSH_BUTTON_GREEN:
            case PUSH_BUTTON_BLUE:
            case PUSH_BUTTON_PIO:
                delete button->hexButton;
            break;

            case LED_SMALL_RED:
            case LED_REAL_RED:
            case LED_REAL_GREEN:
            case LED_REAL_ORANGE:
            case LED_LARGE_RED:
            case LED_LARGE_GREEN:
            case LED_LARGE_ORANGE:
            case LED_LARGE_COLOR:
            case LED_SMALL_RED_DISABLE:
                switch (button->function)
                {
                    case LED_FUNC_POWER:
                        delete powerLedPointer;
                    break;
                    case LED_FUNC_STOP:
                        delete stopLedPointer;
                    break;
                    case LED_FUNC_READY:
                        delete readyLedPointer;
                    break;
                    case LED_FUNC_ERROR:
                        delete errorLedPointer;
                    break;
                    case LED_FUNC_Q:
                        delete qLedPointer;
                    break;
                    case LED_FUNC_MN:
                        delete mnLedPointer;
                    break;
                    case LED_FUNC_NB:
                        delete nbLedPointer;
                    break;
                    case LED_FUNC_NIBBLE:
                        delete nibbleLedPointer[button->value];
                    break;
                    case LED_FUNC_MATH:
                        delete mathLedPointer[button->value];
                    break;
                    case LED_FUNC_BIT:
                    case LED_FUNC_BUTTON:
                    case LED_FUNC_SWITCH:
                        delete ledPointer[button->value];
                    break;
                    case LED_FUNC_BIT_OUT:
                        if (ledOutPointerDefined[button->output.portNumber[0]][button->value])
                        {
                            delete ledOutPointer[button->output.portNumber[0]][button->value];
                            ledOutPointerDefined[button->output.portNumber[0]][button->value] = false;
                        }
                    break;
                    case LED_FUNC_ADDRESS:
                        delete ledPointer[button->value+8];
                    break;
                    case LED_FUNC_CPUSTATE:
                        delete stateLedPointer[button->value];
                    break;
                }
            break;

            case TIL_311:
            case TIL_313:
            case TIL_313_ITALIC:
            case TIL_MAN2815:
                switch (button->function)
                {
                    case TIL_DATA:
                        delete dataPointer[button->value];
                    break;

                    case TIL_FUNC_OUT:
                        delete tilOutPointer[button->tilOutput.portNumber[0]][button->value];
                    break;

                    case TIL_ADDRESS:
                        delete addressPointer[button->value];
                    break;
                        
                    case TIL_MULTI:
                        delete multiPointer[button->value];
                    break;
                }
            break;

            case TIL_LCD:
                if (button->function == TIL_MULTI)
                    delete multiPointer[button->value];
            break;

            case TIL_LCD_DOT:
                if (button->function == TIL_MULTI)
                    delete lcdColonPointer[button->value];
            break;

            case LCD_CD4056:
                delete tilOutPointer[button->tilOutput.portNumber[0]][button->value];
            break;

            case PANEL_PNG:
                delete button->bitmapPointer;
            break;

            case PANEL_RECTANGLE:
            case PANEL_LINE:
            break;
        }
    }
}

void Panel::init(vector<GuiItemConfiguration> buttonConfig, wxSize panelSize, int picInterruptNumber, int backgroundColorCode)
{    
    picInterruptNumber_ = picInterruptNumber;
    backgroundColorCode_ = backgroundColorCode;

    readyLedPointerDefined = false;
    stopLedPointerDefined = false;
    powerLedPointerDefined = false;
    errorLedPointerDefined = false;
    qLedPointerDefined = false;
    mnLedPointerDefined = false;
    nbLedPointerDefined = false;
    for (int i=0; i<MAX_DATA_TIL; i++)
    {
        tilDataPointerDefined[i] = false;
        nibbleLedPointerDefined[i] = false;
        mathLedPointerDefined[i] = false;
    }
    for (int i=0; i<MAX_BIT_LEDS; i++)
        ledPointerDefined[i] = false;
    for (int i=0; i<MAX_CPU_STATE_LEDS; i++)
        stateLedPointerDefined[i] = false;
    for (int i=0; i<MAX_ADDRESS_TIL; i++)
    {
        tilAddressPointerDefined[i] = false;
        stateLedPointerDefined[i] = false;
    }
    for (int i=0; i<16; i++)
    {
        adiArray_[i]=0;
        adsArray_[i]=0;
    }
    for (int i=0; i<MAX_THUMB_VALUE; i++)
        thumbValue[i] = 0;

    keyStart_ = 0;
    keyEnd_ = 0;
    lastKey_ = 0;
    forceUpperCase_ = p_Main->getUpperCase();
    
    guiItemConfiguration = buttonConfig;
    panelSize_ = panelSize;
    runButtonDefined = false;
    powerButtonDefined = false;
    waitButtonDefined = false;
    clearButtonDefined = false;
    clearRunButtonDefined = false;
    clearResetButtonDefined = false;
    inButtonDefined = false;
    amButtonDefined = false;
    spinCtrlAdiDefined = false;
    spinCtrlAdiVoltDefined = false;
    spinCtrlAdsDefined = false;
    spinCtrlAdsVoltDefined = false;
    
    wxClientDC dc(this);
        
    for (std::vector<GuiItemConfiguration>::iterator button = guiItemConfiguration.begin (); button != guiItemConfiguration.end (); ++button)
    {
        xmlButtonDefined_ = true;
                
        switch (button->function)
        {
            case BUTTON_FUNC_BIT_INP:
                if (button->initup)
                    p_Computer->inpSwitch(button->input.portNumber[0] ,button->value&0x7);
                p_Computer->setInType(button->input.portNumber[0], BITSWITCH_INP, 0);
            break;

            case LED_FUNC_BIT_OUT:
                p_Computer->setOutType(button->output.portNumber[0], BITLED_OUT, 0);
            break;

            case LCD_TEXT_FUNC_BIT_OUT:
                p_Computer->setOutType(button->output.portNumber[0], BITTEXT_OUT, 0);
            break;

            case TIL_FUNC_OUT:
            case LCD_FUNC_OUT:
                p_Computer->setOutType(button->tilOutput.portNumber[0], TIL_OUT, 0);
            break;

            case BUTTON_FUNC_EF_SWITCH:
                p_Computer->setEfType(button->value-0x90+1, EFSWITCH, 0);
            break;
        }

        switch (button->type)
        {
            case SWITCH_BUTTON_VERTICAL:
            case SWITCH_BUTTON_VERTICAL_RED:
            case SWITCH_BUTTON_VERTICAL_GREEN:
            case SWITCH_BUTTON_HORIZONTAL:
            case PUSH_BUTTON_ROUND_RED:
            case PUSH_BUTTON_ROUND_BLACK:
            case PUSH_BUTTON_ROUND_RED_LARGE:
            case PUSH_BUTTON_ROUND_GREEN_LARGE:
            case ELF2K_POWER_BUTTON:
            case SWITCH_BUTTON_ORANGE:
            case SWITCH_BUTTON_YELLOW:
            case SWITCH_BUTTON_SQUARE_GREEN:
            case SWITCH_BUTTON_BLUE:
            case THUMB_MINUS_BUTTON:
            case THUMB_PLUS_BUTTON:
                button->switchButton = new SwitchButton(dc, button->type, wxColour(255, 255, 255), button->initup, button->position.x, button->position.y, button->label);
                switch (button->function)
                {
                    case BUTTON_FUNC_RUN:
                        runButton = button;
                        runButtonDefined = true;
                    break;

                    case BUTTON_FUNC_POWER:
                        powerButton = button;
                        powerButtonDefined = true;
                    break;

                    case BUTTON_FUNC_WAIT:
                        if (button->initup)
                            p_Computer->setWaitButtonState(1);
                        else
                            p_Computer->setWaitButtonState(0);
                        waitButton = button;
                        waitButtonDefined = true;
                    break;

                    case BUTTON_FUNC_STOP_SYS00:
                        p_Computer->setWaitButtonState(1);
                        waitButton = button;
                        waitButtonDefined = true;
                    break;

                    case BUTTON_FUNC_CLEAR:
                        clearButton = button;
                        clearButtonDefined = true;
                    break;

                    case BUTTON_FUNC_CLEAR_RUN:
                        clearRunButton = button;
                        clearRunButtonDefined = true;
                    break;

                    case BUTTON_FUNC_CLEAR_RESET:
                        clearResetButton = button;
                        clearResetButtonDefined = true;
                    break;

                    case BUTTON_FUNC_IN:
                    case BUTTON_FUNC_IN_SWITCH:
                    case BUTTON_FUNC_IN_INTERRUPT:
                        inButton = button;
                        inButtonDefined = true;
                    break;

                    case BUTTON_FUNC_AM:
                        amButton = button;
                        amButtonDefined = true;
                    break;

                    case BUTTON_FUNC_THUMB_PLUS:
                    case BUTTON_FUNC_THUMB_MINUS:
                        p_Computer->setThumbSwitch(0);
                    break;
                }
            break;

            case DIP_SWITCH_BUTTON:
                button->dipSwitchButton = new SwitchButton(dc, button->type, wxColour(255, 255, 255), button->initup, button->position.x, button->position.y, "");
            break;
                
            case ROT_SWITCH_BUTTON:
                button->rotButton = new RotButton(dc, 0, button->position.x, button->position.y);
            break;

            case ADI_SPINCTRL:
                spinCtrlAdiDefined = false;
                spinCtrlAdi = new wxSpinCtrl(this, 0x70, wxEmptyString, button->position, (button->size.x > 0 && button->size.y > 0) ? button->size : wxDefaultSize, wxSP_ARROW_KEYS, button->rangeLow, button->rangeHigh);
            break;

            case ADI_VOLT_SPINCTRL:
                spinCtrlAdiVoltDefined = false;
                spinCtrlAdiVolt = new wxSpinCtrl(this, 0x71, wxEmptyString, button->position, (button->size.x > 0 && button->size.y > 0) ? button->size : wxDefaultSize, wxSP_ARROW_KEYS, button->rangeLow, button->rangeHigh);
            break;

            case ADS_SPINCTRL:
                spinCtrlAdsDefined = false;
                spinCtrlAds = new wxSpinCtrl(this, 0x72, wxEmptyString, button->position, (button->size.x > 0 && button->size.y > 0) ? button->size : wxDefaultSize, wxSP_ARROW_KEYS, button->rangeLow, button->rangeHigh);
            break;

            case ADS_VOLT_SPINCTRL:
                spinCtrlAdsVoltDefined = false;
                spinCtrlAdsVolt = new wxSpinCtrl(this, 0x73, wxEmptyString, button->position, (button->size.x > 0 && button->size.y > 0) ? button->size : wxDefaultSize, wxSP_ARROW_KEYS, button->rangeLow, button->rangeHigh);
            break;
                
            case CPU_SLIDER:
                cpuSliderDefined = false;
                cpuSlider = new wxSlider(this, 0x75, 100, 1, 100, button->position, button->size, wxSL_HORIZONTAL);
            break;
                
            case PUSH_BUTTON:
            case PUSH_SWITCH_BUTTON:
            case PUSH_BUTTON_SMALL:
            case PUSH_BUTTON_RECTANGLE:
            case PUSH_BUTTON_RECTANGLE_SMALL:
//#if defined (__WXMAC__)
                if (button->function == BUTTON_FUNC_COIN)
                    button->hexButton = new HexButton(dc, button->type, button->position.x, button->position.y, p_Main->getCoinLogText( button->value), button->size, button->label2, button->icon, button->buttonFont,
                        button->keypadSize, button->keypadIconSize, button->keypadLabelPos, button->keypadLabel2Margin, button->keypadIconMargin);
                else
                    button->hexButton = new HexButton(dc, button->type, button->position.x, button->position.y, button->label, button->size, button->label2, button->icon, button->buttonFont,
                        button->keypadSize, button->keypadIconSize, button->keypadLabelPos, button->keypadLabel2Margin, button->keypadIconMargin);
//#else
//                button->windowsButton = new wxButton(this, button->value, button->label, button->position, button->size, 0, wxDefaultValidator, "");
//#endif
            break;

            case PUSH_BUTTON_FLEX:
                button->windowsButton = new wxButton(this, button->value, button->label, button->position, button->size, wxBU_LEFT, wxDefaultValidator, "");
            break;

            case PUSH_BUTTON_RED:
            case PUSH_BUTTON_ORANGE:
            case PUSH_BUTTON_YELLOW:
            case PUSH_BUTTON_GREEN:
            case PUSH_BUTTON_BLUE:
                button->hexButton = new HexButton(dc, button->type, button->position.x, button->position.y, button->label, button->size, button->label2, button->icon, button->buttonFont,
                        button->keypadSize, button->keypadIconSize, button->keypadLabelPos, button->keypadLabel2Margin, button->keypadIconMargin);
            break;

            case PUSH_BUTTON_PIO:
                button->hexButton = new HexButton(dc, button->type, button->position.x, button->position.y, button->label);
            break;

            case LED_SMALL_RED:
            case LED_REAL_RED:
            case LED_REAL_GREEN:
            case LED_REAL_ORANGE:
            case LED_LARGE_RED:
            case LED_LARGE_GREEN:
            case LED_LARGE_ORANGE:
            case LED_LARGE_COLOR:
            case LED_SMALL_RED_DISABLE:
                switch (button->function)
                {
                    case LED_FUNC_POWER:
                        powerLedPointer = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        powerLedPointerDefined = true;
                    break;
                    case LED_FUNC_STOP:
                        stopLedPointer = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        stopLedPointerDefined = true;
                    break;
                    case LED_FUNC_READY:
                        readyLedPointer = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        readyLedPointerDefined = true;
                    break;
                    case LED_FUNC_ERROR:
                        errorLedPointer = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        errorLedPointerDefined = true;
                    break;
                    case LED_FUNC_Q:
                        qLedPointer = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        qLedPointerDefined = true;
                    break;
                    case LED_FUNC_MN:
                        mnLedPointer = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        mnLedPointerDefined = true;
                    break;
                    case LED_FUNC_NB:
                        nbLedPointer = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        nbLedPointerDefined = true;
                    break;
                    case LED_FUNC_NIBBLE:
                        if (button->value >= 2)
                            button->value = 2-1;
                        nibbleLedPointer[button->value] = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        nibbleLedPointerDefined[button->value] = true;
                    break;
                    case LED_FUNC_MATH:
                        if (button->value >= 2)
                            button->value = 1;
                        mathLedPointer[button->value] = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        mathLedPointerDefined[button->value] = true;
                    break;
                    case LED_FUNC_BIT:
                    case LED_FUNC_BUTTON:
                    case LED_FUNC_SWITCH:
                        if (button->value >= MAX_BIT_LEDS)
                            button->value = MAX_BIT_LEDS -1;
                        ledPointer[button->value] = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        ledPointerDefined[button->value] = true;
                    break;
                    case LED_FUNC_BIT_OUT:
                        if (button->value >= 8)
                            button->value = 7;
                        ledOutPointer[button->output.portNumber[0]][button->value] = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        ledOutPointerDefined[button->output.portNumber[0]][button->value] = true;
                    break;
                    case LED_FUNC_ADDRESS:
                        if ((button->value+8) >= MAX_BIT_LEDS)
                            button->value = MAX_BIT_LEDS - 9;
                        ledPointer[button->value+8] = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        ledPointerDefined[button->value+8] = true;
                    break;
                    case LED_FUNC_CPUSTATE:
                        if (button->value >= MAX_CPU_STATE_LEDS)
                            button->value = MAX_CPU_STATE_LEDS -1;
                        stateLedPointer[button->value] = new Led(dc, button->position.x, button->position.y, button->type, button->reversePol);
                        stateLedPointerDefined[button->value] = true;
                    break;
                }
            break;
                
            case TIL_311:
                switch (button->function)
                {
                    case TIL_DATA:
                        dataPointer[button->value] = new Til311();
                        dataPointer[button->value]->init(dc, button->position.x, button->position.y);
                        tilDataPointerDefined[button->value] = true;
                        updateData_ = true;
                    break;

                    case TIL_FUNC_OUT:
                        tilOutPointer[button->tilOutput.portNumber[0]][button->value] = new Til311();
                        tilOutPointer[button->tilOutput.portNumber[0]][button->value]->init(dc, button->position.x, button->position.y);
                        tilOutPointerDefined[button->tilOutput.portNumber[0]][button->value] = true;
                        updateTilOut_[button->tilOutput.portNumber[0]] = true;
                    break;

                    case TIL_ADDRESS:
                        addressPointer[button->value] = new Til311();
                        addressPointer[button->value]->init(dc, button->position.x, button->position.y);
                        tilAddressPointerDefined[button->value]=true;
                        updateAddress_ = true;
                    break;

                    case TIL_MULTI:
                        multiPointer[button->value] = new Tilfull(FULL_TIL_313);
                        multiPointer[button->value]->init(dc, button->position.x, button->position.y);
                        tilMultiPointerDefined[button->value] = true;
                        updateMulti_[button->value] = true;
                    break;
                }
            break;
                
            case TIL_313:
                switch (button->function)
                {
                    case TIL_DATA:
                        dataPointer[button->value] = new Til313();
                        dataPointer[button->value]->init(dc, button->position.x, button->position.y);
                        tilDataPointerDefined[button->value] = true;
                        updateData_ = true;
                    break;

                    case TIL_FUNC_OUT:
                        tilOutPointer[button->tilOutput.portNumber[0]][button->value] = new Til313();
                        tilOutPointer[button->tilOutput.portNumber[0]][button->value]->init(dc, button->position.x, button->position.y);
                        tilOutPointerDefined[button->tilOutput.portNumber[0]][button->value] = true;
                        updateTilOut_[button->tilOutput.portNumber[0]] = true;
                    break;

                    case TIL_ADDRESS:
                        addressPointer[button->value] = new Til313();
                        addressPointer[button->value]->init(dc, button->position.x, button->position.y);
                        tilAddressPointerDefined[button->value]=true;
                        updateAddress_ = true;
                    break;

                    case TIL_MULTI:
                        multiPointer[button->value] = new Tilfull(FULL_TIL_313);
                        multiPointer[button->value]->init(dc, button->position.x, button->position.y);
                        tilMultiPointerDefined[button->value] = true;
                        updateMulti_[button->value] = true;
                    break;
                }
            break;

            case LCD_CD4056:
                tilOutPointer[button->tilOutput.portNumber[0]][button->value] = new Til313("cd4056");
                tilOutPointer[button->tilOutput.portNumber[0]][button->value]->init(dc, button->position.x, button->position.y);
                tilOutPointerDefined[button->tilOutput.portNumber[0]][button->value] = true;
                updateTilOut_[button->tilOutput.portNumber[0]] = true;
            break;
            
            case TIL_313_ITALIC:
                switch (button->function)
                {
                    case TIL_DATA:
                        dataPointer[button->value] = new Til313Italic(false);
                        dataPointer[button->value]->init(dc, button->position.x, button->position.y);
                        tilDataPointerDefined[button->value] = true;
                        updateData_ = true;
                    break;

                    case TIL_FUNC_OUT:
                        tilOutPointer[button->tilOutput.portNumber[0]][button->value] = new Til313Italic(false);

                        tilOutPointer[button->tilOutput.portNumber[0]][button->value]->init(dc, button->position.x, button->position.y);
                        tilOutPointerDefined[button->tilOutput.portNumber[0]][button->value] = true;
                        updateTilOut_[button->tilOutput.portNumber[0]] = true;
                    break;

                    case TIL_ADDRESS:
                        addressPointer[button->value] = new Til313Italic(false);
                        addressPointer[button->value]->init(dc, button->position.x, button->position.y);
                        tilAddressPointerDefined[button->value]=true;
                        updateAddress_ = true;
                    break;
                        
                    case TIL_MULTI:
                        multiPointer[button->value] = new Tilfull(FULL_TIL_313_ITALIC);
                        multiPointer[button->value]->init(dc, button->position.x, button->position.y);
                        tilMultiPointerDefined[button->value] = true;
                        updateMulti_[button->value] = true;
                    break;
                }
            break;

            case TIL_MAN2815:
                if (button->function == TIL_MULTI)
                {
                    multiPointer[button->value] = new TilMan2815();
                    multiPointer[button->value]->init(dc, button->position.x, button->position.y);
                    tilMultiPointerDefined[button->value] = true;
                    updateMulti_[button->value] = true;
                }
            break;

            case TIL_LCD:
                if (button->function == TIL_MULTI)
                {
                    multiPointer[button->value] = new TilLcd();
                    multiPointer[button->value]->init(dc, button->position.x, button->position.y);
                    tilMultiPointerDefined[button->value] = true;
                    updateMulti_[button->value] = true;
                }
            break;

            case TIL_LCD_DOT:
                if (button->function == TIL_MULTI)
                {
                    lcdColonPointer[button->value] = new TilLcdColon();
                    lcdColonPointer[button->value]->init(dc, button->position.x, button->position.y);
                    lcdColonPointerDefined[button->value] = true;
                    updateMulti_[button->value] = true;
                }
            break;

            case PANEL_PNG:
                if (button->useImageDir)
                    button->bitmapPointer = new wxBitmap(p_Main->getApplicationDir() + IMAGES_FOLDER + p_Main->getPathSep() + button->fileName, wxBITMAP_TYPE_PNG);
                else
                    button->bitmapPointer = new wxBitmap(button->dirName + button->fileName, wxBITMAP_TYPE_PNG);
            break;

            case PANEL_RECTANGLE:
            case PANEL_LINE:
            break;
        }
    }
    
    this->connectKeyEvent(this);
}

void Panel::resetThumbSwitches()
{
    bool thumbDefined = false;
    for (std::vector<GuiItemConfiguration>::iterator button = guiItemConfiguration.begin (); button != guiItemConfiguration.end (); ++button)
    {
        if (button->function == BUTTON_FUNC_THUMB_PLUS || button->function == BUTTON_FUNC_THUMB_MINUS)
        {
            thumbDefined = true;
            break;
        }
    }
    if (!thumbDefined)
        return;

    for (int i=0; i<MAX_THUMB_VALUE; i++)
        thumbValue[i] = 0;
    p_Computer->setThumbSwitch(0);
    Refresh();
}

void Panel::init()
{
}

void Panel::init(int WXUNUSED(computerType))
{
}

void Panel::connectKeyEvent(wxWindow* pclComponent)
{
  if(pclComponent)
  {
    pclComponent->Connect(wxID_ANY,
                          wxEVT_KEY_DOWN,
                          wxKeyEventHandler(Panel::onKeyDown),
                          (wxObject*) NULL,
                          this);
    pclComponent->Connect(wxID_ANY,
                          wxEVT_KEY_UP,
                          wxKeyEventHandler(Panel::onKeyUp),
                          (wxObject*) NULL,
                          this);
    pclComponent->Connect(wxID_ANY,
                          wxEVT_CHAR,
                          wxKeyEventHandler(Panel::onChar),
                          (wxObject*) NULL,
                          this);

    for (wxWindowList::compatibility_iterator node = pclComponent->GetChildren().GetFirst(); node; node = node->GetNext())
    {
      this->connectKeyEvent((wxWindow*)node->GetData());
    }
  }
}
 
void Panel::onPaint(wxPaintEvent&WXUNUSED(event))
{
    MachineScope scope(machine_);
    wxPaintDC dc(this);

#if defined(__WXMAC__)
    // The panel's bitmaps are 1x while the paint DC is 2x on a Retina display, and every
    // wxDC on macOS is a wxGCDC, so DrawBitmap/Blit go through wxGraphicsContext which
    // interpolates the 2x upscale - the panel looks soft/blurred. Disable interpolation
    // so the upscale is a crisp nearest-neighbour one.
    if (wxGraphicsContext* gc = dc.GetGraphicsContext())
        gc->SetInterpolationQuality(wxINTERPOLATION_NONE);
#endif

    // On the paint-handler path (macOS and Linux) the LED/segment setters only mark an item
    // dirty and ask for a refresh. Bring those items up to date here, on the GUI thread,
    // before the panel is painted from the item states below. Windows draws in the setter.
    if (videoPaintFromPaintHandler_)
        rePaintLeds(dc);

#if defined(__WXMAC__)
    // rePaintLeds() blits the dirty LED/TIL bitmaps. On macOS our wxGCDC DoStretchBlit
    // patch (dcgraph.cpp) forces ANTIALIAS_NONE for the blit but only restores it in the
    // XOR branch, so it leaks. The panel's labels are drawn below, after rePaintLeds, so
    // on frames where an item was dirty the labels were aliased and on others they were
    // antialiased - visible as the labels flickering at the LED update rate. Restore the
    // normal antialiasing now that the blits are done (interpolation stays NONE so the
    // 1x bitmaps keep their crisp nearest-neighbour upscale).
    if (wxGraphicsContext* gc = dc.GetGraphicsContext())
        gc->SetAntialiasMode(wxANTIALIAS_DEFAULT);
#endif

//    wxColour panelBg = p_Main->isDarkMode() ? p_Main->getGuiBackGround() : p_Main->getGuiTextColour(GUI_COL_WHITE);
    // Fixed colour from XML <background color="white_fixed"/>, otherwise follow the light/dark mode selector
    wxColour panelBg = (backgroundColorCode_ != -1) ? p_Main->getGuiTextColour(backgroundColorCode_)
                                                    : (p_Main->isDarkMode() ? *wxBLACK : *wxWHITE);
    dc.SetPen(panelBg);
    dc.SetBrush(panelBg);
    dc.DrawRectangle(0, 0, panelSize_.x, panelSize_.y);

    for (std::vector<GuiItemConfiguration>::iterator button = guiItemConfiguration.begin (); button != guiItemConfiguration.end (); ++button)
    {
        wxFont defaultFont;
        if (button->fontStyle == 1)
        {
            int scriptSize = button->textSize;
#if defined(__linux__)
            // Linux maps wxFONTFAMILY_SCRIPT to a wider cursive face (Z003 / URW Chancery) than
            // macOS Apple Chancery: the Mephisto Junior script label overflows the 232 px panel.
            // Shrink script labels that would not fit the remaining panel width on Linux only.
            if (button->type == PANEL_TEXT && button->position.x < panelSize_.x)
            {
                dc.SetFont(wxFont(scriptSize, wxFONTFAMILY_SCRIPT, wxFONTSTYLE_ITALIC, wxFONTWEIGHT_NORMAL));
                int available = panelSize_.x - button->position.x;
                int textWidth = dc.GetTextExtent(button->label).x;
                if (textWidth > available && textWidth > 0)
                    scriptSize = (scriptSize * available * 98) / (textWidth * 100);
            }
#endif
            defaultFont = wxFont(scriptSize, wxFONTFAMILY_SCRIPT, wxFONTSTYLE_ITALIC, wxFONTWEIGHT_NORMAL);
        }
        else
            defaultFont = wxFont(button->textSize, wxFONTFAMILY_DEFAULT, wxFONTSTYLE_NORMAL, wxFONTWEIGHT_BOLD);
        switch (button->type)
        {
            case PUSH_BUTTON_ROUND_RED:
            case PUSH_BUTTON_ROUND_BLACK:
            case PUSH_BUTTON_ROUND_RED_LARGE:
            case PUSH_BUTTON_ROUND_GREEN_LARGE:
            case SWITCH_BUTTON_VERTICAL:
            case SWITCH_BUTTON_VERTICAL_RED:
            case SWITCH_BUTTON_VERTICAL_GREEN:
            case SWITCH_BUTTON_HORIZONTAL:
            case ELF2K_POWER_BUTTON:
            case SWITCH_BUTTON_ORANGE:
            case SWITCH_BUTTON_YELLOW:
            case SWITCH_BUTTON_SQUARE_GREEN:
            case SWITCH_BUTTON_BLUE:
            case THUMB_MINUS_BUTTON:
            case THUMB_PLUS_BUTTON:
                button->switchButton->onPaint(dc);
            break;

            case DIP_SWITCH_BUTTON:
                button->dipSwitchButton->onPaint(dc);
            break;
                
            case ROT_SWITCH_BUTTON:
                button->rotButton->onPaint(dc);
            break;

            case PUSH_BUTTON:
            case PUSH_SWITCH_BUTTON:
            case PUSH_BUTTON_SMALL:
            case PUSH_BUTTON_RECTANGLE:
            case PUSH_BUTTON_RECTANGLE_SMALL:
//#if defined (__WXMAC__)
                button->hexButton->onPaint(dc);
//#endif
            break;

            case PUSH_BUTTON_RED:
            case PUSH_BUTTON_ORANGE:
            case PUSH_BUTTON_YELLOW:
            case PUSH_BUTTON_GREEN:
            case PUSH_BUTTON_BLUE:
            case PUSH_BUTTON_PIO:
                button->hexButton->onPaint(dc);
            break;

            case LED_SMALL_RED:
            case LED_REAL_RED:
            case LED_REAL_GREEN:
            case LED_REAL_ORANGE:
            case LED_LARGE_RED:
            case LED_LARGE_GREEN:
            case LED_LARGE_ORANGE:
            case LED_LARGE_COLOR:
            case LED_SMALL_RED_DISABLE:
                switch (button->function)
                {
                    case LED_FUNC_POWER:
                        powerLedPointer->onPaint(dc);
                    break;
                    case LED_FUNC_STOP:
                        stopLedPointer->onPaint(dc);
                    break;
                    case LED_FUNC_READY:
                        readyLedPointer->onPaint(dc);
                    break;
                    case LED_FUNC_ERROR:
                        errorLedPointer->onPaint(dc);
                    break;
                    case LED_FUNC_Q:
                        qLedPointer->onPaint(dc);
                    break;
                    case LED_FUNC_MN:
                        mnLedPointer->onPaint(dc);
                    break;
                    case LED_FUNC_NB:
                        nbLedPointer->onPaint(dc);
                    break;
                    break;
                    case LED_FUNC_NIBBLE:
                        nibbleLedPointer[button->value]->onPaint(dc);
                    break;
                    case LED_FUNC_MATH:
                        mathLedPointer[button->value]->onPaint(dc);
                    break;
                    case LED_FUNC_BIT:
                    case LED_FUNC_BUTTON:
                    case LED_FUNC_SWITCH:
                        ledPointer[button->value]->onPaint(dc);
                    break;
                    case LED_FUNC_BIT_OUT:
                        ledOutPointer[button->output.portNumber[0]][button->value]->onPaint(dc);
                    break;
                    case LED_FUNC_ADDRESS:
                        ledPointer[button->value+8]->onPaint(dc);
                    break;
                    case LED_FUNC_CPUSTATE:
                        stateLedPointer[button->value]->onPaint(dc);
                    break;
                }
            break;

            case PANEL_BIT_TEXT:
                dc.SetFont(defaultFont);
                if (bitTextStatus[button->output.portNumber[0]][button->value])
                {
                    if (button->systemColor2 == -1)
                        dc.SetTextForeground(button->color2);
                    else
                        dc.SetTextForeground(p_Main->getGuiTextColour(button->systemColor2));
                    dc.DrawText(button->label2, button->position.x, button->position.y);
                }
                else
                {
                    if (button->systemColor1 == -1)
                        dc.SetTextForeground(button->color1);
                    else
                        dc.SetTextForeground(p_Main->getGuiTextColour(button->systemColor1));
                    dc.DrawText(button->label, button->position.x, button->position.y);
                }
            break;

            case PANEL_PNG:
                dc.DrawBitmap(*button->bitmapPointer, button->position.x, button->position.y);
            break;

            case PANEL_RECTANGLE:
                dc.SetPen(wxPen(button->color1));
                dc.SetBrush(wxBrush(button->color1));
                dc.DrawRectangle(button->position.x, button->position.y, button->size.x, button->size.y);
            break;

            case PANEL_LINE:
            {
                // Rounded orthogonal leader: straight down from the label, across at
                // lineRun, then down at the DP. Two quarter-circle corners of lineRadius.
                int x1 = button->position.x, y1 = button->position.y;
                int x2 = button->size.x, y2 = button->size.y;
                int yr = button->lineRun;
                if (yr == 0)
                    yr = (y1 + y2) / 2;
                int r = (button->lineRadius > 0) ? button->lineRadius : 2;
                int dirX  = (x2 >= x1) ? 1 : -1;
                int dirY1 = (yr >= y1) ? 1 : -1;
                int dirY2 = (y2 >= yr) ? 1 : -1;
                int lenY1 = (yr > y1) ? (yr - y1) : (y1 - yr);
                int lenX  = (x2 > x1) ? (x2 - x1) : (x1 - x2);
                int lenY2 = (y2 > yr) ? (y2 - yr) : (yr - y2);
                if (r > lenY1) r = lenY1;
                if (r > lenY2) r = lenY2;
                if (r > lenX / 2) r = lenX / 2;

                wxPoint pts[24];
                int n = 0;
                pts[n++] = wxPoint(x1, y1);
                int ay = yr - dirY1 * r;
                pts[n++] = wxPoint(x1, ay);
                if (r > 0)
                {
                    int bx = x1 + dirX * r;
                    for (int i = 1; i <= 6; i++)
                    {
                        double t = (double)i / 6.0, mt = 1.0 - t;
                        pts[n++] = wxPoint((int)(mt * mt * x1 + 2 * mt * t * x1 + t * t * bx + 0.5),
                                           (int)(mt * mt * ay + 2 * mt * t * yr + t * t * yr + 0.5));
                    }
                }
                int cx = x2 - dirX * r;
                pts[n++] = wxPoint(cx, yr);
                if (r > 0)
                {
                    int dy = yr + dirY2 * r;
                    for (int i = 1; i <= 6; i++)
                    {
                        double t = (double)i / 6.0, mt = 1.0 - t;
                        pts[n++] = wxPoint((int)(mt * mt * cx + 2 * mt * t * x2 + t * t * x2 + 0.5),
                                           (int)(mt * mt * yr + 2 * mt * t * yr + t * t * dy + 0.5));
                    }
                }
                pts[n++] = wxPoint(x2, y2);
                wxColour lineColour = (button->systemColor1 == -1) ? button->color1
                                                                   : p_Main->getGuiTextColour(button->systemColor1);
                dc.SetPen(wxPen(lineColour, button->lineWidth > 0 ? button->lineWidth : 1));
                dc.DrawLines(n, pts);
            }
            break;

            case PANEL_TEXT:
            case THUMB_TEXT:
                if (button->systemColor1 == -1)
                    dc.SetTextForeground(button->color1);
                else
                    dc.SetTextForeground(p_Main->getGuiTextColour(button->systemColor1));
                dc.SetFont(defaultFont);
                if (button->type == PANEL_TEXT)
                    dc.DrawText(button->label, button->position.x, button->position.y + button->textOffsetY);
                else
                {
                    wxString value ="0";
                    if (button->value < MAX_THUMB_VALUE)
                        value.Printf("%01X", thumbValue[button->value]);
                    dc.DrawText(value, button->position.x, button->position.y);
                }
            break;
        }
    }
    for (std::vector<GuiItemConfiguration>::iterator button = guiItemConfiguration.begin (); button != guiItemConfiguration.end (); ++button)
    {
        switch (button->type)
        {
            case TIL_311:
            case TIL_313:
            case TIL_313_ITALIC:
            case TIL_MAN2815:
                switch (button->function)
                {
                    case TIL_DATA:
                        dataPointer[button->value]->onPaint(dc);
                    break;

                    case TIL_FUNC_OUT:
                        tilOutPointer[button->tilOutput.portNumber[0]][button->value]->onPaint(dc);
                    break;

                    case TIL_ADDRESS:
                        addressPointer[button->value]->onPaint(dc);
                    break;

                    case TIL_MULTI:
                        multiPointer[button->value]->onPaint(dc);
                    break;
                }
            break;

            case TIL_LCD:
                if (button->function == TIL_MULTI)
                    multiPointer[button->value]->onPaint(dc);
            break;

            case TIL_LCD_DOT:
                if (button->function == TIL_MULTI)
                    lcdColonPointer[button->value]->onPaint(dc);
            break;
                
            case LCD_CD4056:
                tilOutPointer[button->tilOutput.portNumber[0]][button->value]->onPaint(dc);
            break;
        }
    }
}

void Panel::refreshPanel()
{
    this->Refresh();
    this->Update();
}

void Panel::onChar(wxKeyEvent& event)
{
    MachineScope scope(machine_);
    if (p_Vt100[UART1] != NULL)
    {
        int key = event.GetKeyCode();
        if (!p_Vt100[UART1]->charPressed(event))
        {    
            if (forceUpperCase_ && key >= 'a' && key <= 'z')
                key -= 32;
            if (key > 255) key = 0;
            if (key !=0 && key < 128)
            {
                vtOut(key);
            }
        }
    }
    p_Computer->charEvent(event, event.GetKeyCode());
}

void Panel::vtOut(int value)
{
    if (keyEnd_ != keyStart_-1 ||(keyEnd_ ==25 && keyStart_ != 0))
    {
        keyBuffer_[keyEnd_++] = value;
        if (keyEnd_ == 26) keyEnd_ = 0;
//        p_Vt100[UART1]->dataAvailable();
        p_Computer->dataAvailable(UART1);
        if (value == 27) p_Vt100[UART1]->framingError(1);
    }
}

void Panel::onKeyDown(wxKeyEvent& event)
{
    MachineScope scope(machine_);
    int keycode;
    keycode = event.GetKeyCode();

    if (p_Vt100[UART1] != NULL)
    {
        if (keycode == lastKey_)
        {
            if (repeat_)
            {
                if (event.GetModifiers() != wxMOD_CONTROL || keycode != WXK_HOME || keycode != WXK_ESCAPE || keycode != WXK_SCROLL || keycode != WXK_TAB || keycode != WXK_RETURN)
                {
                    lastKey_ = keycode;
                    p_Vt100[UART1]->keyDownPressed(event);
                }
            }
        }
        else
        {
            lastKey_ = keycode;
            p_Vt100[UART1]->keyDownPressed(event);
        }
    }
    if (p_Main->checkFunctionKey(event))
        return;
    if (!p_Computer->keyDownExtended(keycode, event))
    {
        if (!p_Computer->keyDownPressed(keycode))
            event.Skip();
    }
}

void Panel::onKeyUp(wxKeyEvent& event)
{
    MachineScope scope(machine_);
    if (!functionKeyReleaseTwo_)
        p_Main->onKeyUp(event);
    functionKeyReleaseTwo_ = !functionKeyReleaseTwo_;

    if (p_Vt100[UART1] != NULL)
    {
        lastKey_ = 0;
        p_Vt100[UART1]->keyUpPressed();
    }
    if (!p_Computer->keyUpReleased(event.GetKeyCode(), event))
        event.Skip();
}

Byte Panel::getKey(Byte vtOut)
{
    if (keyStart_ == keyEnd_)
        return vtOut;
    vtOut = keyBuffer_[keyStart_++];
    if (keyStart_ == 26) keyStart_ = 0;
    if (keyStart_ != keyEnd_)
//        p_Vt100[UART1]->dataAvailable();
        p_Computer->dataAvailable(UART1);
    return vtOut;
}

void Panel::onMousePress(wxMouseEvent&event)
{
    MachineScope scope(machine_);
    int x, y;
    event.GetPosition(&x, &y);
    
    wxClientDC dc(this);

    for (std::vector<GuiItemConfiguration>::iterator button = guiItemConfiguration.begin (); button != guiItemConfiguration.end (); ++button)
    {
        switch (button->type)
        {
            case PUSH_BUTTON_ROUND_RED:
            case PUSH_BUTTON_ROUND_BLACK:
            case PUSH_BUTTON_ROUND_RED_LARGE:
            case PUSH_BUTTON_ROUND_GREEN_LARGE:
            case SWITCH_BUTTON_VERTICAL:
            case SWITCH_BUTTON_VERTICAL_RED:
            case SWITCH_BUTTON_VERTICAL_GREEN:
            case SWITCH_BUTTON_HORIZONTAL:
            case ELF2K_POWER_BUTTON:
            case SWITCH_BUTTON_ORANGE:
            case SWITCH_BUTTON_YELLOW:
            case SWITCH_BUTTON_SQUARE_GREEN:
            case SWITCH_BUTTON_BLUE:
            case THUMB_MINUS_BUTTON:
            case THUMB_PLUS_BUTTON:
                if (button->switchButton->onMousePress(dc, x, y))
                    executeMousePressFunction(button);
            break;
                
            case PUSH_BUTTON:
            case PUSH_SWITCH_BUTTON:
            case PUSH_BUTTON_SMALL:
            case PUSH_BUTTON_RECTANGLE:
            case PUSH_BUTTON_RECTANGLE_SMALL:
//#if defined (__WXMAC__)
                if (button->hexButton->onMousePress(dc, x, y))
                    executeMousePressFunction(button);
//#endif
            break;

            case PUSH_BUTTON_RED:
            case PUSH_BUTTON_ORANGE:
            case PUSH_BUTTON_YELLOW:
            case PUSH_BUTTON_GREEN:
            case PUSH_BUTTON_BLUE:
            case PUSH_BUTTON_PIO:
                if (button->hexButton->onMousePress(dc, x, y))
                    executeMousePressFunction(button);
            break;
        }
    }
}

void Panel::onMouseRelease(wxMouseEvent&event)
{
    MachineScope scope(machine_);
    int x, y;
    event.GetPosition(&x, &y);
    
    wxClientDC dc(this);

    for (std::vector<GuiItemConfiguration>::iterator button = guiItemConfiguration.begin (); button != guiItemConfiguration.end (); ++button)
    {
        switch (button->type)
        {
            case PUSH_BUTTON_ROUND_RED:
            case PUSH_BUTTON_ROUND_BLACK:
            case PUSH_BUTTON_ROUND_RED_LARGE:
            case PUSH_BUTTON_ROUND_GREEN_LARGE:
            case SWITCH_BUTTON_VERTICAL:
            case SWITCH_BUTTON_VERTICAL_RED:
            case SWITCH_BUTTON_VERTICAL_GREEN:
            case SWITCH_BUTTON_HORIZONTAL:
            case ELF2K_POWER_BUTTON:
            case SWITCH_BUTTON_ORANGE:
            case SWITCH_BUTTON_YELLOW:
            case SWITCH_BUTTON_SQUARE_GREEN:
            case SWITCH_BUTTON_BLUE:
                if (button->switchButton->onMouseRelease(dc, x, y))
                    executeMouseReleaseFunction(button);
            break;

            case DIP_SWITCH_BUTTON:
                if (button->dipSwitchButton->onMouseRelease(dc, x, y))
                    executeMouseReleaseFunction(button);
            break;
                
            case ROT_SWITCH_BUTTON:
                if (button->rotButton->onMouseLeftRelease(dc, x, y))
                    executeMouseReleaseFunction(button);
            break;

            case PUSH_BUTTON:
            case PUSH_SWITCH_BUTTON:
            case PUSH_BUTTON_SMALL:
            case PUSH_BUTTON_RECTANGLE:
            case PUSH_BUTTON_RECTANGLE_SMALL:
//#if defined (__WXMAC__)
                if (button->hexButton->onMouseRelease(dc, x, y))
                    executeMouseReleaseFunction(button);
//#endif
            break;

            case PUSH_BUTTON_RED:
            case PUSH_BUTTON_ORANGE:
            case PUSH_BUTTON_BLUE:
            case PUSH_BUTTON_YELLOW:
            case PUSH_BUTTON_GREEN:
            case PUSH_BUTTON_PIO:
                if (button->hexButton->onMouseRelease(dc, x, y))
                    executeMouseReleaseFunction(button);
            break;
        }
    }

    // blitting the new state only draws where the new artwork is opaque, and a switch
    // artwork has transparent areas that move between states (the knob, the white top),
    // so the pixels it vacated are left behind. Repaint from the item states to erase them.
    Refresh();
}

void Panel::onMouseRightRelease(wxMouseEvent&event)
{
    MachineScope scope(machine_);
    int x, y;
    event.GetPosition(&x, &y);
    
    wxClientDC dc(this);

    for (std::vector<GuiItemConfiguration>::iterator button = guiItemConfiguration.begin (); button != guiItemConfiguration.end (); ++button)
    {
        switch (button->type)
        {
            case ROT_SWITCH_BUTTON:
                if (button->rotButton->onMouseRightRelease(dc, x, y))
                    executeMouseRightReleaseFunction(button);
            break;

            case SWITCH_BUTTON_VERTICAL:
            case SWITCH_BUTTON_HORIZONTAL:
                if (button->switchButton->onMouseRelease(dc, x, y))
                    executeMouseReleaseFunction(button);
            break;
        }
    }
}

void Panel::executeMousePressFunction(std::vector<GuiItemConfiguration>::iterator button)
{
    if (!button->actOnPress)
        return;
    
    switch (button->function)
    {
        case BUTTON_FUNC_IN:
            p_Computer->onInButtonPress(IN_BUTTON_PUSH);
        break;

        case BUTTON_FUNC_IN_SWITCH:
            p_Computer->onInButtonPress(IN_BUTTON_SWITCH);
        break;
            
        case BUTTON_FUNC_IN_INTERRUPT:
            p_Computer->onInButtonPress(IN_BUTTON_PUSH);
            p_Computer->requestInterrupt(INTERRUPT_TYPE_INPUT, true, picInterruptNumber_);
        break;

        case BUTTON_FUNC_COIN:
            p_Computer->insertCoin(button->value);
            
        break;

        case BUTTON_FUNC_CT2425:
            p_Computer->answerCall();
        break;

        case BUTTON_FUNC_HEX:
            p_Computer->charEvent(button->value);
            p_Computer->onNumberKeyDown(button->value);
        break;

        case BUTTON_FUNC_AM:
            p_Computer->onAmButtonPress();
        break;

        case BUTTON_FUNC_EF:
            if (button->rangeLow != -1)
            {
                for (int ef=button->rangeLow; ef<=button->rangeHigh; ef++)
                    p_Computer->onEfKeyDown(ef);
            }
            else
                p_Computer->onEfKeyDown(button->value);
        break;

        case BUTTON_FUNC_RUN:
            p_Computer->onRunButtonPress(false);
        break;

        case BUTTON_FUNC_CLEAR_RESET:
            p_Computer->onClearResetButtonPress();
        break;

        case BUTTON_FUNC_THUMB_PLUS:
            if (button->value < MAX_THUMB_VALUE)
            {
                thumbValue[button->value]++;
                thumbValue[button->value] &= 0xf;
            }
            p_Computer->setThumbSwitch((thumbValue[1] << 4) + thumbValue[0]);
        break;

        case BUTTON_FUNC_THUMB_MINUS:
            if (button->value < MAX_THUMB_VALUE)
            {
                thumbValue[button->value]--;
                thumbValue[button->value] &= 0xf;
            }
            p_Computer->setThumbSwitch((thumbValue[1] << 4) + thumbValue[0]);
        break;

        default:
            executeMouseLeftFunction(button);
        break;
    }
}

void Panel::executeMouseReleaseFunction(std::vector<GuiItemConfiguration>::iterator button)
{
    if (!button->actOnRelease)
        return;
   
    switch (button->function)
    {
        case BUTTON_FUNC_IN:
        case BUTTON_FUNC_IN_SWITCH:
        case BUTTON_FUNC_IN_INTERRUPT:
            p_Computer->onInButtonRelease();
        break;
            
        case BUTTON_FUNC_HEX:
            p_Computer->keyUpReleased(button->value);
            p_Computer->onNumberKeyUp();
        break;

        case BUTTON_FUNC_AM:
            p_Computer->onAmButtonRelease();
        break;

        case BUTTON_FUNC_EF:
            if (button->rangeLow != -1)
            {
                for (int ef=button->rangeLow; ef<=button->rangeHigh; ef++)
                    p_Computer->onEfKeyUp(ef);
            }
            else
                p_Computer->onEfKeyUp(button->value);
        break;

        case BUTTON_FUNC_RUN:
            if (button->type >= PUSH_SWITCH_BUTTON)
                p_Computer->onRunButtonRelease();
            else
                p_Computer->onRunButtonPress(false);
        break;

        case BUTTON_FUNC_CLEAR_RESET:
            p_Computer->onClearButtonRelease();
        break;

        default:
            executeMouseLeftFunction(button);
        break;
    }
}

void Panel::executeMouseLeftFunction(std::vector<GuiItemConfiguration>::iterator button)
{
    switch (button->function)
    {
        case BUTTON_FUNC_CARD:
            p_Computer->cardButton(button->value);
        break;

        case BUTTON_FUNC_LOAD:
            p_Computer->onLoadButton(button->type >= PUSH_BUTTON);
        break;

        case BUTTON_FUNC_LOAD_SYS00:
            p_Computer->onLoadSys00Button();
        break;

        case BUTTON_FUNC_READ:
            p_Computer->onReadButton();
        break;

        case BUTTON_FUNC_CARDSWITCH:
            p_Computer->onCardButtonSwitch();
        break;

        case BUTTON_FUNC_NANO_MONITOR:
            p_Computer->onNanoMonitor();
        break;

        case BUTTON_FUNC_STOP:
            p_Main->stopComputer();
        break;

        case BUTTON_FUNC_POWER:
            p_Computer->onPowerButton();
        break;

        case BUTTON_FUNC_WAIT:
            p_Computer->onWaitButton();
        break;

        case BUTTON_FUNC_STOP_SYS00:
            p_Computer->setWaitButtonState(0);
        break;

        case BUTTON_FUNC_RESET:
            p_Computer->onResetButton();
        break;
            
        case BUTTON_FUNC_SUPER_MONITOR:
            p_Computer->onMonitor();
        break;

        case BUTTON_FUNC_CLEAR:
            p_Computer->onClearButton();
        break;

        case BUTTON_FUNC_CLEAR_RUN:
            p_Computer->onClearSwitch();
        break;

        case BUTTON_FUNC_CLEAR_SYS00:
            p_Computer->onClearSys00Button();
        break;

        case BUTTON_FUNC_ST_SYS00:
            p_Computer->onStSys00Button();
        break;

        case BUTTON_FUNC_RS_SYS00:
            p_Computer->onRsSys00Button();
        break;

        // System 00 manual test/programming panel (MN, R-Select, Bus-Select,
        // 0-7 switches, R1/R0 byte select, and the WIN/WP/WR/WM write push
        // buttons). All write handlers are gated behind MN in Computer.
        case BUTTON_FUNC_MN:
            p_Computer->onMnButton();
        break;

        case BUTTON_FUNC_REG_SEL:
            p_Computer->onRegSelButton(button->value & 0x3);
        break;

        case BUTTON_FUNC_BUS_SEL:
            p_Computer->onBusSelButton(button->value & 0x7);
        break;

        case BUTTON_FUNC_BIT_SYS00:
            p_Computer->onSys00BitSwitch(button->value & 0x7);
        break;

        case BUTTON_FUNC_R1_SYS00:
            p_Computer->onSys00R1Button();
        break;

        case BUTTON_FUNC_R0_SYS00:
            p_Computer->onSys00R0Button();
        break;

        case BUTTON_FUNC_WIN_SYS00:
            p_Computer->onWinSys00Button();
        break;

        case BUTTON_FUNC_WP_SYS00:
            p_Computer->onWpSys00Button();
        break;

        case BUTTON_FUNC_WR_SYS00:
            p_Computer->onWrSys00Button();
        break;

        case BUTTON_FUNC_WM_SYS00:
            p_Computer->onWmSys00Button();
        break;

        case BUTTON_FUNC_RPT_SYS00:
            p_Computer->onRptSys00Button();
        break;

        case BUTTON_FUNC_CM_SYS00:
            p_Computer->onCmSys00Button();
        break;

        case BUTTON_FUNC_PX_SYS00:
            p_Computer->onPxSys00Button();
        break;

        case BUTTON_FUNC_STEP:
            p_Computer->onSingleStep();
        break;

        case BUTTON_FUNC_VELF:
            p_Computer->switchBootStrap();
        break;

        case BUTTON_FUNC_BIT:
            p_Computer->dataSwitch(button->value&0x7);
        break;
            
        case BUTTON_FUNC_BIT_INP:
            p_Computer->inpSwitch(button->input.portNumber[0], button->value&0x7);
        break;

        case BUTTON_FUNC_EF_SWITCH:
            p_Computer->efSwitch((button->value-0x90)&0x3);
        break;

        case BUTTON_FUNC_MP:
            p_Computer->onMpButton();
        break;

        case BUTTON_FUNC_SUPER_MP:
            p_Computer->onMpSuperButton();
        break;

        case BUTTON_FUNC_NVRAM_DISABLE:
            p_Computer->onRamButton();
        break;
            
        case BUTTON_FUNC_DIPMP:
            p_Computer->onMpButton(button->value&0x3);
        break;

        case BUTTON_FUNC_EMS:
            p_Computer->onEmsButton(button->value, true);
        break;

        case BUTTON_FUNC_PAUSE:
            p_Computer->onPause();
        break;
            
        case BUTTON_FUNC_RUN0:
            p_Computer->onRunButtonPress(true);
        break;

        case BUTTON_FUNC_F_S_CLOCK:
            fastClock_ = !fastClock_;
            clockChange();
        break;

        case BUTTON_FUNC_DATA_IO:
            p_Computer->onDataIoSwitch();
        break;

        default:
        break;
    }
}

void Panel::executeMouseRightReleaseFunction(std::vector<GuiItemConfiguration>::iterator button)
{
    if (!button->actOnRelease)
        return;
    
    switch (button->function)
    {
        case BUTTON_FUNC_EMS:
            p_Computer->onEmsButton(button->value, false);
        break;

        default:
        break;
    }
}

void Panel::ledTimeout()
{
    if (videoPaintFromPaintHandler_)
        p_Main->guiRefreshPanel();
    else
        CallAfter(&Panel::ledTimeoutGui);
}

void Panel::ledTimeoutGui()
{
    wxClientDC dc(this);
    rePaintLeds(dc);
}

void Panel::rePaintLeds(wxDC& dc)
{
    updateReadyLed(dc);
    updateStopLed(dc);
    updatePowerLed(dc);
    updateErrorLed(dc);
    updateQLed(dc);
    updateMnLed(dc);
    updateNbLed(dc);
    for (int i=0; i<2; i++)
    {
        if (nibbleLedPointerDefined[i])
            updateNibbleLed(dc, i);
        if (mathLedPointerDefined[i])
            updateMathLed(dc, i);
    }
    for (int i=0; i<MAX_BIT_LEDS; i++)
    {
        if (ledPointerDefined[i])
            updateLed(dc, i);
    }
    for (int output=0; output<8; output++)
    {
        for (int i=0; i<8; i++)
        {
            if (ledOutPointerDefined[output][i])
                updateOutLed(dc, output, i);
        }
        updateTilOut(dc, output);
    }
    for (int i=0; i<MAX_CPU_STATE_LEDS; i++)
    {
        if (stateLedPointerDefined[i])
            updateStateLed(dc, i);
    }
    for (int i=0; i<MAX_MULTI_TIL; i++)
    {
        updateSeg(dc, i);
        updateMulti(dc, i);
    }
    updateData(dc);
    updateDp313Italic(dc);
    updateAddress(dc);
}

void Panel::setLedMs(long ms)
{
    ms_ = ms;
}

// Immediate repaint of one item, called by the setters when ms_ == 0. On the paint-handler
// path the GUI thread repaints the panel; otherwise the item is drawn on a client DC here.
void Panel::refreshItem(void (Panel::*update)(wxDC&))
{
    if (videoPaintFromPaintHandler_)
        p_Main->guiRefreshPanel();
    else
    {
        wxClientDC dc(this);
        (this->*update)(dc);
    }
}

void Panel::refreshItem(void (Panel::*update)(wxDC&, int), int i)
{
    if (videoPaintFromPaintHandler_)
        p_Main->guiRefreshPanel();
    else
    {
        wxClientDC dc(this);
        (this->*update)(dc, i);
    }
}

void Panel::refreshItem(void (Panel::*update)(wxDC&, int, int), int output, int i)
{
    if (videoPaintFromPaintHandler_)
        p_Main->guiRefreshPanel();
    else
    {
        wxClientDC dc(this);
        (this->*update)(dc, output, i);
    }
}

// Front-panel switch state, same split as refreshItem(): when painting is deferred, only
// the state changes and the GUI thread repaints the panel from the item states; otherwise
// the switch is blitted here on the calling thread as before.
void Panel::refreshSwitchItem(SwitchButton* button, bool state)
{
    if (button == NULL)
        return;

    if (videoPaintFromPaintHandler_)
    {
        button->setState(state);
        p_Main->guiRefreshPanel();
    }
    else
    {
        wxClientDC dc(this);
        button->setState(dc, state);
    }
}

// Switch enable state, with the same paint-handler split as refreshSwitchItem().
void Panel::refreshSwitchEnableItem(SwitchButton* button, bool enabled)
{
    if (button == NULL)
        return;

    if (videoPaintFromPaintHandler_)
    {
        button->enable(enabled);
        p_Main->guiRefreshPanel();
    }
    else
    {
        wxClientDC dc(this);
        button->enable(dc, enabled);
    }
}

void Panel::updateReadyLed(wxDC& dc)
{
    if (updateReadyLed_)
    {
        readyLedPointer->setStatus(dc, readyLedStatus);
        updateReadyLed_ = false;
    }
}

void Panel::setReadyLed(int status)
{
    if (!readyLedPointerDefined)
        return;
    
    if (readyLedStatus != status)
    {
        readyLedStatus = status;
        updateReadyLed_ = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateReadyLed);
    }
}

void Panel::setStopLed(int status)
{
    if (!stopLedPointerDefined)
        return;

    if (stopLedStatus != status)
    {
        stopLedStatus = status;
        updateStopLed_ = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateStopLed);
    }
}

void Panel::updateStopLed(wxDC& dc)
{
    if (updateStopLed_)
    {
        stopLedPointer->setStatus(dc, stopLedStatus);
        updateStopLed_ = false;
    }
}

void Panel::setMnLed(int status)
{
    if (!mnLedPointerDefined)
        return;

    if (mnLedStatus != status)
    {
        mnLedStatus = status;
        updateMnLed_ = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateMnLed);
    }
}

void Panel::updateMnLed(wxDC& dc)
{
    if (updateMnLed_)
    {
        mnLedPointer->setStatus(dc, mnLedStatus);
        updateMnLed_ = false;
    }
}

void Panel::setNbLed(int status)
{
    if (!nbLedPointerDefined)
        return;

    if (nbLedStatus != status)
    {
        nbLedStatus = status;
        updateNbLed_ = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateNbLed);
    }
}

void Panel::updateNbLed(wxDC& dc)
{
    if (updateNbLed_)
    {
        nbLedPointer->setStatus(dc, nbLedStatus);
        updateNbLed_ = false;
    }
}

void Panel::setPowerLed(int status)
{
    if (!powerLedPointerDefined)
        return;
    
    if (powerLedStatus != status)
    {
        powerLedStatus = status;
        updatePowerLed_ = true;
        if (ms_ == 0)
            refreshItem(&Panel::updatePowerLed);
    }
}

void Panel::updatePowerLed(wxDC& dc)
{
    if (updatePowerLed_)
    {
        powerLedPointer->setStatus(dc, powerLedStatus);
        updatePowerLed_ = false;
    }
}

void Panel::setErrorLed(int status)
{
    if (!errorLedPointerDefined)
        return;
    
    if (errorLedStatus != status)
    {
        errorLedStatus = status;
        updateErrorLed_ = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateErrorLed);
    }
}

void Panel::updateErrorLed(wxDC& dc)
{
    if (updateErrorLed_)
    {
        errorLedPointer->setStatus(dc, errorLedStatus);
        updateErrorLed_ = false;
    }
}

void Panel::setQLed(int status)
{
    if (!qLedPointerDefined)
        return;
    
    if (qLedStatus != status)
    {
        qLedStatus = status;
        updateQLed_ = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateQLed);
    }
}

void Panel::updateQLed(wxDC& dc)
{
    if (updateQLed_)
    {
        qLedPointer->setStatus(dc, qLedStatus);
        updateQLed_ = false;
    }
}

void Panel::setLed(int i, int status)
{
    if (!ledPointerDefined[i])
        return;

    if (ledStatus[i] != status)
    {
        ledStatus[i] = status;
        updateLed_[i] = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateLed, i);
    }
}

void Panel::updateLed(wxDC& dc, int i)
{
    if (updateLed_[i])
    {
        ledPointer[i]->setStatus(dc, ledStatus[i]);
        updateLed_[i] = false;
    }
}

void Panel::refreshLed(wxDC& dc, int i)
{
    ledPointer[i]->setStatus(dc, ledStatus[i]);
    updateLed_[i] = false;
}

void Panel::setOutLeds(int output, Byte value)
{
    Byte status;
    for (int led=0; led<8; led++)
    {
        status = value & 1;
        value = value >> 1;
        if (ledOutPointerDefined[output][led])
        {
            if (ledOutStatus[output][led] != status)
            {
                ledOutStatus[output][led] = status;
                updateOutLed_[output][led] = true;
                if (ms_ == 0)
                    refreshItem(&Panel::updateOutLed, output, led);
            }
        }
    }
}

void Panel::setOutText(int output, Byte value)
{
    bool refreshPanel = false;
    for (int textBit=0; textBit<8; textBit++)
    {
        if (bitTextStatus[output][textBit] != (value & 1))
        {
            bitTextStatus[output][textBit] = value & 1;
            refreshPanel = true;
        }
        value = value >> 1;
    }
    if (refreshPanel)
        this->Refresh();
}

void Panel::updateOutLed(wxDC& dc, int output, int i)
{
    if (updateOutLed_[output][i])
    {
        ledOutPointer[output][i]->setStatus(dc, ledOutStatus[output][i]);
        updateOutLed_[output][i] = false;
    }
}

void Panel::refreshOutLed(wxDC& dc, int output, int i)
{
    ledOutPointer[output][i]->setStatus(dc, ledOutStatus[output][i]);
    updateOutLed_[output][i] = false;
}

void Panel::setNibbleLed(int i, int status)
{
    if (!nibbleLedPointerDefined[i])
        return;
    
    if (nibbleLedStatus[i] != status)
    {
        nibbleLedStatus[i] = status;
        updateNibbleLed_[i] = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateNibbleLed, i);
    }
}

void Panel::updateNibbleLed(wxDC& dc, int i)
{
    if (updateNibbleLed_[i])
    {
        nibbleLedPointer[i]->setStatus(dc, nibbleLedStatus[i]);
        updateNibbleLed_[i] = false;
    }
}

void Panel::setMathLed(int i, int status)
{
    if (!mathLedPointerDefined[i])
        return;
    
    if (mathLedStatus[i] != status)
    {
        mathLedStatus[i] = status;
        updateMathLed_[i] = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateMathLed, i);
    }
}

void Panel::updateMathLed(wxDC& dc, int i)
{
    if (updateMathLed_[i])
    {
        mathLedPointer[i]->setStatus(dc, mathLedStatus[i]);
        updateMathLed_[i] = false;
    }
}

void Panel::setStateLed(int i, int status)
{
    if (!stateLedPointerDefined[i])
        return;

    if (stateLedStatus[i] != status)
    {
        stateLedStatus[i] = status;
        updateStateLed_[i] = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateStateLed, i);
    }
}

void Panel::updateStateLed(wxDC& dc, int i)
{
    if (updateStateLed_[i])
    {
        stateLedPointer[i]->setStatus(dc, stateLedStatus[i]);
        updateStateLed_[i] = false;
    }
}

void Panel::setTilOut(int output, Byte value)
{
    if (tilOutStatus[output] != value)
    {
        tilOutStatus[output] = value;
        updateTilOut_[output] = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateTilOut, output);
    }
}

void Panel::updateTilOut(wxDC& dc, int output)
{
    if (updateTilOut_[output])
    {
        if (tilOutPointerDefined[output][0])
            tilOutPointer[output][0]->update(dc,tilOutStatus[output]&15);
        if (tilOutPointerDefined[output][1])
            tilOutPointer[output][1]->update(dc,(tilOutStatus[output]>>4)&15);
        updateTilOut_[output] = false;
    }
}

void Panel::showData(Byte value)
{
    if (dataStatus != value)
    {
        dataStatus = value;
        updateData_ = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateData);
    }
}

void Panel::updateData(wxDC& dc)
{
    if (updateData_)
    {
        if (tilDataPointerDefined[0])
            dataPointer[0]->update(dc,(dataStatus>>4)&15);
        if (tilDataPointerDefined[1])
            dataPointer[1]->update(dc, dataStatus&15);
        updateData_ = false;
    }
}

void Panel::showDp313Italic(bool status, int i)
{
    if (!tilDataPointerDefined[i])
        return;

    if (dpStatus[i] != status)
    {
        dpStatus[i] = status;
        updateDp313_[i] = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateDp313Italic);
    }
}

void Panel::turnOff313Italic(bool status)
{
    wxClientDC dc(this);
    if (tilDataPointerDefined[0])
        dataPointer[0]->turnOff(dc, status);
    if (tilDataPointerDefined[1])
        dataPointer[1]->turnOff(dc, status);
    if (tilAddressPointerDefined[0])
        addressPointer[0]->turnOff(dc, status);
    if (tilAddressPointerDefined[1])
        addressPointer[1]->turnOff(dc, status);
    if (tilAddressPointerDefined[2])
        addressPointer[2]->turnOff(dc, status);
    if (tilAddressPointerDefined[3])
        addressPointer[3]->turnOff(dc, status);
}

void Panel::updateDp313Italic(wxDC& dc)
{
    for (int i=0; i<MAX_DATA_TIL; i++)
    {
        if (updateDp313_[i])
        {
            dataPointer[i]->dp(dc, dpStatus[i]);
            updateDp313_[i] = false;
        }
    }
}

void Panel::showSeg(int number, Byte value)
{
    if (segStatus[number] != value)
    {
        segStatus[number] = value;
        updateSeg_[number] = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateSeg, number);
    }
}

void Panel::updateSeg(wxDC& dc, int number)
{
    if (updateSeg_[number])
    {
        segPointer[number]->update(dc, segStatus[number], number);
        updateSeg_[number] = false;
    }
}

void Panel::showMulti(int number, Word value)
{
    if (!tilMultiPointerDefined[number] && !lcdColonPointerDefined[number])
        return;
    
    if (multiStatus[number] != value)
    {
        multiStatus[number] = value;
        updateMulti_[number] = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateMulti, number);
    }
}

void Panel::updateMulti(wxDC& dc, int number)
{
    if (updateMulti_[number])
    {
        if (tilMultiPointerDefined[number])
            multiPointer[number]->update(dc, multiStatus[number], number);
        if (lcdColonPointerDefined[number])
            lcdColonPointer[number]->update(dc, multiStatus[number], number);
        updateMulti_[number] = false;
    }
}

void Panel::showAddress(Word address)
{
    if (addressStatus != address)
    {
        addressStatus = address;
        updateAddress_ = true;
        if (ms_ == 0)
            refreshItem(&Panel::updateAddress);
    }
}

void Panel::updateAddress(wxDC& dc)
{
    if (updateAddress_)
    {
        if (tilAddressPointerDefined[0])
            addressPointer[0]->update(dc, addressStatus>>12);
        if (tilAddressPointerDefined[1])
            addressPointer[1]->update(dc,(addressStatus>>8)&15);
        if (tilAddressPointerDefined[2])
            addressPointer[2]->update(dc,(addressStatus>>4)&15);
        if (tilAddressPointerDefined[3])
            addressPointer[3]->update(dc, addressStatus&15);
        updateAddress_ = false;
    }
}

void Panel::inUp()
{
}

void Panel::inDown()
{
}

void Panel::inSetState(bool state)
{
    if (!inButtonDefined)
        return;

    refreshSwitchItem(inButton->switchButton, state);
}

void Panel::amSetState(bool state)
{
    if (!amButtonDefined)
        return;

    refreshSwitchItem(amButton->switchButton, state);
}

void Panel::clearSetState(bool state)
{
    if (!clearButtonDefined)
        return;

    refreshSwitchItem(clearButton->switchButton, state);
}

void Panel::clearResetSetState(bool state)
{
    if (!clearResetButtonDefined)
        return;

    refreshSwitchItem(clearResetButton->switchButton, state);
}

//void Panel::resetSetState(bool state)
//{
//#if defined(__WXMAC__)
//    p_Main->guiRefreshPanel();
//#else
//    wxClientDC dc(this);
//    resetSwitchButton->setState(dc, state);
//#endif
//}

void Panel::waitSetState(bool state)
{
    if (!waitButtonDefined)
        return;

    refreshSwitchItem(waitButton->switchButton, state);
}

void Panel::runSetState(bool state)
{
    if (!runButtonDefined)
        return;

    refreshSwitchItem(runButton->switchButton, state);
}

void Panel::powerSetState(bool state)
{
    if (!powerButtonDefined)
        return;

    refreshSwitchItem(powerButton->switchButton, state);
}

void Panel::releaseButtonOnScreen(HexButton* buttonPoint)
{
    wxClientDC dc(this);
    
    buttonPoint->releaseButtonOnScreen(dc);
}

void Panel::onAdsChannel(wxSpinEvent&event)
{
    if (spinCtrlAdsVoltDefined)
        spinCtrlAdsVolt->SetValue(adsArray_[event.GetPosition()]);
}

void Panel::onAdsVolt(wxSpinEvent&event)
{
    if (spinCtrlAdsDefined)
        adsArray_[spinCtrlAds->GetValue()] = event.GetPosition();
}

void Panel::onAdsChannelText(wxCommandEvent&WXUNUSED(event))
{
    if (spinCtrlAdsVoltDefined && spinCtrlAdsDefined)
        spinCtrlAdsVolt->SetValue(adsArray_[spinCtrlAds->GetValue()]);
}

void Panel::onAdsVoltText(wxCommandEvent&WXUNUSED(event))
{
    if (spinCtrlAdsVoltDefined && spinCtrlAdsDefined)
        adsArray_[spinCtrlAds->GetValue()] = spinCtrlAdsVolt->GetValue();
}

void Panel::onAdiChannel(wxSpinEvent&event)
{
    if (spinCtrlAdiVoltDefined)
        spinCtrlAdiVolt->SetValue(adiArray_[event.GetPosition()]);
}

void Panel::onAdiVolt(wxSpinEvent&event)
{
    if (spinCtrlAdiDefined)
        adiArray_[spinCtrlAdi->GetValue()] = event.GetPosition();
}

void Panel::onAdiChannelText(wxCommandEvent&WXUNUSED(event))
{
    if (spinCtrlAdiVoltDefined && spinCtrlAdiDefined)
        spinCtrlAdiVolt->SetValue(adiArray_[spinCtrlAdi->GetValue()]);
}

void Panel::onAdiVoltText(wxCommandEvent&WXUNUSED(event))
{
    if (spinCtrlAdiVoltDefined && spinCtrlAdiDefined)
        adiArray_[spinCtrlAdi->GetValue()] = spinCtrlAdiVolt->GetValue();
}

void Panel::setAds(int i, int val)
{
    if (spinCtrlAdsDefined)
        adsArray_[i] = val;
}

bool Panel::isAdsDefined()
{
    return spinCtrlAdsDefined;
}

int Panel::getAds(int i)
{
    return adsArray_[i];
}

void Panel::setAdi(int i, int val)
{
    if (spinCtrlAdiDefined)
        adiArray_[i] = val;
}

bool Panel::isAdiDefined()
{
    return spinCtrlAdiDefined;
}

int Panel::getAdi(int i)
{
    return adiArray_[i];
}

void Panel::onClockChange(wxScrollEvent&event)
{
    MachineScope scope(machine_);
    double percentage = (double)event.GetPosition()/100;

    if (sliderValue_ != percentage)
    {
        sliderValue_ = percentage;
        clockChange();
    }
}

void Panel::clockChange()
{
    wxString clockStr;
    double sliderVal;
    
    sliderVal = sliderValue_;
    if (!fastClock_)
    {
        if (sliderVal < 0.02)
            sliderVal = 0.00235294;
        else
            if (sliderVal < 0.03)
                sliderVal = 0.015;

        p_Computer->setClockRate((double)0.017*sliderVal);
        clockStr.Printf ("%1.5f", (double)0.017*sliderVal);
    }
    else
    {
        if (sliderVal < 0.03)
            sliderVal = 0.02424242;
        
        p_Computer->setClockRate((double)0.33*sliderVal);
        clockStr.Printf ("%1.3f", (double)0.33*sliderVal);
    }

    p_Main->setClockTextCtrl(clockStr);
}

BEGIN_EVENT_TABLE(PanelFrame, wxFrame)
    EVT_CLOSE (PanelFrame::onClose)
END_EVENT_TABLE()

PanelFrame::PanelFrame(const wxString& title, const wxPoint& pos, const wxSize& size)
: wxFrame((wxFrame *)NULL, -1, title, pos, size)
{
    machine_ = currentMachine();
    panelPointer = new Panel(this, size);
    
    this->SetClientSize(size);
    
#ifndef __WXMAC__
    SetIcon(wxICON(app_icon));
#endif
}

PanelFrame::~PanelFrame()
{
    delete panelPointer;
}

void PanelFrame::onClose(wxCloseEvent&event)
{
    MachineScope scope(machine_);
    p_Computer->onClose(event);
}

