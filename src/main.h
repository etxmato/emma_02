#ifndef MAIN_H
#define MAIN_H

//#ifdef  WIN32
typedef unsigned char Byte;
typedef unsigned short Word;
//#endif

#include "wx/file.h"
#include "wx/spinctrl.h"
#include "wx/choicebk.h"
#include "vector"
#include "wx/listctrl.h"
#include "wx/html/helpctrl.h"
#include "wx/html/helpwnd.h"
#include "wx/html/htmlwin.h"
#if wxCHECK_VERSION(2, 8, 0) && !wxCHECK_VERSION(2, 9, 0)
// wx 2.8 may already define wxS() (wx/wxchar.h); only fall back to _T() when it does not.
#ifndef wxS
#define wxS(x) _T(x)
#endif
// wx 2.8 wxXmlNode only has HasProp() (HasAttribute is the 2.9+ name)
#define HasAttribute HasProp
// wx 2.8 lacks the ASCII control key codes (WXK_CONTROL_*) and WXK_NONE.
// wxKeyCode is an enum, so the None value needs the cast to assign/compare.
#define WXK_NONE ((wxKeyCode)0)
#define WXK_CONTROL_A 1
#define WXK_CONTROL_B 2
#define WXK_CONTROL_C 3
#define WXK_CONTROL_D 4
#define WXK_CONTROL_E 5
#define WXK_CONTROL_F 6
#define WXK_CONTROL_G 7
#define WXK_CONTROL_J 10
#define WXK_CONTROL_K 11
#define WXK_CONTROL_L 12
#define WXK_CONTROL_N 14
#define WXK_CONTROL_O 15
#define WXK_CONTROL_P 16
#define WXK_CONTROL_Q 17
#define WXK_CONTROL_R 18
#define WXK_CONTROL_S 19
#define WXK_CONTROL_T 20
#define WXK_CONTROL_U 21
#define WXK_CONTROL_V 22
#define WXK_CONTROL_W 23
#define WXK_CONTROL_X 24
#define WXK_CONTROL_Y 25
#define WXK_CONTROL_Z 26
#endif
// Portable deferred member calls: EmmaCallAfter() queues a member call and a pending
// event runs it on the GUI thread. Thread-safe and also available on wx 2.8, which
// has no free CallAfter(&Class::method).
//
// The parameters are copied into the queued call. Do NOT stage them in shared
// members: several calls can be queued before the GUI thread runs them and every
// call must see the values it was posted with.
#include "wx/thread.h"
#include <deque>
class Machine;
class EmmaDeferredCall {
public:
    EmmaDeferredCall() : machine_(NULL) {}
    virtual ~EmmaDeferredCall() {}
    virtual void Run() = 0;
    // Machine that was current on the queueing thread; OnCall() makes it the
    // thread-local current machine while Run() executes (set in Enqueue()).
    Machine *machine_;
};
template<class C> class EmmaDeferredMember0 : public EmmaDeferredCall {
public:
    EmmaDeferredMember0(C* obj, void (C::*fn)()) : obj_(obj), fn_(fn) {}
    virtual void Run() { (obj_->*fn_)(); }
private:
    C* obj_;
    void (C::*fn_)();
};
template<class C, class A1> class EmmaDeferredMember1 : public EmmaDeferredCall {
public:
    EmmaDeferredMember1(C* obj, void (C::*fn)(A1), const A1& a1) : obj_(obj), fn_(fn), a1_(a1) {}
    virtual void Run() { (obj_->*fn_)(a1_); }
private:
    C* obj_;
    void (C::*fn_)(A1);
    A1 a1_;
};
template<class C, class A1, class A2> class EmmaDeferredMember2 : public EmmaDeferredCall {
public:
    EmmaDeferredMember2(C* obj, void (C::*fn)(A1, A2), const A1& a1, const A2& a2) : obj_(obj), fn_(fn), a1_(a1), a2_(a2) {}
    virtual void Run() { (obj_->*fn_)(a1_, a2_); }
private:
    C* obj_;
    void (C::*fn_)(A1, A2);
    A1 a1_;
    A2 a2_;
};
template<class C, class A1, class A2, class A3> class EmmaDeferredMember3 : public EmmaDeferredCall {
public:
    EmmaDeferredMember3(C* obj, void (C::*fn)(A1, A2, A3), const A1& a1, const A2& a2, const A3& a3) : obj_(obj), fn_(fn), a1_(a1), a2_(a2), a3_(a3) {}
    virtual void Run() { (obj_->*fn_)(a1_, a2_, a3_); }
private:
    C* obj_;
    void (C::*fn_)(A1, A2, A3);
    A1 a1_;
    A2 a2_;
    A3 a3_;
};
template<class C, class A1, class A2, class A3, class A4> class EmmaDeferredMember4 : public EmmaDeferredCall {
public:
    EmmaDeferredMember4(C* obj, void (C::*fn)(A1, A2, A3, A4), const A1& a1, const A2& a2, const A3& a3, const A4& a4) : obj_(obj), fn_(fn), a1_(a1), a2_(a2), a3_(a3), a4_(a4) {}
    virtual void Run() { (obj_->*fn_)(a1_, a2_, a3_, a4_); }
private:
    C* obj_;
    void (C::*fn_)(A1, A2, A3, A4);
    A1 a1_;
    A2 a2_;
    A3 a3_;
    A4 a4_;
};
template<class C, class A1, class A2, class A3, class A4, class A5> class EmmaDeferredMember5 : public EmmaDeferredCall {
public:
    EmmaDeferredMember5(C* obj, void (C::*fn)(A1, A2, A3, A4, A5), const A1& a1, const A2& a2, const A3& a3, const A4& a4, const A5& a5) : obj_(obj), fn_(fn), a1_(a1), a2_(a2), a3_(a3), a4_(a4), a5_(a5) {}
    virtual void Run() { (obj_->*fn_)(a1_, a2_, a3_, a4_, a5_); }
private:
    C* obj_;
    void (C::*fn_)(A1, A2, A3, A4, A5);
    A1 a1_;
    A2 a2_;
    A3 a3_;
    A4 a4_;
    A5 a5_;
};
class EmmaCallDispatcher : public wxEvtHandler {
public:
    EmmaCallDispatcher() : type_(wxNewEventType()) {
        Connect(wxID_ANY, wxID_ANY, type_, wxEventHandler(EmmaCallDispatcher::OnCall));
    }
    void Enqueue(EmmaDeferredCall* call);
    void OnCall(wxEvent&);
    // Discard every queued call without running it. Used by killComputer():
    // calls queued by the emulation thread before it exited must not run against
    // the deleted computer (todo 7.8). Safe to call from inside OnCall: the
    // running call has already been removed from the queue. wxCommandEvents
    // already posted for dropped calls find an empty queue and do nothing.
    void DropPending() {
        std::deque<EmmaDeferredCall*> dropped;
        {
            wxCriticalSectionLocker lock(cs_);
            dropped.swap(queue_);
        }
        for (size_t i = 0; i < dropped.size(); i++)
            delete dropped[i];
    }
    // Discard only the calls queued by one Machine (or machine_ NULL for the
    // primary), so killing a secondary does not drop the primary's pending
    // GUI work and vice versa.
    void DropPending(Machine *machine) {
        std::deque<EmmaDeferredCall*> dropped;
        {
            wxCriticalSectionLocker lock(cs_);
            for (std::deque<EmmaDeferredCall*>::iterator it = queue_.begin(); it != queue_.end(); )
            {
                if ((*it)->machine_ == machine)
                {
                    dropped.push_back(*it);
                    it = queue_.erase(it);
                }
                else
                    ++it;
            }
        }
        for (size_t i = 0; i < dropped.size(); i++)
            delete dropped[i];
    }
private:
    wxEventType type_;
    wxCriticalSection cs_;
    std::deque<EmmaDeferredCall*> queue_;
};
extern EmmaCallDispatcher* gEmmaCallDispatcher;
template<class C> void EmmaCallAfter(C* obj, void (C::*fn)()) {
    gEmmaCallDispatcher->Enqueue(new EmmaDeferredMember0<C>(obj, fn));
}
template<class C, class A1> void EmmaCallAfter(C* obj, void (C::*fn)(A1), const A1& a1) {
    gEmmaCallDispatcher->Enqueue(new EmmaDeferredMember1<C, A1>(obj, fn, a1));
}
template<class C, class A1, class A2> void EmmaCallAfter(C* obj, void (C::*fn)(A1, A2), const A1& a1, const A2& a2) {
    gEmmaCallDispatcher->Enqueue(new EmmaDeferredMember2<C, A1, A2>(obj, fn, a1, a2));
}
template<class C, class A1, class A2, class A3> void EmmaCallAfter(C* obj, void (C::*fn)(A1, A2, A3), const A1& a1, const A2& a2, const A3& a3) {
    gEmmaCallDispatcher->Enqueue(new EmmaDeferredMember3<C, A1, A2, A3>(obj, fn, a1, a2, a3));
}
template<class C, class A1, class A2, class A3, class A4> void EmmaCallAfter(C* obj, void (C::*fn)(A1, A2, A3, A4), const A1& a1, const A2& a2, const A3& a3, const A4& a4) {
    gEmmaCallDispatcher->Enqueue(new EmmaDeferredMember4<C, A1, A2, A3, A4>(obj, fn, a1, a2, a3, a4));
}
template<class C, class A1, class A2, class A3, class A4, class A5> void EmmaCallAfter(C* obj, void (C::*fn)(A1, A2, A3, A4, A5), const A1& a1, const A2& a2, const A3& a3, const A4& a4, const A5& a5) {
    gEmmaCallDispatcher->Enqueue(new EmmaDeferredMember5<C, A1, A2, A3, A4, A5>(obj, fn, a1, a2, a3, a4, a5));
}
#if wxCHECK_VERSION(2, 8, 0) && !wxCHECK_VERSION(2, 9, 0)
#define CallAfter(f) EmmaCallAfter(this, f)
#endif
#if wxCHECK_VERSION(3, 1, 0)
#include "wx/html/htmlproc.h"
#endif
#include "wx/settings.h"
#include "definition.h"

// Dark mode help page (Linux only).
//
// On Linux wxWidgets reports a dark appearance - wxSystemSettings::
// GetAppearance().IsDark() is true - but still hands out the light palette for
// wxSYS_COLOUR_WINDOW and wxSYS_COLOUR_WINDOWTEXT, because its GTK system
// colour cache is filled before 'gtk-application-prefer-dark-theme' is applied
// (gtk/settings.cpp: DoUpdateColorScheme() only invalidates gs_systemColorCache
// when the preference actually changes). The help page is therefore rendered
// light while the rest of the GUI is dark. macOS and Windows report both
// colours correctly and are deliberately left alone.
//
// wxHTML has no hook for any of the three colours involved:
//  - the page background is taken from wxHtmlWindow::GetBackgroundColour(),
//    which wxHtmlWindow::SetPage() resets to wxSYS_COLOUR_WINDOW on every
//    single page load,
//  - the text colour is hardcoded to wxSYS_COLOUR_WINDOWTEXT in
//    wxHtmlWinParser::InitParser(),
//  - the link colour comes from the wxHtmlRenderingStyle that
//    wxHtmlWindow::OnPaint() builds on the stack.
// So the window background is painted from wxEVT_ERASE_BACKGROUND - which
// OnPaint() still honours - and the two in-document colours are injected with
// a wxHtmlProcessor, the documented extension point for rewriting markup.

#if defined (__linux__) && wxCHECK_VERSION(3, 1, 0)
// The page background: guiBackGround_ (wxSYS_COLOUR_FRAMEBK) lifted towards
// white, because at full strength it reads as a black hole next to the panels.
static const double HELP_PAGE_BG_LIFT = 0.04;
// Change both here to retune the help page.
static const wxColour HELP_PAGE_TEXT_COLOUR(0xdc, 0xdc, 0xdc);
static const wxColour HELP_PAGE_LINK_COLOUR(0x7c, 0xb7, 0xff);

// Marker injected together with the colours, so a second pass over the same
// markup (wxHtmlWindow re-runs the processors on the source it has already
// processed when the fonts or the DPI change) is recognised and left alone.
// A comment is invisible to wxHTML - htmlpars.cpp: SkipCommentTag().
static const wxChar* const HELP_DARK_MARKER = wxS("<!--emma-dark-help-->");

// Injects the dark page text and link colours into the markup.
class MyDarkModeHtmlProcessor : public wxHtmlProcessor
{
public:
    wxString Process(const wxString& text) const override
    {
        if (!wxSystemSettings::GetAppearance().IsDark())
            return text;

        // Note that this cannot simply look for '<font color=': 11 of the help
        // pages colour keywords in the markup themselves.
        if (text.find(HELP_DARK_MARKER) != wxString::npos)
            return text;

        const wxString lower = text.Lower();

        const wxString::size_type bodyPos = lower.find(wxS("<body"));
        if (bodyPos == wxString::npos)
            return text;

        const wxString::size_type bodyEnd = lower.find(wxT('>'), bodyPos);
        if (bodyEnd == wxString::npos)
            return text;

        const wxString linkStyle = wxString::Format(
            wxS(" style=\"color:#%02x%02x%02x\""),
            HELP_PAGE_LINK_COLOUR.Red(), HELP_PAGE_LINK_COLOUR.Green(),
            HELP_PAGE_LINK_COLOUR.Blue());

        // Build the page in one forward pass, so the two insertions cannot
        // invalidate each other's offsets no matter where they land:
        //  - right after the BODY tag, a FONT tag that is never closed and
        //    gives every cell in the body the dark text colour. Any
        //    <FONT COLOR> in the page itself still wins, because the FONT
        //    handler nests.
        //  - inside every anchor, a style attribute. The A handler in
        //    m_links.cpp applies the fixed link colour of the rendering style
        //    first and then lets a style attribute override it, and there is
        //    no way to reach that style from outside the parser.
        wxString out;
        out.reserve(text.length() + 256);

        const wxString fontTag = wxString::Format(
            wxS("%s<font color=\"#%02x%02x%02x\">"), HELP_DARK_MARKER,
            HELP_PAGE_TEXT_COLOUR.Red(), HELP_PAGE_TEXT_COLOUR.Green(),
            HELP_PAGE_TEXT_COLOUR.Blue());

        for (wxString::size_type pos = 0, anchor = lower.find(wxS("<a "));
             pos <= text.length();
             ++pos)
        {
            if (pos == bodyEnd + 1)
                out += fontTag;  // no continue: this character must follow

            if (pos == anchor)
            {
                out += text.Mid(pos, 2); // the tag name, original case
                out += linkStyle;
                ++pos;                 // and step over the space behind it
                anchor = lower.find(wxS("<a "), pos + 1);
                continue;
            }

            if (pos < text.length())
                out += text[pos];
        }

        return out;
    }
};
#endif // __linux__

class MyHtmlHelpController : public wxHtmlHelpController
{
public:
    MyHtmlHelpController(int style=wxHF_DEFAULT_STYLE, wxWindow *parentWindow=NULL)
    : wxHtmlHelpController(style, parentWindow) {}
#if wxCHECK_VERSION(2, 9, 0)
    MyHtmlHelpController(wxWindow *parentWindow, int style=wxHF_DEFAULT_STYLE)
    : wxHtmlHelpController(parentWindow, style) {}
#endif
protected:
    virtual wxWindow* CreateHelpWindow()
    {
        wxHtmlHelpController::CreateHelpWindow();

#if wxCHECK_VERSION(2, 9, 0)
        m_helpWindow->Bind(wxEVT_HTML_LINK_CLICKED, &MyHtmlHelpController::OnHtmlLinkClicked);
#endif

#if defined (__linux__) && wxCHECK_VERSION(3, 1, 0)
        if (wxHtmlWindow* htmlWin = m_helpWindow->GetHtmlWindow())
        {
            htmlWin->Bind(wxEVT_ERASE_BACKGROUND, &MyHtmlHelpController::OnEraseBackground);
            htmlWin->AddProcessor(new MyDarkModeHtmlProcessor());
        }
#endif

        return m_helpWindow;
    }
private:
    static void OnHtmlLinkClicked(wxHtmlLinkEvent& event)
    {
        const wxString href = event.GetLinkInfo().GetHref();

        if ( href.StartsWith("http://") || href.StartsWith("https://"))
            wxLaunchDefaultBrowser(href);
        else
            event.Skip(true);
    }

#if defined (__linux__) && wxCHECK_VERSION(3, 1, 0)
    // Not skipping the event is deliberate: wxHtmlWindow::OnPaint() skips its
    // own DoEraseBackground() once the erase event has been handled, so the
    // page keeps this background instead of being wiped to the light colour.
    // The parser leaves the document background transparent, so this is what
    // shows through the whole page.
    static void OnEraseBackground(wxEraseEvent& event)
    {
        if (!wxSystemSettings::GetAppearance().IsDark())
        {
            event.Skip();
            return;
        }

        wxDC* dc = event.GetDC();
        if (dc)
        {
            const wxColour bg = wxSystemSettings::GetColour(wxSYS_COLOUR_FRAMEBK);
            dc->SetBackground(wxColour(wxColour::AlphaBlend(0xff, bg.Red(), HELP_PAGE_BG_LIFT),
                                       wxColour::AlphaBlend(0xff, bg.Green(), HELP_PAGE_BG_LIFT),
                                       wxColour::AlphaBlend(0xff, bg.Blue(), HELP_PAGE_BG_LIFT)));
            dc->Clear();
        }
    }
#endif
};

// wxNumberFormatter is 2.9+; wx 2.8 gets plain integer formatting
#if wxCHECK_VERSION(2, 9, 0)
#include "wx/numformatter.h"
#define EMMA_NUMBER_STRING(v, p) wxNumberFormatter::ToString((double)(v), (p))
#else
#define EMMA_NUMBER_STRING(v, p) wxString::Format(wxT("%.*f"), (int)(p), (double)(v))
#endif
#if wxCHECK_VERSION(2, 9, 0)
#define EMMA_UNICHAR wxUniChar
#else
#define EMMA_UNICHAR wxChar
#endif
// wx 2.8 compatibility: wxString helpers missing in 2.8 (2.8 variants follow 3.x semantics)
#if wxCHECK_VERSION(2, 9, 0)
#define EMMA_CHAR_VALUE(c) ((c).GetValue())
#define EMMA_CAPITALIZE(s) ((s).Capitalize())
#define EMMA_BEFORE_FIRST(s, ch, rest) ((s).BeforeFirst((ch), (rest)))
#define EMMA_TO_CLONG(s, p) ((s).ToCLong(p))
#define EMMA_TO_CULONG(s, p) ((s).ToCULong(p))
#else
inline wxString EmmaCapitalize28(const wxString& s)
{
    wxString result(s);
    for (size_t i = 0; i < result.Len(); i++)
        result[i] = (wxChar)((i == 0) ? wxToupper(result[i]) : wxTolower(result[i]));
    return result;
}
inline wxString EmmaBeforeFirst28(const wxString& s, wxChar ch, wxString* rest)
{
    int pos = s.Find(ch);
    if (pos == wxNOT_FOUND)
    {
        if (rest)
            *rest = wxEmptyString;
        return s;
    }
    if (rest)
        *rest = s.Mid(pos + 1);
    return s.Left(pos);
}
#define EMMA_CHAR_VALUE(c) ((unsigned char)(c))
#define EMMA_CAPITALIZE(s) EmmaCapitalize28(s)
#define EMMA_BEFORE_FIRST(s, ch, rest) EmmaBeforeFirst28((s), (ch), (rest))
#define EMMA_TO_CLONG(s, p) ((s).ToLong(p))
#define EMMA_TO_CULONG(s, p) ((s).ToULong(p))
#endif
// wx 2.8 compatibility: wxDir::Make/Remove, WXK_CONTROL_V, wxMouseEvent::GetModifiers, UInt config write
#if wxCHECK_VERSION(2, 9, 0)
#define EMMA_MKDIR(p) wxDir::Make(p)
#define EMMA_RMDIR(p) wxDir::Remove(p)
#define EMMA_KEY_CTRL_V WXK_CONTROL_V
#define EMMA_MODS_SHIFT(ev) ((ev).GetModifiers() == wxMOD_SHIFT)
#define EMMA_CONFIG_UINT(v) ((unsigned int)(v))
#else
#define EMMA_MKDIR(p) wxFileName::Mkdir(p, 0777, wxPATH_MKDIR_FULL)
#define EMMA_RMDIR(p) wxRmdir(p)
#define EMMA_KEY_CTRL_V 22
#define EMMA_MODS_SHIFT(ev) ((ev).ShiftDown() && !(ev).ControlDown() && !(ev).AltDown() && !(ev).MetaDown())
#define EMMA_CONFIG_UINT(v) ((long)(v))
#endif
// wx 2.8 compatibility: win32 attribute calls. The 2.8 line is an ANSI build
// (GetFileAttributesA takes const char*), the 2.9+ builds are Unicode (W API),
// so the wx version selects the matching string type here.
#if wxCHECK_VERSION(2, 9, 0)
#define EMMA_WCSTR(s) (s).wc_str()
#else
#define EMMA_WCSTR(s) (s).c_str()
#endif
// wx 2.8 has no wxBitmap(wxSize) constructor; the width/height form is equivalent
#if wxCHECK_VERSION(2, 9, 0)
#define EMMA_BITMAP_SIZE(sz) wxBitmap(sz)
#else
#define EMMA_BITMAP_SIZE(sz) wxBitmap((sz).x, (sz).y)
#endif
// wx 2.8 spells the pen style enums wxSOLID / wxUSER_DASH
#if wxCHECK_VERSION(2, 9, 0)
#define EMMA_PEN_SOLID wxPENSTYLE_SOLID
#define EMMA_PEN_USER_DASH wxPENSTYLE_USER_DASH
#else
#define EMMA_PEN_SOLID wxSOLID
#define EMMA_PEN_USER_DASH wxUSER_DASH
#endif
// wx 2.8 has no wxString::FromDouble / ToCDouble. FromDouble is static and
// returns a new string; ToDouble is the C-locale parse in 2.8 (ToCDouble was
// split out in 2.9 precisely to make that explicit).
#if wxCHECK_VERSION(2, 9, 0)
#define EMMA_FROM_DOUBLE(s, v, p) ((s).FromDouble((v), (p)))
#define EMMA_TO_CDOUBLE(s, p) ((s).ToCDouble(p))
#else
#define EMMA_FROM_DOUBLE(s, v, p) EMMA_NUMBER_STRING(v, p)
#define EMMA_TO_CDOUBLE(s, p) ((s).ToDouble(p))
#endif

// code defining event

#if wxCHECK_VERSION(2, 9, 0)
class guiEvent: public wxThreadEvent
#else
// wx 2.8 (w2k line) has no wxThreadEvent - wxEvent carries the same payload
// via the plain members below plus Clone() for wxPostEvent().
class guiEvent: public wxEvent
#endif
{
public:
    guiEvent( wxEventType commandType = wxEVT_NULL, int id = 0 )
#if wxCHECK_VERSION(2, 9, 0)
    : wxThreadEvent( commandType, id )
#else
    : wxEvent( id, commandType )
#endif
    {
        machine_ = NULL;
#if !wxCHECK_VERSION(2, 9, 0)
        intPayload_ = 0;
#endif
    }

    // accessors
#if !wxCHECK_VERSION(2, 9, 0)
    // wx 2.8 has no wxEventBasicPayloadMixin (wx 3.x wxThreadEvent provides these)
    int GetInt() const { return intPayload_; }
    void SetInt(int i) { intPayload_ = i; }
    wxString GetString() const { return stringPayload_; }
    void SetString(const wxString& s) { stringPayload_ = s; }
#endif
    bool GetBoolValue()            { return boolValue_;}
    bool GetBoolValue1()            { return boolValue1_;}
    double GetDoubleValue()        { return doubleValue_;}
    wxCoord GetCoord1()        { return wxCoord1_;}
    wxCoord GetCoord2()        { return wxCoord2_;}
    wxCoord GetCoord3()        { return wxCoord3_;}
    wxCoord GetCoord4()        { return wxCoord4_;}
    wxCoord GetCoord5()        { return wxCoord5_;}
    wxCoord GetCoord6()        { return wxCoord6_;}
    Word GetWordValue1()        { return wordValue1_;}
    Word GetWordValue2()        { return wordValue2_;}
    Word GetWordValue3()        { return wordValue3_;}
    Byte GetByteValue1()        { return byteValue1_;}
    Byte GetByteValue2()        { return byteValue2_;}
    wxString GetStringValue2()    { return stringValue2_;}
    wxString GetStringValue3()    { return stringValue3_;}
    wxString GetStringValue4()    { return stringValue4_;}
    wxString GetStringValue5()    { return stringValue5_;}
    wxSize GetSizeValue()    { return sizeValue_;}
    void SetBoolValue(bool boolValue)    { boolValue_ = boolValue;}
    void SetBoolValue1(bool boolValue)    { boolValue1_ = boolValue;}
    void SetDoubleValue(double doubleValue)    { doubleValue_ = doubleValue;}
    void SetCoord1(wxCoord coordValue)    { wxCoord1_ = coordValue;}
    void SetCoord2(wxCoord coordValue)    { wxCoord2_ = coordValue;}
    void SetCoord3(wxCoord coordValue)    { wxCoord3_ = coordValue;}
    void SetCoord4(wxCoord coordValue)    { wxCoord4_ = coordValue;}
    void SetCoord5(wxCoord coordValue)    { wxCoord5_ = coordValue;}
    void SetCoord6(wxCoord coordValue)    { wxCoord6_ = coordValue;}
    void SetWordValue1(Word wordValue)    { wordValue1_ = wordValue;}
    void SetWordValue2(Word wordValue)    { wordValue2_ = wordValue;}
    void SetWordValue3(Word wordValue)    { wordValue3_ = wordValue;}
    void SetByteValue1(Byte byteValue)    { byteValue1_ = byteValue;}
    void SetByteValue2(Byte byteValue)    { byteValue2_ = byteValue;}
    void SetStringValue2(wxString stringValue2)    { stringValue2_ = stringValue2;}
    void SetStringValue3(wxString stringValue3)    { stringValue3_ = stringValue3;}
    void SetStringValue4(wxString stringValue4)    { stringValue4_ = stringValue4;}
    void SetStringValue5(wxString stringValue5)    { stringValue5_ = stringValue5;}
    void SetSizeValue(wxSize sizeValue)    { sizeValue_ = sizeValue;}
    // Machine the event targets (client-size requests are per machine).
    Machine *GetMachine()    { return machine_;}
    void SetMachine(Machine *machine)    { machine_ = machine;}

    // required for sending with wxPostEvent()
    wxEvent *Clone(void) const { return new guiEvent(*this); }

private:
    bool boolValue_;
    bool boolValue1_;
    double doubleValue_;
    wxCoord wxCoord1_;
    wxCoord wxCoord2_;
    wxCoord wxCoord3_;
    wxCoord wxCoord4_;
    wxCoord wxCoord5_;
    wxCoord wxCoord6_;
    Word wordValue1_;
    Word wordValue2_;
    Word wordValue3_;
    Byte byteValue1_;
    Byte byteValue2_;
    wxString stringValue2_;
    wxString stringValue3_;
    wxString stringValue4_;
    wxString stringValue5_;
    wxSize sizeValue_;
    Machine *machine_;
#if !wxCHECK_VERSION(2, 9, 0)
    int intPayload_;
    wxString stringPayload_;
#endif
};

#if wxCHECK_VERSION(2, 9, 0)
wxDEFINE_EVENT(GUI_MSG, guiEvent);
#else
// wx 2.8: old event-type declaration (wxDEFINE_EVENT is 2.9+).
DECLARE_EVENT_TYPE(wxEVT_GUI_MSG, -1)
#define GUI_MSG wxEVT_GUI_MSG
typedef void (wxEvtHandler::*guiEventFunction)(guiEvent&);
#endif

#define guiEventHandler(func) (&func)

#if wxCHECK_VERSION(2, 9, 0)
#define EVT_GUI_MSG(id, func) \
    wx__DECLARE_EVT1(GUI_MSG, id, (&func))
#else
// wx 2.8 event table entry (matches the pre-2.9 implementation kept below).
#define EVT_GUI_MSG(id, fn) \
    DECLARE_EVENT_TABLE_ENTRY( wxEVT_GUI_MSG, id, -1, \
    (wxObjectEventFunction) (wxEventFunction) \
    wxStaticCastEvent( guiEventFunction, & fn ), (wxObject *) NULL ),
#endif

/*class guiEvent: public wxEvent
{
public:
    guiEvent( wxEventType commandType = wxEVT_NULL, int id = 0 )
    : wxEvent( commandType, id )
    {
    }

    // accessors
    int GetInt()            { return intValue_;}
    bool GetBoolValue()            { return boolValue_;}
    Word GetWordValue1()        { return wordValue1_;}
    Word GetWordValue2()        { return wordValue2_;}
    Word GetWordValue3()        { return wordValue3_;}
    Byte GetByteValue1()        { return byteValue1_;}
    Byte GetByteValue2()        { return byteValue2_;}
    wxString GetString()    { return stringValue1_;}
    wxString GetStringValue2()    { return stringValue2_;}
    void SetInt(int intValue)    { intValue_ = intValue;}
    void SetBoolValue(bool boolValue)    { boolValue_ = boolValue;}
    void SetWordValue1(Word wordValue)    { wordValue1_ = wordValue;}
    void SetWordValue2(Word wordValue)    { wordValue2_ = wordValue;}
    void SetWordValue3(Word wordValue)    { wordValue3_ = wordValue;}
    void SetByteValue1(Byte byteValue)    { byteValue1_ = byteValue;}
    void SetByteValue2(Byte byteValue)    { byteValue2_ = byteValue;}
    void SetString(wxString stringValue1)    { stringValue1_ = stringValue1;}
    void SetStringValue2(wxString stringValue2)    { stringValue2_ = stringValue2;}

    // required for sending with wxPostEvent()
    wxEvent *Clone(void) const { return new guiEvent(*this); }

private:
    int intValue_;
    bool boolValue_;
    Word wordValue1_;
    Word wordValue2_;
    Word wordValue3_;
    Byte byteValue1_;
    Byte byteValue2_;
    wxString stringValue1_;
    wxString stringValue2_;
};

DECLARE_EVENT_TYPE( wxEVT_GUI_MSG, -1 )

typedef void (wxEvtHandler::*guiEventFunction)(guiEvent&);

#define EVT_GUI_MSG(id, fn) \
    DECLARE_EVENT_TABLE_ENTRY( wxEVT_GUI_MSG, id, -1, \
    (wxObjectEventFunction) (wxEventFunction) (wxCommandEventFunction) (wxEventFunction) \
    wxStaticCastEvent( guiEventFunction, & fn ), (wxObject *) NULL ),*/

class Main;

class UpdateCheckThread : public wxThread
{
public:
    UpdateCheckThread(Main *handler)
    : wxThread(wxTHREAD_DETACHED)
    { m_pHandler = handler; }
    ~UpdateCheckThread();
protected:
    virtual ExitCode Entry();
    Main *m_pHandler;
};

#define SHOW_MESSAGE_BOX 26
#define SHOW_FILE_SELECTOR 27
#define SHOW_ADDRESS_POPUP 29
#define GET_CLIENT_SIZE 35
#define SET_CLIENT_SIZE 36

#define OS_WINDOWS_2000 0
#define OS_WINDOWS_XP 1
#define OS_WINDOWS 2
#define OS_LINUX 10
#define OS_MAC 20
#define OS_MAC_PRE_10_10 21

#define OS_MAJOR_XP_2000 5
#define OS_MAJOR_VISTA_8_1 6
#define OS_MAJOR_10 10

#define OS_MINOR_2000 0
#define OS_MINOR_XP 1
#define OS_MINOR_VISTA 0
#define OS_MINOR_7 1
#define OS_MINOR_8 2
#define OS_MINOR_8_1 3
#define OS_MINOR_10 0

#define FRED_HEX_MODE 0
#define FRED_BYTE_MODE 1
#define FRED_HEX_PULSE_MODE 2

#define MICROKEY_VIP601 0
#define MICROKEY_COMX 1

class WindowInfo
{
public:
    int mainwX, mainwY;
    int xBorder, yBorder;
    int xBorder2, yBorder2;
    int xPrint;
    int operatingSystem;
    int bitness;
    bool arm;
    bool suse;
    
    int red;
    int green;
    int blue;
    
    int ledPosComxX1;
    int ledPosComxX2;
    double ledSpacingComx;
    double ledSpacingCidelsa;
    double ledSpacingVip2;
    double ledSpacingDiag;
    int ledPosComxY;
    int ledPosDiagY;
    int ledPosVip2Y;
    int ledPosCidelsaY;

    int profilerOffset;
    int assemblerOffset;
    int windowSizeX;
    int windowSizeY;
    
    int statusBarElementMeasure[5];

    wxString statusBarLeaderComx;
    wxString statusBarLeaderCidelsa;
    wxString statusBarLeaderDiag;
    wxString statusBarLeaderVIP2;

    bool packageDeb;
    
    wxString errorMessage;
};

class Mode
{
    public:
    bool window_position_fixed;
    bool gui;
    bool verbose;
    bool portable;
    bool hide_splash_screen;
    bool full_screen;
    bool run;
    bool load;
    bool update_check;
};

class FloatEdit : public wxTextCtrl
{ 
public: 
    FloatEdit();
    FloatEdit(wxWindow *parent, wxWindowID id, const wxString& value = wxEmptyString, const wxPoint& pos = wxDefaultPosition, const wxSize& size = wxDefaultSize);
    virtual void OnChar(wxKeyEvent& event); 

private:
    wxString comma_;
    DECLARE_DYNAMIC_CLASS(FloatEdit) 
}; 

class IntEdit : public wxTextCtrl 
{ 
public: 
    IntEdit();
    virtual void OnChar(wxKeyEvent& event); 

private:
    DECLARE_DYNAMIC_CLASS(IntEdit) 
}; 

class CheckBoxListCtrl : public wxListCtrl 
{ 
public: 
    CheckBoxListCtrl();
    void onMouseRelease(wxMouseEvent& event);

private:
    DECLARE_DYNAMIC_CLASS(CheckBoxListCtrl) 
}; 

wxImageList *createDebuggerCheckBoxImageList(wxListCtrl *listCtrl, const wxString &imagesDir, int &checkedIndex, int &uncheckedIndex);

class SlotEdit : public wxTextCtrl 
{ 
public: 
    SlotEdit();
    virtual void OnChar(wxKeyEvent& event); 
    void setRange(int min, int max); 
    void changeNumber(int number);
    void saveNumber(int number);

private:
    int min_;
    int max_;
    int number_;

    DECLARE_DYNAMIC_CLASS(SlotEdit) 
}; 

class HexEdit : public wxTextCtrl 
{ 
public: 
    HexEdit();
    virtual void OnChar(wxKeyEvent& event); 
    void setStart(int min); 
    void changeNumber(int number);
    void saveNumber(int number);

private:
    int min_;
    int number_;

    DECLARE_DYNAMIC_CLASS(HexEdit) 
}; 

class HexEditX : public wxTextCtrl 
{ 
public: 
    HexEditX();
    virtual void OnChar(wxKeyEvent& event); 

private:
    DECLARE_DYNAMIC_CLASS(HexEditX) 
}; 

class MemEdit : public wxTextCtrl 
{ 
public: 
    MemEdit();
    virtual void OnChar(wxKeyEvent& event); 
    void changeNumber1X(int number);
    void changeNumber2X(int number);
    void saveNumber(int number);

private:
    int number_;

    DECLARE_DYNAMIC_CLASS(MemEdit) 
};

class ScreenInfo
{
public:
    int start;
    int number;
    wxString defaultColour[COL_MAX];
    int borderX[VIDEOXMLMAX];
    int borderY[VIDEOXMLMAX];
};

#include "machine.h"
#include "xmlemu.h"
#include "guicomx.h"
#include "debug.h"
#include "guidebugger.h"
#include "video.h"
#include "serial.h"

#define EMMA_VERSION 2.01
#define EMMA_SUB_VERSION 1

#define XML 0

#define PRINTER_BASIC 0
#define PRINTER_PARALLEL 1
#define COMXTHPRINTER 2
#define COMXFLOP 3
#define COMX80COLUMN 4
#define NETWORK 6
#define COMXRAM 7
#define COMXJOY 16
#define PRINTER_SERIAL 17
#define PRINTER_SERIAL_Q 18
#define PRINTER_CENTRONICS 19
#define COMXEPROMBOARD 0x20
#define COMXSUPERBOARD 0x21
#define COMXDIAG 0xC2
#define COMXEMPTY 255

#define PRINTER_PARITY_NONE 0
#define PRINTER_PARITY_ODD 1
#define PRINTER_PARITY_EVEN 2

#define NOPRINTER 2

#define PRINTFILE 0
#define PRINTWINDOW 1
#define PRINTPLOTTER 2

#define TIMERINTERVAL 50
#define PRINTER_PLOTTER 6000
#define PLOTTEREXTTEXT 6001
#define PLOTTEREXT 6002
#define PLOTTERROMTEXT 6003
#define PLOTTERROM 6004
#define PRINTERROWS 6005
#define PRINTERFONT 6006
#define PAL 0
#define NTSC 1
#define ST4_NTSC 0
#define ST4_PAL 1

// GUI TAB values
#define XMLTAB 0
#define DIRECTASSTAB 1
#define PROFILERTAB 2
#define MEMORYTAB 3
#define DEBUGGERTAB 4
#define MESSAGETAB 5

#define TRACETAB 0
#define CHIP8TAB 1
#define LASTDEBUGGERTAB 1

#define MAINTAB 0
#define VIDEOTAB 1
#define OTHERTAB 2

#define DISKNONE 0
#define DISKFDC 1
#define DISKIDE 2
#define DISKIDEPICO 1

#define MICROBOARD_CDP18S600 0
#define MICROBOARD_CDP18S601 1
#define MICROBOARD_CDP18S602 2
#define MICROBOARD_CDP18S603 3
#define MICROBOARD_CDP18S603A 4
#define MICROBOARD_CDP18S604B 5
#define MICROBOARD_CDP18S605 6
#define MICROBOARD_CDP18S606 7
#define MICROBOARD_CDP18S607 8
#define MICROBOARD_CDP18S608 9
#define MICROBOARD_CDP18S609 10
#define MICROBOARD_CDP18S610 11
#define RCASBC 12
#define MICROBOARD_LAST 12

#define VIDEONONE 0
#define VIDEO1870 0
#define VIDEO80COL 2

//#define VIDEO1870 0
#define VIDEOMICROVT 1

#define VIDEOMAIN 0
//#define VIDEOVT 0
#define VIDEOXML1870 1
#define VIDEOXMLPIXIE 2
#define VIDEOXML6845 3
#define VIDEOXML6847 4
#define VIDEOXMLTMS 5
#define VIDEOXMLI8275 6
#define VIDEOCOIN 7
#define VIDEOXML1864 8
#define VIDEOXMLSN76430N 9
#define VIDEOVIP2K 10
#define VIDEOFRED 11
#define VIDEOSTUDIOIV 12
#define VIDEOSCN2672 13
#define VIDEOXMLHD44780 14
//#define VIDEOXMLMAX 15

#define VIDEOVT 0
#define VIDEOPIXIE 1
#define VIDEO2KI8275 2

//#define VIDEOVT 0
//#define VIDEOPIXIE 1
#define VIDEO6845 2
#define VIDEO6847 3
#define VIDEOTMS 4
#define VIDEOI8275 5
#define VIDEOS100 6

//#define VIDEOVT 0
//#define VIDEOPIXIE 1
#define VIDEOTMSPICO 2

#define KEYBOARDNONE 0
#define KEYBOARD_PS2 1
#define KEYBOARD_PS2_INT 2
#define KEYBOARD_ASCII 3
#define KEYBOARD_ASCII_HEX_EF 4
#define KEYBOARD_HEX 5

#define KEYBOARD2KPS2GPIOJP4 2
#define KEYBOARDELF2KHEX 3

#define KEYBOARD_HEXCOSMICOS 1

#define MEM_64K 0
#define MEM_EMS 1
#define MEM_MAP 2
#define MEM_ROM_MAP 3

#define COMXPARALLEL 0
#define COMXSERIAL 1
#define COMXTHERMAL 2

#define MICRO_ROM 0
#define MICRO_RAM 1
#define MICRO_CPURAM 2

#define SHOWNAME true
#define NONAME false
#define SET_SPIN true
#define DO_NOT_SET_SPIN false

#define HEX_UP 0
#define HEX_LEFT 1
#define HEX_RIGHT 2
#define HEX_DOWN 3
#define HEX_FIRE 4
#define HEX_UP_LEFT 5
#define HEX_UP_RIGHT 6
#define HEX_DOWN_LEFT 7
#define HEX_DOWN_RIGHT 8

#define NOPROGRAM 0
#define SUPERBASICV1 1 // bit 0=1: .super/.rca load
#define SUPERBASICV3 3 
#define SUPERBASICV5 5 
#define SUPERBASICV6 7 
#define RCABASIC3 9
#define RCABASIC4 11
#define FPBBASIC 13
#define FPBBOOT 14
#define FPBBASIC_AT_8000 15
#define VIPTINY 17
#define COMXBASIC 19

#define TINYBASIC 2
#define MINIMON 4
#define GOLDMON 6
#define MONITOR_CHUCK_LOW 8
#define MONITOR_CHUCK_HIGH 10
#define UT4 12
#define UT62 14
#define UT63 16
#define UT71 18

#define BASICADDR_KEY 0
#define BASICADDR_READY 1
#define BASICADDR_KEY_VT_RESTART 2
#define BASICADDR_KEY_VT_INPUT 3

#define BASICADDR_KEY_SB1 0x2625
#define BASICADDR_READY_SB1 0x3f
#define BASICADDR_RUN_SB1 0x16a3
#define BASICADDR_CALL_SB1 0x1082
#define BASICADDR_PSAVE_SB1 0x0107
#define BASICADDR_PLOAD_SB1 0x0101
#define BASICADDR_DSAVE_SB1 0x010a
#define BASICADDR_DLOAD_SB1 0x0104
#define BASICADDR_ROUTINE1_SB1 0x2a9f
#define BASICADDR_ROUTINE2_SB1 0x35a3
#define BASICADDR_VT_RESTART_SB1 0x2880
#define BASICADDR_VT_INPUT_SB1 0x71

#define BASICADDR_KEY_SB3 0x2e09
#define BASICADDR_READY_SB3 0x37
#define BASICADDR_RUN_SB3 0x0cdc
#define BASICADDR_CALL_SB3 0x03d8
#define BASICADDR_PSAVE_SB3 0x2b06
#define BASICADDR_PLOAD_SB3 0x2b00
#define BASICADDR_DSAVE_SB3 0x2b09
#define BASICADDR_DLOAD_SB3 0x2b03
#define BASICADDR_ROUTINE1_SB3 0x2f9f
#define BASICADDR_ROUTINE2_SB3 0x2fa3
#define BASICADDR_VT_RESTART_SB3 -1
#define BASICADDR_VT_INPUT_SB3 -1

#define BASICADDR_KEY_SB5 0x3309
#define BASICADDR_READY_SB5 0x143
#define BASICADDR_RUN_SB5 0x1691
#define BASICADDR_CALL_SB5 0x0900
#define BASICADDR_PSAVE_SB5 0x0E06
#define BASICADDR_PLOAD_SB5 0x0E00
#define BASICADDR_DSAVE_SB5 0x0E09
#define BASICADDR_DLOAD_SB5 0x0E03
#define BASICADDR_ROUTINE1_SB5 0x359f
#define BASICADDR_ROUTINE2_SB5 0x35a3
#define BASICADDR_VT_RESTART_SB5 0x34a3
#define BASICADDR_VT_INPUT_SB5 0x3428

#define BASICADDR_KEY_SB6 0x3109
#define BASICADDR_READY_SB6 0x143
#define BASICADDR_RUN_SB6 0x1d00
#define BASICADDR_CALL_SB6 0x1b00
#define BASICADDR_PSAVE_SB6 0x03f1
#define BASICADDR_PLOAD_SB6 0x03eb
#define BASICADDR_DSAVE_SB6 0x03f4
#define BASICADDR_DLOAD_SB6 0x03ee
#define BASICADDR_ROUTINE1_SB6 0x359f
#define BASICADDR_ROUTINE2_SB6 0x35a3
#define BASICADDR_VT_RESTART_SB6 -1
#define BASICADDR_VT_INPUT_SB6 -1

#define BASICADDR_READY_RCA3 0x2257
#define BASICADDR_RUN_RCA3 0x3276
#define BASICADDR_CALL_RCA3 -1
#define BASICADDR_ROUTINE1_RCA3 0x529f
#define BASICADDR_ROUTINE2_RCA3 0x52a3

#define BASICADDR_READY_RCA4 0x2257
#define BASICADDR_RUN_RCA4 0x3276
#define BASICADDR_CALL_RCA4 -1
#define BASICADDR_ROUTINE1_RCA4 0x529f
#define BASICADDR_ROUTINE2_RCA4 0x52a3

#define BASICADDR_READY_MCDS 0xb053
#define BASICADDR_RUN_MCDS 0xc076
#define BASICADDR_CALL_MCDS 0xc79f
#define BASICADDR_ROUTINE1_MCDS 0x9f
#define BASICADDR_ROUTINE2_MCDS 0xa3

#define BASICADDR_VT_RESTART_RCA 0xfc19
#define BASICADDR_VT_INPUT_RCA 0xfc98

#define HEXMON 2
#define ASCIIMON 4

#define QSOUNDOFF 0
#define QSOUNDSW 1
#define QSOUNDEXT 2
#define QSOUND1864 4

#define VIP_BEEP 0
#define VIP_1864 1
#define VIP_SUPER2 2
#define VIP_SUPER4 3

#define SOUND_EXT_BEEPER 0
#define SOUND_1863_1864 1
#define SOUND_SUPER_VP550 2
#define SOUND_SUPER_VP551 3
#define SOUND_Q_SW 4
#define SOUND_OFF 5
#define SOUND_1863_NOQ 6
#define SOUND_STUDIO 7
#define SOUND_AY_3_8912 8

#define VTNONE 0
#define VT52 1
#define VT100 2
#define EXTERNAL_TERMINAL 3
#define LOOP_BACK 4
#define LINK_TERMINAL 5

#define UART1 0
#define UART2 1

    // 1 Scroll - repeat - screen reverse - cursor block line
    // 2 bell - keyklick - ansi/vt52 - xon/xoff
    // 3 US - wrap - newline - interlace
    // 4 parity sense - parity - bits per char - 60/50Hz

#define VTLOCALECHO 16
#define VTSMOOTHSCROLL 15
#define VTREPEAT 14
#define VTREVERSESCREEN 13
#define VTCURSORBLOCK 12
#define VTBELL 11
#define VTKEYCLICK 10
#define VTANSI 9
#define VTAUTOXON 8
#define VTUSASCII 7
#define VTWRAPAROUND 6
#define VTNEWLINE 5
#define VTINTERLACE 4
#define VTPARITYSENSE 3
#define VTPARITY 2
#define VTBITS 1
#define VTPOWER 0

#define GUISAVEONEXIT "MI_SaveOnExit"
#define GUIDEFAULTWINDOWPOS "MI_DefaultWindowPosition"
#define GUIDEFAULTGUISIZE "MI_DefaultGuiSize"
#define GUIDEFAULT "MI_DefaultSettings"
#define GUIPROTECTEDMODE "ProtectedMode"

#define GUICOMPUTERNOTEBOOK "Panels"

#define LEFTCHANNEL false
#define RIGHTCHANNEL true

#define GUI_CLOCK_TEXTCTRL 30020
#define GUI_START_BUTTON 30060
#define GUI_STOP_BUTTON 30100

#define TAPE_STOP 0
#define TAPE_PLAY 1
#define TAPE_RECORD 2
#define TAPE_PAUSE 3
#define TAPE_PLAY1 4
#define TAPE_RECORD1 5
#define TAPE_FF 6
#define TAPE_RW 7

#define PRINT_BUFFER_SIZE 1000

#define CHIP_NONE 0
#define CHIP8 1
#define CHIP8X 2
#define CHIPETI 3
#define CHIPST2 4
#define CHIPFEL1 5
#define CHIPGPL1 6
#define CHIPGPL2 7
#define CHIPFEL3 8
#define CHIPFEL4 9
#define CHIPFEL5 10
#define CHIPFPL 11
#define CHIPSTIV 12
#define CARDTRAN 13

#define SYSTEM00 1
#define CPU1801 2
#define CPU1802 3
#define CPU1804 4
#define CPU1805 5
#define PROFILERTYPELIN 0
#define PROFILERTYPELOG 1
#define PROFILER_OFF 0
#define PROFILER_ON 1

#define MEM_TYPE_DATA 0
#define MEM_TYPE_JUMP 1
#define MEM_TYPE_OPCODE 2
#define MEM_TYPE_OPERAND 3
#define MEM_TYPE_PSEUDO_1 6
#define MEM_TYPE_PSEUDO_2 7
#define MEM_TYPE_PSEUDO_3 8
#define MEM_TYPE_UNDEFINED 9
#define MEM_TYPE_JUMP_REV 10
#define MEM_TYPE_TEXT 11
#define MEM_TYPE_OPCODE_RSHR 170
#define MEM_TYPE_OPCODE_RSHL 171
#define MEM_TYPE_OPCODE_BPZ 172
#define MEM_TYPE_OPCODE_BGE 173
#define MEM_TYPE_OPCODE_BM 174
#define MEM_TYPE_OPCODE_BL 175
#define MEM_TYPE_OPCODE_LSKP 176
#define MEM_TYPE_OPCODE_RLDL 177
#define MEM_TYPE_OPCODE_SKP 178
#define MEM_TYPE_OPCODE_LBR_SLOT 179
#define MEM_TYPE_OPCODE_JUMP_SLOT 180
#define MEM_TYPE_OPCODE_LDV 181
#define MEM_TYPE_OPCODE_LDL 182
#define MEM_TYPE_OPERAND_LD_2 183
#define MEM_TYPE_OPERAND_LD_3 184
#define MEM_TYPE_OPERAND_LD_5 185
#define MEM_TYPE_OPCODE_LDL_SLOT 186
#define MEM_TYPE_OPCODE_LDRL 187
#define MEM_TYPE_OPERAND_LDR_2 188
#define MEM_TYPE_OPERAND_LDR_3 189
#define MEM_TYPE_OPERAND_LDR_5 190
#define MEM_TYPE_OPCODE_LDRL_SLOT 191
#define MEM_TYPE_OPCODE_SEP_X 192
#define MEM_TYPE_OPERAND_SEP_X_1 193
#define MEM_TYPE_OPERAND_SEP_X_2 194
#define MEM_TYPE_OPERAND_SEP_X_3 195
#define MEM_TYPE_OPERAND_SEP_X_4 196
#define MEM_TYPE_OPCODE_SEP_CALL 197
#define MEM_TYPE_OPCODE_SEP_RETURN 198

#define LABEL_TYPE_NONE 0
#define LABEL_TYPE_BRANCH 1
#define LABEL_TYPE_JUMP 2
#define LABEL_TYPE_SUB 3

#define IO_TYPE_N0 0
#define IO_TYPE_N1 1
#define IO_TYPE_N2 2

#define VIDEO 0
#define PIXIE 1

#define TIL311 0
#define TIL313 1
#define TIL313ITALIC 2
#define TIL313FULL 3

#define LAPTIME_OFF 0
#define LAPTIME_Q 1
#define LAPTIME_OUT 2

#define CALL_CHANGE_SCREEN_SIZE true
#define DON_T_CALL_CHANGE_SCREEN_SIZE false

#if defined(__WXMAC__)
#define IMAGES_FOLDER "images_osx"
#define CTRL_V wxMOD_CMD
#else
#define IMAGES_FOLDER "images"
#define CTRL_V wxMOD_CONTROL
#endif

#define TERM_HEX 1
#define TERM_BIN 2
#define TERM_XMODEM_LOAD 3
#define TERM_XMODEM_SAVE 5
#define TERM_YMODEM_SAVE 6

#define CR_NONE 0
#define CR_CIDELSA 1
#define CR_TMC600 2
#define CR_VP3301 3

class Emu1802: public wxApp
{
    virtual bool OnInit();
    virtual int OnExit();
    virtual int OnRun();
    virtual void OnInitCmdLine(wxCmdLineParser& parser);
    virtual bool OnCmdLineParsed(wxCmdLineParser& parser);
    void getSoftware(wxString computer, wxString type, wxString software);
    void checkXrc(wxString xrcFile);
    void createXml();
    void createXmlFile(wxString xrcDir, wxString xrcFile);
    void createFile(wxTextFile* filename, wxString name);
    int getObjectClass(wxString line);
    int getMarkup(wxString line);

private:
    wxConfigBase *configPointer;

    Mode mode_;
    int startComputer_;
    bool dataDirRelative_;
    
    wxString dataDir_;
    wxString workingDir_;
    wxString iniDirectory_;
    wxString pathSeparator_;
    wxString applicationDirectory_;
};

class Main: public DebugWindow
{
public:

    Main(const wxString& title, const wxPoint& pos, const wxSize& size, Mode mode, wxString dataDir, wxString iniDir);
    ~Main();
    
    wxSize getPosition(wxString control, wxSize size);
    wxSize getDefaultGuiSize();
    void windowSizeChanged(wxSizeEvent& event);
    void adjustGuiSize();
#if defined(__linux__)
    void checkLinuxDebuggerWidth();
#endif
    void pageSetup();
    void onClose(wxCloseEvent&event );

    bool checkUpdateEmma();
    // Network only: no GUI, no modal dialog, no member writes. Safe to call
    // from the update check thread (todo 7.9).
    bool checkUpdateEmmaRemote(wxString& latestVersion);
    // Hands the update check result to the GUI thread. Called from the
    // update check thread.
    void postUpdateCheckResult(bool hasUpdate, const wxString& latestVersion);
    // Runs on the GUI thread via EmmaCallAfter; shows the dialog and closes
    // the application when the user accepts the download (todo 7.9).
    void updateCheckResultHelper();
    bool updateEmma();
    wxString downloadString(wxString url);

    void onQuit(wxCommandEvent& event);
    void onAbout(wxCommandEvent& event);
    void onDataDir(wxCommandEvent& event);
    void onReInstallXml(wxCommandEvent& event);
    void onReInstallData(wxCommandEvent& event);
    void removeRedundantFiles();
    void deleteDir(wxString directory);
    bool reInstall(wxString source, wxString destination, wxString pathSep, wxString doNotCopy="");
    void checkInstallDefaultData();
    void removeMacMetadata(wxString dirName, bool wholeTree);
    void reportReInstallFailure();
    wxString reInstallFailedPath_;
    void removeOldXml(wxString dir, wxString pathSep);
    void reInstallOnNotFound(wxString fileTypeString);
    void checkAndReInstallFile(wxString fileAndPath, wxString fileTypeString);
    bool copyTree( wxFileName* source, wxFileName* destination, wxString pathSep);
    void onHome(wxCommandEvent& event);
    void onHomeSb(wxCommandEvent& event);
    void onHomeSbHs(wxCommandEvent& event);
    void onUpdateCheck(wxCommandEvent& event);
    void onUpdateEmma(wxCommandEvent& event);
    void onHelp(wxCommandEvent& event);
    void onSaveOnExit(wxCommandEvent& event);
    void onDefaultWindowPosition(wxCommandEvent& event);
    void onDefaultGuiSize(wxCommandEvent& event);
    void onFixedWindowPosition(wxCommandEvent& event);
    void nonFixedWindowPosition();
    void fixedWindowPosition();
    void onFunctionKeys(wxCommandEvent& event);
    void onDefaultSettings(wxCommandEvent& event);
    void setDefaultSettings();
    void onSystem00(wxCommandEvent& event);
    void on1801(wxCommandEvent& event);
    void on1802(wxCommandEvent& event);
    void on1804(wxCommandEvent& event);
    void on1805(wxCommandEvent& event);
    void onCpuStartupRegistersZeroed(wxCommandEvent& event);
    void onCpuStartupRegistersRandom(wxCommandEvent& event);
    void onCpuStartupRamZeroed(wxCommandEvent& event);
    void onCpuStartupRamRandom(wxCommandEvent& event);
    void onCpuStartupRamDynamic(wxCommandEvent& event);
    void onCpuStartupVideoRamZeroed(wxCommandEvent& event);
    void onCpuStartupVideoRamRandom(wxCommandEvent& event);
    void onCpuStartupVideoRamDynamic(wxCommandEvent& event);
    void onKeyboardDutch(wxCommandEvent& event);
    void onKeyboardGerman(wxCommandEvent& event);
    void onKeyboardFrench(wxCommandEvent& event);
    void onKeyboardSwedish(wxCommandEvent& event);
    void onKeyboardUs(wxCommandEvent& event);
    void onKeyboardUserDefined(wxCommandEvent& event);
    void onFontSize11(wxCommandEvent& event);
    void onFontSize14(wxCommandEvent& event);
    void onFlat(wxCommandEvent& event);
    void onCrisp(wxCommandEvent& event);
    void onDefault(wxCommandEvent& event);
    void onTvSpeaker(wxCommandEvent& event);
    void onHandheld(wxCommandEvent& event);
    void onXmlRomRamOptionGui(wxCommandEvent& event);
    void onXmlRomRamOptionXml(wxCommandEvent& event);
    void onChar(wxKeyEvent&event);
    void onKeyDown(wxKeyEvent&event);
    void onWheel(wxMouseEvent&event);
    bool checkFunctionKey(wxKeyEvent& event);
    void onActivateMainWindow(wxCommandEvent& event);
    void activateMainWindow();
    void onFullScreenMenu(wxCommandEvent& event);
    void onUseNumPad(wxCommandEvent& event);
    void fullScreenMenu();
    void popUp();
    void onKeyUp(wxKeyEvent&event);
    void connectKeyEvent(wxWindow* pclComponent);
    bool runPressed();

    void onComputer(wxNotebookEvent& event);
    void onDebuggerChoiceBook(wxNotebookEvent& event);
    void onMessageChoiceBook(wxNotebookEvent& event);
    void onStart(wxCommandEvent& event);
    void onStart();
    void onStop(wxCommandEvent& event);

    void stopComputer();
    void killComputer();
    void killMachine(Machine *machine);
    void enableGui(bool status);
    void configureMessage(int ioGroup, wxString text);
    wxString getGroupMessage(int ioGroup);
    void configureMessage(vector<int>* ioGroup, wxString text);
    wxString getGroupMessage(vector<int>* ioGroup);
    wxString getGroupMessageXml(vector<int>* ioGroup);
    void message(wxString buffer);
    void flushSuiteMessages();
    void messageNoReturn(wxString buffer);
    void messageInt(int value);
    void messageHex(int value);
    void eventMessageHex(int value);
    void initConfig();
    void readConfig();
    void writeConfig();

    wxString getFontSize() {return fontSizeString_;};
    wxString getPathSep();
    int setFdcStepRate(int rate);
    int getUpdFdcCpms();
    int getPsaveData(int item);
    void setPsaveData(int item, int data);
    int getFunctionKey(int item);
    void setFunctionKey(int item, int value);
    bool getUseExitKey() {return useExitKey_;};
    bool getUseCtrlvKey() {return useCtrlvKey_;};
    int getCtrlvKey() {return functionKey_[13];};
    void setUseExitKey(bool status) {useExitKey_ = status;};
    void setUseCtrlvKey(bool status) {useCtrlvKey_ = status;};
    void traceTimeout(wxTimerEvent& event);
    void directAssTimeout(wxTimerEvent& event);
    void vuTimeout(wxTimerEvent& event);
    void ct2425AutoRun();
    void ct2425AutoRunHelper();
    void ct2425AutoRunTimeout(wxTimerEvent& event);
    void updateMemoryTab();
    void updateAssTab();
    void updateSlotInfo();
    void ledTimeout(wxTimerEvent& event);
    void updateCheckTimeout(wxTimerEvent& event);
    void startTime();
    void showTime();
    void lapTime();
    wxLongLong traceTime(bool reset);
    bool splashHidden() {return mode_.hide_splash_screen;};
    
    void sysColourChangeEvent(wxSysColourChangedEvent& event);
    void setSysColours();
    void setMemDumpColours();
    void setDebugListColours();
    void refreshSysColourDependents();
    void refreshComboColours();

    void zoomEvent(double zoom, int videoNumber);
    void zoomEventVt(double zoom);
    void vuSet(wxString Item, int value);

    void zoomEventFinished();
    bool isZoomEventOngoing();
    bool isZoomEventOngoingButNotFullScreen();

    void zoomVtEventFinished();

    void ShowMessageBoxEvent(guiEvent& event);
    int eventShowMessageBox(wxString message, wxString caption, int style);
    void setMessageBoxAnswer(int answer);

    void GetClientSizeEvent(guiEvent& event);
    wxSize eventGetClientSize(bool isVt, int uart_video_Number);

    void SetClientSizeEvent(guiEvent& event);
    void setClientSizeEvent(wxSize size, bool changeScreenSize, bool isVt, int uartNumber);
    void eventSetClientSize(wxSize size, bool changeScreenSize, bool isVt, int uartNumber);
    void eventSetClientSize(int sizex, int sizey, bool changeScreenSize, bool isVt, int uartNumber);

    void ShowAddressPopupEvent(guiEvent& event);
    int eventShowAddressPopup(Word specifiedStartAddress);
    void setAddressPopupAnswer(int answer);
    int getAddressPopupAnswer();

    void showFileSelectorEvent(guiEvent& event);
    wxString eventShowFileSelector(wxString message, wxString default_path, wxString default_filename, wxString default_extension, wxString wildcard, int flags);
    void setFileSelectorAnswer(wxString answer);
    
    void updateDebugMemory(Word address);

    void showChip8Register(int variable, int value, bool chip8register12bit);

    void debounceTimeout(wxTimerEvent& event);

    void beepTimeout(wxTimerEvent& event);

    void guiSizeTimeout(wxTimerEvent& event);
    void guiSizeReapplyTimeout(wxTimerEvent& event);
 
    void guiRedrawBarTimeOut(wxTimerEvent& event);

    wxString getMultiCartGame(Byte msb, Byte lsb);
    bool loadKeyDefinition(wxString gameName1, wxString gameName2, int *, int *, int *, bool *, int *, bool *, int *, int *, int*, int*);
    int getDefaultInKey1(wxString computerStr);
    int getDefaultInKey2(wxString computerStr);
    int getDefaultInKey2(wxString computerStr, int defaultKey);
    void getDefaultHexKeys(wxString computerStr, wxString player, int *, int *, int*);
    void getTmc600Keys(int *, int *);
    void getDefaultTmc600Keys(int *, int *);
    void storeDefaultTmc600Keys(int *, int *);
    int getDefaultCoinArcadeKeys(int *, int *);
    void storeDefaultCoinArcadeKeys(int *, int *, int coin);
    
    bool emuClosing() { return emuClosing_; };

    // True only while the emulation objects exist. Deferred calls and one-shot
    // timers can still be delivered after killComputer() deleted p_Computer,
    // so every late handler tests this instead of p_Computer directly
    // (todo 7.8).
    bool computerAlive();

    UpdateCheckThread *m_pUpdateCheckThread;
    wxCriticalSection m_pUpdateCheckThreadCS;    // protects the m_pUpdateCheckThread pointer

private:
    // Waits for the update check thread and drops a result that has not been
    // delivered yet. Called first in ~Main(), before any teardown (todo 7.9).
    void stopUpdateCheckThread();

    MyHtmlHelpController *help_;
    wxHtmlTagsModule *codeTagModule_;
    wxString latestVersion_;

    bool saveOnExit_;
    bool checkForUpdate_;
    bool runPressed_;

    bool emuClosing_;
    bool emmaClosing_;
    bool debuggerWidthChecked_;
    int bass_;
    int treble_;

    wxTimer *updateCheckPointer;
    wxTimer *ct2425AutoRunPointer;
    bool updateCheckStarted_;
    bool updateCheckHasUpdate_;      // result of the update check thread (todo 7.9)
    wxString updateCheckVersion_;
    wxCriticalSection updateCheckResultCS_;   // protects the two above
    int oldGauge_;

    wxString message_;
    time_t startTime_;
    wxLongLong lapTime_;
    wxLongLong lapTimeStart_;
    wxLongLong traceTimeStart_;
    uint64_t lastNumberOfCpuCycles_;
    uint64_t lastInstructionCounter_;
    bool cpuCyclesOverflow_;
    bool instructionCounterOverflow_;

    int eventNumber_;

    bool updateMemory_;
    bool updateMemoryPage_;
    bool updateAssPage_;
    bool updateSlotinfo_;
    bool rowChanged_[16];
    bool memoryChanged_[16][16];

    int functionKey_[14];
    CompletedSplashScreen *completedSplashScreen_;
    
    DECLARE_EVENT_TABLE()
};

#endif // MAIN_H

#undef EXT
#define EXT extern

#ifdef MAIN
#undef EXT
#define EXT
#endif

EXT Main *p_Main;
EXT wxPrintData *PrintDataPointer;
EXT wxPageSetupDialogData *p_PageSetupData;

// Per-machine state lives in Machine (machine.h). Phase 0 has a single
// instance; the old global names below are compatibility macros so the
// existing device code keeps working unchanged. New code should use
// currentMachine()-><member> directly.

#define p_Computer            (currentMachine()->computer)
#define p_Video               (currentMachine()->video)
#define p_Vt100               (currentMachine()->vt100)
#define p_Serial              (currentMachine()->serial)
#define vis1870Pointer        (currentMachine()->vis1870)
#define tmsPointer            (currentMachine()->tms9918)
#define i8275Pointer          (currentMachine()->i8275)
#define mc6845Pointer         (currentMachine()->mc6845)
#define hd44780Pointer        (currentMachine()->hd44780)
#define scn2672Pointer        (currentMachine()->scn2672)
#define mc6847Pointer         (currentMachine()->mc6847)
#define pixiePointer          (currentMachine()->pixie)
#define coinPointer           (currentMachine()->coin)
#define cdp1864Pointer        (currentMachine()->cdp1864)
#define fredVideoPointer      (currentMachine()->fredVideo)
#define vip2KVideoPointer     (currentMachine()->vip2KVideo)
#define st4VideoPointer       (currentMachine()->st4Video)
#define ct2425Pointer         (currentMachine()->ct2425)
#define numberOfCt2425_       (currentMachine()->numberOfCt2425)
#define p_PrinterParallel     (currentMachine()->printerParallel)
#define p_PrinterSerial       (currentMachine()->printerSerial)
#define p_PrinterThermal      (currentMachine()->printerThermal)
#define p_Printer             (currentMachine()->printer)
#define p_PecomNet            (currentMachine()->pecomNet)
#define computerConfiguration (currentMachine()->configuration)
#define computerRunning_      (currentMachine()->running)
#define computerInfo          (currentMachine()->computerInfo)
#define screenInfo            (currentMachine()->screenInfo)
#define floppyDirSwitched_    (currentMachine()->floppyDirSwitched)
#define floppyDir_            (currentMachine()->floppyDir)
#define floppy_               (currentMachine()->floppy)
#define directoryMode_        (currentMachine()->directoryMode)
#define cpuTypeXml_           (currentMachine()->cpuTypeXml)
#define cpuStartupRegisters_  (currentMachine()->cpuStartupRegisters)
#define cpuStartupRam_        (currentMachine()->cpuStartupRam)
#define cpuStartupVideoRam_   (currentMachine()->cpuStartupVideoRam)
#define keyboardType_         (currentMachine()->keyboardType)
