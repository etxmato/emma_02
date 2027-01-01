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

#if !wxUSE_COMBOCTRL
    #error "Please set wxUSE_COMBOCTRL to 1 and rebuild the library."
#endif

#include "wx/xrc/xmlres.h"
#include "xrc_compat.h"
#include "wx/spinctrl.h"
#include "wx/statbox.h"
#include "wx/filefn.h"

#include "main.h"
#include "xmlparser.h"
#include "ami_int_controller.h"

// Front-panel <label> and <label2> sizes from the XML are increased by this
// amount on macOS only. macOS fonts render at a different size than on
// Windows/Linux for the same point size, so the XML value is adjusted there.
// Zero elsewhere, so Windows and Linux are unchanged.
#if defined(__WXMAC__)
#define EMMA_LABEL_SIZE_ADJUST 4
#else
#define EMMA_LABEL_SIZE_ADJUST 0
#endif

// OS suffix for platform-specific front-panel attributes: e.g. iconsize_linux="10"
// overrides iconsize="12" on Linux (iconsize_mac on macOS, iconsize_win on Windows).
#if defined(__WXMAC__)
#define EMMA_OS_ATTR_SUFFIX "_mac"
#elif defined(__WXMSW__)
#define EMMA_OS_ATTR_SUFFIX "_win"
#else
#define EMMA_OS_ATTR_SUFFIX "_linux"
#endif

// Reads an optional integer attribute; the platform-specific variant takes precedence.
// Sets platformSpecific when the platform variant was the one found.
static bool parseXml_PlatformNumber(wxXmlNode& node, const wxString& name, int &value, bool *platformSpecific = NULL)
{
    wxString attrName = name + EMMA_OS_ATTR_SUFFIX;
    bool specific = node.HasAttribute(attrName);
    if (!specific)
        attrName = name;
    if (platformSpecific)
        *platformSpecific = specific;
    if (!node.HasAttribute(attrName))
        return false;
    wxString text = node.GetAttribute(attrName, wxEmptyString);
    text.Trim(true).Trim(false);
    long number = 0;
    if (!text.ToLong(&number))
        return false;
    value = (int)number;
    return true;
}

// Reads an optional "x,y" point attribute; the platform-specific variant takes precedence.
static bool parseXml_PlatformPoint(wxXmlNode& node, const wxString& name, wxPoint &point)
{
    wxString attrName = name + EMMA_OS_ATTR_SUFFIX;
    if (!node.HasAttribute(attrName))
        attrName = name;
    if (!node.HasAttribute(attrName))
        return false;
    wxString text = node.GetAttribute(attrName, wxEmptyString);
    int comma = text.Find(',');
    if (comma == wxNOT_FOUND)
        return false;
    wxString first = text.Left(comma);
    wxString second = text.Mid(comma + 1);
    first.Trim(true).Trim(false);
    second.Trim(true).Trim(false);
    long x = 0, y = 0;
    if (!first.ToLong(&x) || !second.ToLong(&y))
        return false;
    point = wxPoint((int)x, (int)y);
    return true;
}

// wxXmlDocument keeps parsed text in the input encoding in an ANSI wxWidgets
// build (UTF-8 by default). wxMSW ANSI text drawing expects the current Windows
// code page, so convert panel labels before they reach wxDC::DrawText. Unicode
// builds already have the correct code points and must not be converted again.
static wxString xmlTextToNative(const wxString& text)
{
#if defined(__WXMSW__) && !wxUSE_UNICODE
    return wxString::FromUTF8(text.c_str());
#else
    return text;
#endif
}

BEGIN_EVENT_TABLE(XmlParser, Vis1870Config)

END_EVENT_TABLE()

wxString textKeyList[]=
{
    "return",
    "end",
    "home",
    "down",
    "left",
    "right",
    "up",
    "esc",
    "back",
    "pause",
    "menu",
    "tab",
    "numpad_enter",
    "F1",
    "F2",
    "F3",
    "F4",
    "F5",
    "F6",
    "F7",
    "F8",
    "F9",
    "F10",
    "F11",
    "F12",
    "CTRL_F1",
    "CTRL_F2",
    "del",
    "undefined"
};

int parserBaudRateValue_[] =
{
    38400, 19200, 9600, 4800, 3600, 2400, 2000, 1800, 1200, 600, 300, 200, 150, 134, 110, 75, 50
};

XmlParser::XmlParser(const wxString& title, const wxPoint& pos, const wxSize& size, Mode mode, wxString dataDir, wxString iniDir)
: Vis1870Config(title, pos, size, mode, dataDir, iniDir)
{
}

// Suite XML (<suite>): one primary machine, optional secondary machines and
// links between their connections (format documented in machine.h).
bool isSuiteXmlFile(const wxString &fullPath)
{
    wxXmlDocument doc;
    if (!doc.Load(fullPath))
        return false;
    wxXmlNode *root = doc.GetRoot();
    return root != NULL && root->GetName() == "suite";
}

static bool suiteAttrOn(const wxString &value)
{
    wxString text = value;
    text.LowerCase();
    return text == "on" || text == "yes" || text == "true" || text == "1";
}

static int suiteParseNumber(const wxString &value)
{
    wxString text = value;
    text.Trim(true).Trim(false);
    long number = 0;
    if (text.Left(2).Lower() == "0x")
    {
        if (!text.Mid(2).ToLong(&number, 16))
            return 0;
        return (int) number;
    }
    if (!text.ToLong(&number, 10))
        return 0;
    return (int) number;
}

static int suiteParseOnOff(const wxString &value, int defaultVal)
{
    wxString text = value;
    text.Trim(true).Trim(false);
    text.LowerCase();
    if (text == "off" || text == "no" || text == "false" || text == "0")
        return 0;
    if (text == "on" || text == "yes" || text == "true" || text == "1")
        return 1;
    return defaultVal;
}

// Suite-level overrides applied after the machine XML has been parsed: the
// machine XML stays a normal standalone config. A suite <link> marks the
// named endpoint as linked and can override the terminal baud; <dip>/<caps>
// on a suite <machine> change the first DIP value and forceUpperCase.
static int suiteBaudIndex(int baud)
{
    if (baud <= 0)
        return -1;
    for (int i=0; i<(int)(sizeof(parserBaudRateValue_)/sizeof(parserBaudRateValue_[0])); i++)
    {
        if (parserBaudRateValue_[i] == baud)
            return i;
    }
    return -1;
}

static void applySuiteMachineOverrides(Machine *machine, ComputerConfiguration &config)
{
    if (p_Suite == NULL || !p_Suite->suiteConfiguration.active || machine == NULL || machine->suiteId.IsEmpty())
        return;

    SuiteConfiguration &suite = p_Suite->suiteConfiguration;
    SuiteMachineConfiguration *entry = NULL;
    for (size_t i=0; i<suite.machines.size(); i++)
    {
        if (suite.machines[i].id == machine->suiteId)
        {
            entry = &suite.machines[i];
            break;
        }
    }
    if (entry != NULL)
    {
        if (entry->dipOverride >= 0 && !config.dipConfiguration.empty())
            config.dipConfiguration[0].value = entry->dipOverride;
        if (entry->capsOverride >= 0)
            config.forceUpperCase = (entry->capsOverride != 0);
    }

    for (size_t i=0; i<suite.links.size(); i++)
    {
        const SuiteLinkConfiguration &link = suite.links[i];
        int fromColon = link.from.Find(':');
        int toColon = link.to.Find(':');
        wxString endpoint = "";
        bool linked = false;
        if (fromColon > 0 && link.from.Left(fromColon) == machine->suiteId)
        {
            endpoint = link.from.Mid(fromColon + 1);
            linked = true;
        }
        else if (toColon > 0 && link.to.Left(toColon) == machine->suiteId)
        {
            endpoint = link.to.Mid(toColon + 1);
            linked = true;
        }
        if (!linked)
            continue;
        if (!endpoint.IsEmpty())
            config.videoTerminalConfiguration.linkEndpoint = endpoint;
        if (link.baud > 0)
        {
            int baudIndex = suiteBaudIndex(link.baud);
            if (baudIndex >= 0)
            {
                config.videoTerminalConfiguration.baudR = baudIndex;
                config.videoTerminalConfiguration.baudT = baudIndex;
            }
        }
        break;
    }
}

// Resolve a suite <machine xml="..."> path: relative to the main XML
// directory first, then relative to the directory of the suite file itself.
static bool suiteResolveXmlPath(const wxString &xmlMainDir, const wxString &suiteDir, const wxString &xmlAttr, wxString &xmlDir, wxString &xmlFile)
{
    wxString separator(wxFileName::GetPathSeparator());
    wxString relative = xmlAttr;
    relative.Replace("/", separator);
    relative.Replace("\\", separator);

    wxString mainDir = xmlMainDir;
    if (!mainDir.IsEmpty() && !mainDir.EndsWith(separator))
        mainDir += separator;

    wxString fullPath = mainDir + relative;
    if (!wxFile::Exists(fullPath))
        fullPath = suiteDir + relative;
    if (!wxFile::Exists(fullPath))
        return false;

    wxFileName candidate(fullPath);
    xmlDir = candidate.GetPathWithSep();
    xmlFile = candidate.GetFullName();
    return true;
}

bool parseSuiteXmlFile(const wxString &suiteFullPath, const wxString &xmlMainDir, SuiteConfiguration &suiteConfig)
{
    SuiteConfiguration parsed;
    wxXmlDocument doc;
    if (!doc.Load(suiteFullPath))
        return false;
    wxXmlNode *root = doc.GetRoot();
    if (root == NULL || root->GetName() != "suite")
        return false;

    wxString suiteDir = wxFileName(suiteFullPath).GetPathWithSep();
    wxXmlNode *child = root->GetChildren();
    while (child != NULL)
    {
        wxString childName = child->GetName();
        if (childName == "machine")
        {
            SuiteMachineConfiguration entry;
            entry.id = child->GetAttribute("id", wxEmptyString);
            entry.debug = suiteAttrOn(child->GetAttribute("debug", "off"));
            entry.primary = suiteAttrOn(child->GetAttribute("primary", "off"));
            entry.dipOverride = -1;
            entry.capsOverride = -1;
            wxString xmlAttr = child->GetAttribute("xml", wxEmptyString);
            if (entry.id == "" || xmlAttr == "" || !suiteResolveXmlPath(xmlMainDir, suiteDir, xmlAttr, entry.xmlDirectory, entry.xmlFile))
            {
                p_Main->guiShowTextMessage("Invalid machine entry in suite XML: " + suiteFullPath);
                return false;
            }
            wxXmlNode *overrideNode = child->GetChildren();
            while (overrideNode != NULL)
            {
                wxString overrideName = overrideNode->GetName();
                if (overrideName == "dip")
                    entry.dipOverride = suiteParseNumber(overrideNode->GetNodeContent());
                else if (overrideName == "caps")
                    entry.capsOverride = suiteParseOnOff(overrideNode->GetNodeContent(), -1);
                overrideNode = overrideNode->GetNext();
            }
            parsed.machines.push_back(entry);
        }
        else if (childName == "link")
        {
            SuiteLinkConfiguration link;
            link.from = child->GetAttribute("from", wxEmptyString);
            link.to = child->GetAttribute("to", wxEmptyString);
            link.baud = suiteParseNumber(child->GetAttribute("baud", "0"));
            parsed.links.push_back(link);
        }
        child = child->GetNext();
    }

    if (parsed.machines.empty())
    {
        p_Main->guiShowTextMessage("Suite XML has no machines: " + suiteFullPath);
        return false;
    }

    parsed.active = true;
    parsed.primaryIndex = 0;
    for (size_t i=0; i<parsed.machines.size(); i++)
    {
        if (parsed.machines[i].primary)
        {
            parsed.primaryIndex = (int)i;
            break;
        }
    }
    suiteConfig = parsed;
    return true;
}

void XmlParser::parseXmlFile(wxString xmlDir, wxString xmlFile)
{
    // Suite XML: parse the suite definition and continue with the primary
    // machine's XML, so the GUI and start path see the primary configuration
    // while p_Suite->suiteConfiguration drives the secondary machines.
    if (xmlDir != "" && xmlFile != "" && currentMachine()->isPrimary() && isSuiteXmlFile(xmlDir + xmlFile))
    {
        if (parseSuiteXmlFile(xmlDir + xmlFile, computerConfiguration.xmlFileConfiguration.mainDirectory, p_Suite->suiteConfiguration))
        {
            SuiteMachineConfiguration &primary = p_Suite->suiteConfiguration.machines[p_Suite->suiteConfiguration.primaryIndex];
            currentMachine()->suiteId = primary.id;
            currentMachine()->suiteDebug = primary.debug;
            xmlDir = primary.xmlDirectory;
            xmlFile = primary.xmlFile;
            // Always re-parse the primary machine XML from its base so suite
            // overrides/links are applied fresh when a suite is selected.
            currentMachine()->oldXmlFileName = "";
        }
        else
        {
            p_Suite->suiteConfiguration.clear();
            currentMachine()->suiteId = "";
            currentMachine()->suiteDebug = false;
            return;
        }
    }
    else if (currentMachine()->isPrimary())
    {
        bool wasSuite = p_Suite != NULL && (p_Suite->suiteConfiguration.active || !currentMachine()->suiteId.IsEmpty());
        p_Suite->suiteConfiguration.clear();
        currentMachine()->suiteId = "";
        currentMachine()->suiteDebug = false;
        if (wasSuite)
            currentMachine()->oldXmlFileName = "";
    }
    wxString tagList[]=
    {
        "system",
        "modkeys",
        "bootstrap",
        "frontpanel",
        "memory",
        "disk",
        "video",
        "keyboard",
        "keypad",
        "bitkeypad",
        "xlkeypad",
        "vt",
        "printer",
        "cassette",
        "xmodem",
        "hexmodem",
        "efbuttons",
        "sound",
        "dip",
        "iogroup",
        "flipflop",
        "rtc",
        "usb",
        "keyfile",
        "splash",
        "videodump",
        "memaccess",
        "gui",
        "basic",
        "locations",
        "diagnostic",
        "batchwav",
        "cdp1851",
        "cdp1852",
        "cdp1854",
        "cdp1855",
        "cdp1877",
        "cdp1878",
        "cd4536b",
        "payphone",
        "payphone_fw",
        "mm57109",
        "scn2671",
        "ad_convertor",
        "ami_int_controller",
        "pecomnet",
        "debugger",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_SYSTEM,
        TAG_MODKEYS,
        TAG_BOOTSTRAP,
        TAG_PANEL,
        TAG_MEMORY,
        TAG_DISK,
        TAG_VIDEO,
        TAG_KEYBOARD,
        TAG_KEYPAD,
        TAG_BITKEYPAD,
        TAG_CVKEYPAD,
        TAG_VT,
        TAG_PRINTER,
        TAG_CASSETTE,
        TAG_XMODEM,
        TAG_HEXMODEM,
        TAG_EFBUTTONS,
        TAG_SOUND,
        TAG_DIP,
        TAG_IOGROUP,
        TAG_FLIPFLOP,
        TAG_RTC,
        TAG_USB,
        TAG_KEYFILE,
        TAG_SPLASH,
        TAG_VIDEODUMP,
        TAG_MEMACCESS,
        TAG_GUI,
        TAG_BASIC,
        TAG_LOCATIONS,
        TAG_DIAG,
        TAG_BATCHWAV,
        TAG_CDP1851,
        TAG_CDP1852,
        TAG_CDP1854,
        TAG_CDP1855,
        TAG_CDP1877,
        TAG_CDP1878,
        TAG_CD4536B,
        TAG_CT2425,
        TAG_CT2425_FW,
        TAG_MM57109,
        TAG_SCN2671,
        TAG_AD_CONVERTOR,
        TAG_AMI_INT_CONTROLLER,
        TAG_PECOMNET,
        TAG_DEBUGGER,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    if (!wxFile::Exists(xmlDir + xmlFile) || xmlFile == "" || xmlDir == "")
    {
//        p_Main->guiShowTextMessage("XML not found: dir=[" + xmlDir + "] file=[" + xmlFile + "]");
        memConfigNumber_ = 2;
        computerConfiguration.memoryConfiguration.resize(memConfigNumber_);
        computerConfiguration.memoryConfiguration[0].filename = "";
        computerConfiguration.memoryConfiguration[1].filename = "";
        computerConfiguration.fdcType_ = FDCTYPE_17XX;
        computerConfiguration.frontPanelConfiguration.clear();
        computerConfiguration.frontPanelConfiguration.resize(1);
        computerConfiguration.frontPanelConfiguration[PANEL_MAIN].backgroundColorCode = -1;
        return;
    }
        
    wxFileName xmlFileName = wxFileName(xmlDir + xmlFile);
    wxDateTime newDate = xmlFileName.GetModificationTime();
    
    bool suiteMachine = p_Suite != NULL && p_Suite->suiteConfiguration.active && !currentMachine()->suiteId.IsEmpty();
    if (currentMachine()->oldXmlFileName == xmlDir + xmlFile && !suiteMachine)
    {
        if (newDate.IsEqualTo(currentMachine()->oldXmlDate))
        {
 //           p_Main->guiShowTextMessage("XML file not reloaded");
            return;
        }
    }
    
    xmlBaseConfigInit();
	
    memConfigNumber_ = 2;
    computerConfiguration.memoryConfiguration.resize(memConfigNumber_);
    computerConfiguration.memoryConfiguration[0].filename = "";
    computerConfiguration.memoryConfiguration[1].filename = "";
    computerConfiguration.fdcType_ = FDCTYPE_17XX;

    setCpuType("");
    if (currentMachine()->isPrimary())
    {
        for (Byte instruction = 0xd0; instruction< 0xe0; instruction++)
            p_Main->setNumberOfBytes(instruction, 1);
    }

    computerInfo.ploadExtension = "";
    computerConfiguration.autoBootConfiguration.defined = false;
    computerConfiguration.f12reset = true;
    computerConfiguration.autoBootConfiguration.dmaOutOnBoot = false;
    computerConfiguration.autoBootConfiguration.dmaOutOnBootIfMem0is0 = false;
    computerConfiguration.autoBootConfiguration.address = 0;
    computerConfiguration.monitorConfiguration.defined = false;

    computerConfiguration.bootstrapConfiguration.defined = false;
    computerConfiguration.dmaConfiguration.defined = false;
    computerConfiguration.dmaInReset_defined = false;
    computerConfiguration.waitOnStartup = false;
    computerConfiguration.autoRunSeconds = 0;
    computerConfiguration.interruptConfiguration.defined = false;
    
    for (int io=0; io<LAST_IO_DEFINITION; io++)
        computerConfiguration.ioMask[io] = 0xff;

    computerConfiguration.keyPadDefinitionFile = "keydefinition.txt";

    computerConfiguration.memoryMask = 0xffff;
    
    computerConfiguration.memoryConfiguration[0].start = 0;
    computerConfiguration.memoryConfiguration[0].type = UNDEFINED;
    computerConfiguration.memoryConfiguration[0].cartType = CART_BIN;
    computerConfiguration.memoryConfiguration[1].start = 0;
    computerConfiguration.memoryConfiguration[1].type = UNDEFINED;
    computerConfiguration.memoryConfiguration[1].cartType = CART_NONE;
    computerConfiguration.slotConfiguration.maxSlotNumber_ = 0;
    computerConfiguration.slotConfiguration.banksInUse_ = false;
    computerConfiguration.slotConfiguration.slotInfo.clear();
    computerConfiguration.mcrConfiguration.mapInfo.clear();
    computerConfiguration.mcrConfiguration.maxMapNumber_ = 0;
    computerConfiguration.mcrConfiguration.output = init_IoPort();
    computerConfiguration.mcrConfiguration.bbat = init_IoPort();
    computerConfiguration.diagnosticBoardConfiguration.defined = false;
    computerConfiguration.diagnosticBoardConfiguration.active = false;
    computerConfiguration.useBatchWav_ = false;
    computerConfiguration.nvRamMpConfiguration.defined = false;
    computerConfiguration.nvRamMpConfiguration.followMpSwitch = false;
    computerConfiguration.nvRamConfiguration.defined = false;
//    computerConfiguration.nvRamDisableDefault = false;
    computerConfiguration.rtcCdp1879Configuration.defined = false;
    computerConfiguration.rtcM48t58Configuration.defined = false;
    computerConfiguration.rtcDs12887Configuration.defined = false;
    computerConfiguration.rtcMm58174Configuration.defined = false;
    computerConfiguration.superBoardConfiguration.defined = false;
    computerConfiguration.memoryMapperConfiguration.defined = false;
    computerConfiguration.memoryMapperConfiguration.nvram = false;
    computerConfiguration.multicartEmsNumber_ = -1;
    computerConfiguration.fdcConfiguration.wd1793_defined = false;
    computerConfiguration.fdcConfiguration.wd1770_defined = false;
    computerConfiguration.upd765Configuration.defined = false;
    computerConfiguration.ideConfiguration.defined = false;

    computerConfiguration.numberOfVideoTypes_ = 0;
    
    computerConfiguration.tu58Configuration.defined = false;

    computerConfiguration.interlace_ = false;

    computerConfiguration.useHexKeyboard = false;
    for (int pad=0; pad<MAX_BITKEYPADS; pad++)
        computerConfiguration.bitKeypadConfiguration[pad].defined = false;

    computerConfiguration.matrixKeyboardConfiguration.defined = false;
    computerConfiguration.matrixKeyboardConfiguration.input = init_IoPort();
    computerConfiguration.matrixKeyboardConfiguration.output = init_IoPort();
    computerConfiguration.cdp1871Configuration.defined = false;
    computerConfiguration.asciiKeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.interrupt = false;
    computerConfiguration.gpioPs2KeyboardConfiguration.defined = false;
    computerConfiguration.gpioPs2KeyboardConfiguration.interrupt = false;
    computerConfiguration.forceUpperCase = false;
    computerConfiguration.numberOfPadKeys = 16;
    computerConfiguration.defaultKeyDefinition[0] = "vipiidefault";
    computerConfiguration.defaultKeyDefinition[1] = "vipiidefault";
    for (int pad=0; pad<MAX_LATCHKEYPADS; pad++)
    {
        computerConfiguration.keyLatchConfiguration[pad].defined = false;
        computerConfiguration.keyLatchConfiguration[pad].output = init_IoPort();
        computerConfiguration.keyLatchConfiguration[pad].diagonalKeys.clear();
    }
    computerConfiguration.fredKeypadConfiguration.defined= false;
    computerConfiguration.etiKeypadConfiguration.defined= false;
    computerConfiguration.adConvertorConfiguration.defined = false;
    computerConfiguration.ay_3_8912Configuration.defined = false;

    computerConfiguration.videoTerminalConfiguration.type = VTNONE;
    computerConfiguration.videoTerminalConfiguration.linkEndpoint = "";
    computerConfiguration.videoTerminalConfiguration.show = true;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].reverseQ = -1;
    computerConfiguration.videoTerminalConfiguration.efInterrupt = init_EfFlag();
    computerConfiguration.videoTerminalConfiguration.ef = init_EfFlag();
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].efReverse = false;
    computerConfiguration.videoTerminalConfiguration.ef.flagNumber = 4;
    computerConfiguration.videoTerminalConfiguration.external = false;
    computerConfiguration.videoTerminalConfiguration.loop_back = false;
    computerConfiguration.videoTerminalConfiguration.scn2671_defined = false;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].uart1854_defined = false;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].uart16450_defined = false;
    computerConfiguration.videoTerminalConfiguration.baudR = 4;
    computerConfiguration.videoTerminalConfiguration.baudT = 4;
    computerConfiguration.videoTerminalConfiguration.baudCorrectionR = 0.5;
    computerConfiguration.videoTerminalConfiguration.baudCorrectionT = 0.5;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].serialPort = "";
    for (int i=0; i<XML_VT_MAX; i++)
        computerConfiguration.videoTerminalConfiguration.specifiedInXml[i] = false;

    computerConfiguration.autoCassetteLoad_ = true;
    computerConfiguration.turbo_ = true;
    computerConfiguration.ledTime_ = "100";
    computerConfiguration.memAccessConfiguration.useLocation = false;
    computerConfiguration.memAccessConfiguration.saveStart = 0;
    computerConfiguration.memAccessConfiguration.saveStartString = "0";
    computerConfiguration.characterRomConfiguration.fileName = "";
    computerConfiguration.batchConfiguration.fileName = "";

    computerConfiguration.keyFileConfiguration.fileName = "";
    computerConfiguration.printerFileConfiguration.fileName = "printerout.txt";
    computerConfiguration.screenDumpFileConfiguration.fileName = "screendump.png";
    computerConfiguration.videoTerminalConfiguration.xmodemFileName = "";

    computerConfiguration.useSplashScreen_ = false;
    computerConfiguration.splashConfiguration.text = "";
    computerConfiguration.debuggerConfiguration.videoLog_active = false;
    computerConfiguration.debuggerConfiguration.videoLog_defined = false;
    computerConfiguration.debuggerConfiguration.pseudoVariant = "";

    
    computerConfiguration.locationTriggerConfiguration.resize(65536);
    for (int address=0; address<65536; address++)
    {
        computerConfiguration.locationTriggerConfiguration[address].index.resize(1);
        computerConfiguration.locationTriggerConfiguration[address].index[0] = -1;
    }
    
    computerConfiguration.modKeyConfiguration.resetKey.clear();
    computerConfiguration.modKeyConfiguration.stopKey.clear();
    computerConfiguration.modKeyConfiguration.macModifier = wxMOD_CONTROL;
    computerConfiguration.modKeyConfiguration.windowsModifier = wxMOD_ALT;
    computerConfiguration.modKeyConfiguration.linuxModifier = wxMOD_ALT;
    computerConfiguration.addressLocationConfiguration.locationInfo.clear();
    computerConfiguration.addressLocationConfiguration.keyInputAddress.clear();
    computerConfiguration.addressLocationConfiguration.writeAddress.clear();
    computerConfiguration.addressLocationConfiguration.readAddress.clear();
    computerConfiguration.addressLocationConfiguration.inReleaseAddress.clear();
    computerConfiguration.assemblerConfiguration.clear();
    computerConfiguration.cdp1851Configuration.clear();
    computerConfiguration.cdp1852Configuration.clear();
    computerConfiguration.cdp1854Configuration.clear();
    computerConfiguration.cdp1877Configuration.clear();
    computerConfiguration.amiIntControllerConfiguration.defined = false;
    computerConfiguration.cdp1878Configuration.clear();
    computerConfiguration.cd4536bConfiguration.clear();
    computerConfiguration.ct2425Configuration.clear();
    computerConfiguration.ct2425CoinConfiguration.clear();
    computerConfiguration.scn2671Configuration.clear();
    computerConfiguration.dipConfiguration.clear();
    computerConfiguration.sepConfiguration.clear();
    computerConfiguration.memoryRamPartConfiguration.clear();
    computerConfiguration.memoryCopyConfiguration.clear();
    computerConfiguration.emsMemoryConfiguration.clear();
    computerConfiguration.memoryConfiguration[0].pulldownDir.Clear();
    computerConfiguration.memoryConfiguration[0].pulldownMask.Clear();
    computerConfiguration.memoryConfiguration[0].pulldownExclude.Clear();
    computerConfiguration.memoryConfiguration[0].pulldownExclude2.Clear();
    computerConfiguration.memoryConfiguration[1].pulldownDir.Clear();
    computerConfiguration.memoryConfiguration[1].pulldownMask.Clear();
    computerConfiguration.memoryConfiguration[1].pulldownExclude.Clear();
    computerConfiguration.memoryConfiguration[1].pulldownExclude2.Clear();

    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomFileName = "vt100.bin";
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavFileName = "";

    computerConfiguration.addressLocationConfiguration.code_start = -1;
    computerConfiguration.addressLocationConfiguration.code_start_high = -1;
    computerConfiguration.addressLocationConfiguration.code_start_low = -1;
    computerConfiguration.addressLocationConfiguration.code_end_high = -1;
    computerConfiguration.addressLocationConfiguration.code_end_low = -1;
    computerConfiguration.addressLocationConfiguration.reg_end = -1;
    computerConfiguration.printerOn_ = false;
    computerConfiguration.basicPrinterConfiguration.defined = false;
    computerConfiguration.parallelPrinterConfiguration.defined = false;
    computerConfiguration.centronicsPrinterConfiguration.defined = false;
    computerConfiguration.serialPrinterConfiguration.defined = false;
    computerConfiguration.thermalPrinterConfiguration.defined = false;
    computerConfiguration.qSerialPrinterConfiguration.defined = false;
    computerConfiguration.pecomNetConfiguration.defined = false;
    computerConfiguration.pecomNetConfiguration.ioGroupVector.clear();
    computerConfiguration.pecomNetConfiguration.ef = init_EfFlag();
    computerConfiguration.pecomNetConfiguration.dirname = "PecomFiles";
    computerConfiguration.pecomNetConfiguration.lockfile = ".pecom_locks.json";
    computerConfiguration.pecomNetConfiguration.printlog = "";
    computerConfiguration.cdp1851PrinterConfiguration.defined = false;
    computerConfiguration.cdp1851PrinterConfiguration.busyCycleTime = 10;
    computerConfiguration.cdp1851PrinterConfiguration.ackCycleTime = 0.5;
    computerConfiguration.cdp1851PrinterConfiguration.portFunction[0] = CDP1851_PRINTER_FUNC_LATCH;
    computerConfiguration.cdp1851PrinterConfiguration.portFunction[1] = CDP1851_PRINTER_FUNC_IO;
    computerConfiguration.cdp1851PrinterConfiguration.portRdyFunction[0] = CDP1851_PRINTER_FUNC_STROBE;
    computerConfiguration.cdp1851PrinterConfiguration.portRdyFunction[1] = CDP1851_PRINTER_FUNC_AUTO_LF;
    computerConfiguration.cdp1851PrinterConfiguration.portStrobeFunction[0] = CDP1851_PRINTER_FUNC_ACK;
    computerConfiguration.cdp1851PrinterConfiguration.portStrobeFunction[1] = CDP1851_PRINTER_FUNC_BUSY;
    computerConfiguration.cdp1851PrinterConfiguration.ackMask = 0;
    computerConfiguration.cdp1851PrinterConfiguration.busyMask = 0;
    computerConfiguration.cdp1851PrinterConfiguration.selectInMask = 0;
    computerConfiguration.cdp1851PrinterConfiguration.errorMask = 0;
    computerConfiguration.cdp1851PrinterConfiguration.paperOutMask = 0;
    computerConfiguration.cdp1851PrinterConfiguration.init.portNumber = -1;
    computerConfiguration.cdp1851PrinterConfiguration.selectOut.portNumber = -1;
    computerConfiguration.cdp1851PrinterConfiguration.strobe.portNumber = -1;
    computerConfiguration.cdp1851PrinterConfiguration.autoLf.portNumber = -1;
    computerConfiguration.cdp1851PrinterConfiguration.selectIn.portNumber = -1;
    computerConfiguration.cdp1851PrinterConfiguration.error.portNumber = -1;
    computerConfiguration.cdp1851PrinterConfiguration.paperOut.portNumber = -1;
    computerConfiguration.cdp1851PrinterConfiguration.busy.portNumber = -1;
    computerConfiguration.cdp1851PrinterConfiguration.ack.portNumber = -1;
    computerConfiguration.cdp1851PrinterConfiguration.init.active = 0;
    computerConfiguration.cdp1851PrinterConfiguration.selectOut.active = 0;
    computerConfiguration.cdp1851PrinterConfiguration.strobe.active = 0;
    computerConfiguration.cdp1851PrinterConfiguration.autoLf.active = 0;
    computerConfiguration.cdp1851PrinterConfiguration.busy.active = 1;
    computerConfiguration.cdp1851PrinterConfiguration.ack.active = 0;
    computerConfiguration.cdp1851PrinterConfiguration.selectIn.active = 1;
    computerConfiguration.cdp1851PrinterConfiguration.error.active = 0;
    computerConfiguration.cdp1851PrinterConfiguration.paperOut.active = 1;
    computerConfiguration.cdp1855Configuration.defined = false;
    computerConfiguration.mm57109Configuration.defined = false;

    computerConfiguration.videoTerminalConfiguration.xModem_defined = false;
    computerConfiguration.videoTerminalConfiguration.hexModem_defined = false;
    computerConfiguration.swTapeConfiguration.defined = false;
    computerConfiguration.swTapeConfiguration.twoDecks = false;
    computerConfiguration.swTapeConfiguration.ioGroupVector.clear();
    computerConfiguration.swTapeConfiguration.output = init_IoPort();
    computerConfiguration.swTapeConfiguration.outputQ = init_IoPort();
    computerConfiguration.swTapeConfiguration.ef = init_EfFlag();
    computerConfiguration.swTapeConfiguration.efRun = init_EfFlag();
    computerConfiguration.swTapeConfiguration.stopDelay = 0;
    computerConfiguration.swTapeConfiguration.endDelay = 0;
    computerConfiguration.swTapeConfiguration.keyClear = false;
    computerConfiguration.swTapeConfiguration.flipq = false;

    computerConfiguration.hwTapeConfiguration.defined = false;
    computerConfiguration.hwTapeConfiguration.twoDecks = false;
    computerConfiguration.hwTapeConfiguration.format = TAPE_FORMAT_AUTO;
    computerConfiguration.hwTapeConfiguration.ioGroupVector.clear();
    computerConfiguration.hwTapeConfiguration.output = init_IoPort();
    computerConfiguration.hwTapeConfiguration.input = init_IoPort();
    computerConfiguration.hwTapeConfiguration.outputMode = init_IoPort();
    computerConfiguration.hwTapeConfiguration.outputSound = init_IoPort();
    computerConfiguration.hwTapeConfiguration.ef = init_EfFlag();
    computerConfiguration.hwTapeConfiguration.efRun = init_EfFlag();
    computerConfiguration.hwTapeConfiguration.efBufferEmpty = init_EfFlag();
    computerConfiguration.hwTapeConfiguration.efError = init_EfFlag();
    computerConfiguration.hwTapeConfiguration.stopTone = false;
    computerConfiguration.hwTapeConfiguration.startOnReset = false;
    computerConfiguration.hwTapeConfiguration.startBit = 1;
    computerConfiguration.hwTapeConfiguration.dataBits = 8;
    computerConfiguration.hwTapeConfiguration.stopBit = 0;
    computerConfiguration.hwTapeConfiguration.stopBitIgnore = false;
    computerConfiguration.hwTapeConfiguration.stopDelay = 0;
    computerConfiguration.hwTapeConfiguration.frequency0 = 4000;
    computerConfiguration.hwTapeConfiguration.frequency1 = 2000;
    computerConfiguration.hwTapeConfiguration.frequencyBorder = 3000;
    computerConfiguration.hwTapeConfiguration.threshold8Bit = 10;
    computerConfiguration.hwTapeConfiguration.threshold16Bit = 120;
    computerConfiguration.hwTapeConfiguration.threshold24Bit = 1000;
    computerConfiguration.hwTapeConfiguration.audioChannelLeft = true;
    computerConfiguration.hwTapeConfiguration.dataChannelLeft = true;

    computerConfiguration.soundConfiguration.type = SOUND_OFF;
    computerConfiguration.soundConfiguration.stereo = 1;
    computerConfiguration.soundConfiguration.beepFrequency = 250;

    computerConfiguration.efButtonsConfiguration.efButton.clear();
    computerConfiguration.efButtonsConfiguration.defined = false;
    computerConfiguration.ledDisplayConfiguration.defined = false;
    
    computerConfiguration.frontPanelConfiguration.clear();
    computerConfiguration.frontPanelConfiguration.resize(1);
    computerConfiguration.frontPanelConfiguration[PANEL_MAIN].defined = false;
    computerConfiguration.frontPanelConfiguration[PANEL_MAIN].show = false;
    computerConfiguration.frontPanelConfiguration[PANEL_MAIN].size.x = 0;
    computerConfiguration.frontPanelConfiguration[PANEL_MAIN].size.y = 0;
    computerConfiguration.frontPanelConfiguration[PANEL_MAIN].backgroundColorCode = -1;
    
    computerConfiguration.mainFrontPanelConfiguration.nibbleLeds = false;
    computerConfiguration.mainFrontPanelConfiguration.dataSwitchButtons = false;
    computerConfiguration.mainFrontPanelConfiguration.dataPushButtons = false;
    computerConfiguration.mainFrontPanelConfiguration.powerButtonDefined = false;
    computerConfiguration.mainFrontPanelConfiguration.waitButtonDefined = false;
    computerConfiguration.mainFrontPanelConfiguration.amKey = -1;
    computerConfiguration.mainFrontPanelConfiguration.xBorder = windowInfo.xBorder2;
    computerConfiguration.mainFrontPanelConfiguration.yBorder = windowInfo.yBorder2;

    computerConfiguration.giantBoardConfiguration.defined = false;
    computerConfiguration.bootstrapConfiguration.type = BOOTSTRAPNONE;

    computerConfiguration.hexDisplayConfiguration.output = init_IoPort();
    computerConfiguration.hexDisplayConfiguration.input = init_IoPort();
    computerConfiguration.hexDisplayConfiguration.defined = false;
    computerConfiguration.multiSegDisplayConfiguration.defined = false;
    computerConfiguration.multiSegDisplayConfiguration.multiTilNumber = 0;
    computerConfiguration.multiSegDisplayConfiguration.tilFontFile = "";
    computerConfiguration.multiSegDisplayConfiguration.reversePolarity = false;
    computerConfiguration.multiSegDisplayConfiguration.multitilAddressLineWait = -1;
    computerConfiguration.multiSegDisplayConfiguration.multitilAddressLineHigh = -1;
    computerConfiguration.multiSegDisplayConfiguration.man2815 = false;
    computerConfiguration.multiSegDisplayConfiguration.multitilPolarityToggle = false;
    computerConfiguration.multiSegDisplayConfiguration.multitilPolarityStartInverted = false;

    computerConfiguration.flipflopConfiguration.output = init_IoPort();
    computerConfiguration.flipflopConfiguration.ef = init_EfFlag();

    computerConfiguration.ioGroupConfiguration.defined = false;

    computerConfiguration.cvKeypadConfiguration.defined = false;

    computerConfiguration.bitSoundConfiguration.defined = false;

    computerConfiguration.inputSoundConfiguration.defined = false;
    computerConfiguration.inputSoundConfiguration.port = -1;
    computerConfiguration.inputSoundConfiguration.pulse = 8;
    
    computerConfiguration.videoTerminalConfiguration.defaultX = mainWindowX_+windowInfo.mainwX+windowInfo.xBorder;
    computerConfiguration.videoTerminalConfiguration.defaultY = mainWindowY_;
    defaultFrontPanelX_ = mainWindowX_+windowInfo.xBorder2;
    defaultFrontPanelY_ = mainWindowY_+windowInfo.mainwY+windowInfo.yBorder;
        
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt52SetUpFeature = 0x4092l;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt100SetUpFeature = 0xcad2l;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].parity = false;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].paritySense = false;
    computerConfiguration.videoTerminalConfiguration.defaultBellFrequency = 800;

    configPointer->Read("/Xml/DebugScrt", &computerConfiguration.debuggerConfiguration.mode, true);
    computerConfiguration.debuggerConfiguration.callAddresses.clear();
    computerConfiguration.debuggerConfiguration.returnAddresses.clear();
    computerConfiguration.debuggerConfiguration.callRegister = configPointer->Read("/Xml/DebugCallReg", 4);
    computerConfiguration.debuggerConfiguration.callAddress = configPointer->Read("/Xml/DebugCallAddress", -1);
    computerConfiguration.debuggerConfiguration.returnRegister = configPointer->Read("/Xml/DebugRetReg", 5);
    computerConfiguration.debuggerConfiguration.returnAddress = configPointer->Read("/Xml/DebugRetAddress", -1);

    computerConfiguration.ledDisplayConfiguration.showDataOnLoad = false;
    computerConfiguration.ledDisplayConfiguration.followSwitches = false;
    computerConfiguration.ledDisplayConfiguration.followButton = false;
    computerConfiguration.ledDisplayConfiguration.showDataOnCycle = false;
    for (int til=0; til<MAX_DATA_TIL; til++)
    {
        computerConfiguration.ledDisplayConfiguration.datatil[til] = false;
        computerConfiguration.ledDisplayConfiguration.datatilDpQ[til] = false;
    }
    for (int til=0; til<MAX_ADDRESS_TIL; til++)
        computerConfiguration.ledDisplayConfiguration.addresstil[til] = false;
    for (int til=0; til<MAX_MULTI_TIL; til++)
    {
        computerConfiguration.multiSegDisplayConfiguration.multitil[til] = false;
        computerConfiguration.multiSegDisplayConfiguration.multitilAddressLine[til] = -1;
    }

    computerConfiguration.runPressType = RUN_TYPE_DEFAULT;
    computerConfiguration.resetPressType = RESET_TYPE_DEFAULT;
    computerConfiguration.stepPressType = STEP_TYPE_DEFAULT;

    for (int ef=1; ef<5; ef++)
        computerConfiguration.bitKeypadEf[ef] = false;

    computerConfiguration.mainDir_ = dataDir_;

    int tagTypeInt;
    wxString padLetter, padNumber;

    warningText_ = "";
    
    wxXmlDocument doc;
    
    if (!doc.Load(xmlDir + xmlFile))
    {
        p_Main->guiShowTextMessage("Error loading XML file");
        return;
    }
    
    // start processing the XML file
    if (doc.GetRoot()->GetName() != "emmaconfig")
    {
        p_Main->guiShowTextMessage("Invalid XML file");
        return;
    }

    currentMachine()->oldXmlFileName = xmlDir + xmlFile;
    currentMachine()->oldXmlDate = newDate;

    wxXmlNode *child = doc.GetRoot()->GetChildren();
    
    tagTypeInt = 0;
    bool continueLoop = true;
    while (child && continueLoop)
    {
        wxString childName = child->GetName();
        
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        if (tagTypeInt == TAG_SYSTEM)
        {
            parseXml_System (*child);
            continueLoop = false;
        }
    }

    // These & reset dirnames - this should come after parseXml_System, so mainDir is set according to system/dirname from xml file
    videoConfigInit();
    visConfigInit();
    tms9918ConfigInit();
    i8275ConfigInit();
    scn2672ConfigInit();
    crt8002ConfigInit();
    mc6845ConfigInit();
    hd44780ConfigInit();
    mc6847ConfigInit();
    pixieConfigInit();
    coinVideoConfigInit();
    sn76430NConfigInit();
    cdp1862ConfigInit();
    cdp1864ConfigInit();
    fredVideoConfigInit();
    vip2KVideoConfigInit();
    st4VideoConfigInit();

    otherConfigInit();
    ct2425ConfigInit();

    for (int fdcType = 0; fdcType<FDCTYPE_MAX; fdcType++)
    {
        for (int disk=0; disk<4; disk++)
        {
            floppy_[fdcType][disk] = "";
            floppyDir_[fdcType][disk] = computerConfiguration.mainDir_;
            directoryMode_[fdcType][disk] = false;
        }
    }
    for (int tape=0; tape<2; tape++)
    {
        computerConfiguration.wavConfiguration[tape].fileName = "";
        computerConfiguration.wavConfiguration[tape].directory = computerConfiguration.mainDir_;
    }
    for (int mem=0; mem<2; mem++)
        computerConfiguration.memoryConfiguration[mem].dirname = computerConfiguration.mainDir_;

    computerConfiguration.memAccessConfiguration.directory = computerConfiguration.mainDir_ ;
    computerConfiguration.characterRomConfiguration.directory = computerConfiguration.mainDir_ ;
    computerConfiguration.batchConfiguration.directory = computerConfiguration.mainDir_ ;
    computerConfiguration.keyFileConfiguration.directory = computerConfiguration.mainDir_;
    computerConfiguration.printerFileConfiguration.directory = computerConfiguration.mainDir_;
    computerConfiguration.screenDumpFileConfiguration.directory = computerConfiguration.mainDir_;
    computerConfiguration.videoTerminalConfiguration.xmodemDirectory = computerConfiguration.mainDir_;
    computerConfiguration.multiSegDisplayConfiguration.tilFontDirectory = computerConfiguration.mainDir_;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomDirectory = computerConfiguration.mainDir_ ;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavDirectory = computerConfiguration.mainDir_ ;
    computerConfiguration.videoTerminalConfiguration.qOutput = init_IoPort();
    for (int cassetteNumber=0; cassetteNumber<2; cassetteNumber++)
        computerConfiguration.wavConfiguration[cassetteNumber].directory = computerConfiguration.mainDir_ ;

    child = doc.GetRoot()->GetChildren();
    while (child)
    {
        wxString childName = child->GetName();
        int uartConnection = UART_CONNECTION_NONE;
        int pioConnection = PIO_CONNECTION_WINDOW;

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_SYSTEM:
     //           parseXml_System (*child);
            break;
                
            case TAG_MODKEYS:
                parseXml_ModKeys (*child);
            break;

            case TAG_BASIC:
                parseXml_Basic (*child);
            break;
                
            case TAG_LOCATIONS:
                parseXml_Locations (*child);
            break;
                
            case TAG_BOOTSTRAP:
                parseXml_Bootstrap (*child);
            break;
                
            case TAG_PANEL:
                if (computerConfiguration.frontPanelConfiguration[PANEL_MAIN].defined)
                {
                    computerConfiguration.frontPanelConfiguration.resize(computerConfiguration.frontPanelConfiguration.size()+1);
                    parseXml_FrontPanel (*child, (int)computerConfiguration.frontPanelConfiguration.size()-1);
                }
                else
                {
                    if (child->GetAttribute("type", wxEmptyString) == "io")
                        parseXml_FrontPanel (*child, PANEL_MAIN);
                    else
                    {
                        if (child->GetAttribute("init", wxEmptyString) == "on")
                            computerConfiguration.frontPanelConfiguration[PANEL_MAIN].show = true;
                        
                        computerConfiguration.frontPanelConfiguration[PANEL_MAIN].defined = true;
                        parseXml_FrontPanel (*child, PANEL_MAIN);
                    }
                }
            break;
                
            case TAG_MEMORY:
                if (child->HasAttribute("mask"))
                    computerConfiguration.memoryMask = (int) parseXml_Number(*child, "mask");
                parseXml_Memory (*child);
            break;

            case TAG_DISK:
                computerConfiguration.fdcConfiguration.drives = (int) ((parseXml_Number(*child, "drives")-1)&0x3) + 1;
                if (child->GetAttribute("type", wxEmptyString) == "upd765")
                    parseXml_Upd765 (*child);
                if (child->GetAttribute("type", wxEmptyString) == "1793")
                {
                    computerConfiguration.fdcConfiguration.wd1793_defined = true;
                    parseXml_FdcDisk (*child);
                }
                if (child->GetAttribute("type", wxEmptyString) == "1770")
                {
                    computerConfiguration.fdcConfiguration.wd1770_defined = true;
                    parseXml_FdcDisk (*child);
                }
                if (child->GetAttribute("type", wxEmptyString) == "ide")
                    parseXml_IdeDisk (*child);
                if (child->GetAttribute("type", wxEmptyString) == "tu58")
                    parseXml_Tu58Disk (*child);
            break;
                
            case TAG_VIDEO:
                if (child->GetAttribute("type", wxEmptyString) == "coin")
                    parseXml_CoinVideo (*child);
                if (child->GetAttribute("type", wxEmptyString) == "pixie" || child->GetAttribute("type", wxEmptyString) == "cdp1861" || child->GetAttribute("type", wxEmptyString) == "1861")
                    parseXml_PixieVideo (*child);
                if (child->GetAttribute("type", wxEmptyString) == "cdp1862" || child->GetAttribute("type", wxEmptyString) == "1862")
                    parseXml_Cdp1862Video (*child);
                if (child->GetAttribute("type", wxEmptyString) == "cdp1864" || child->GetAttribute("type", wxEmptyString) == "1864")
                    parseXml_Cdp1864Video (*child);
                if (child->GetAttribute("type", wxEmptyString) == "vip2k")
                    parseXml_Vip2KVideo (*child);
                if (child->GetAttribute("type", wxEmptyString) == "fred")
                    parseXml_FredVideo (*child);
                if (child->GetAttribute("type", wxEmptyString) == "scn2672")
                    parseXml_Scn2672Video (*child);
                if (child->GetAttribute("type", wxEmptyString) == "crt8002")
                    parseXml_Crt8002Video (*child);
                if (child->GetAttribute("type", wxEmptyString) == "mc6845")
                    parseXml_MC6845Video (*child);
                if (child->GetAttribute("type", wxEmptyString) == "mc6847")
                    parseXml_MC6847Video (*child);
                if (child->GetAttribute("type", wxEmptyString) == "hd44780")
                    parseXml_HD44780Video (*child);
                if (child->GetAttribute("type", wxEmptyString) == "tms9918")
                    parseXml_TMS9918Video (*child);
                if (child->GetAttribute("type", wxEmptyString) == "intel8275")
                    parseXml_Intel8275Video (*child);
                if (child->GetAttribute("type", wxEmptyString) == "1870")
                    parseXml_VisVideo (*child);
                if (child->GetAttribute("type", wxEmptyString) == "sn76430n")
                    parseXml_SN76430NVideo (*child);
                if (child->GetAttribute("type", wxEmptyString) == "st4")
                    parseXml_St4Video (*child);
            break;

            case TAG_KEYBOARD:
                if (child->GetAttribute("type", wxEmptyString) == "ps2")
                {
                   computerConfiguration.ps2KeyboardConfiguration.interrupt = false;
                   parseXml_Ps2Keyboard (*child);
                }
                if (child->GetAttribute("type", wxEmptyString) == "ps2-interrupt")
                {
                   computerConfiguration.ps2KeyboardConfiguration.interrupt = true;
                   parseXml_Ps2Keyboard (*child);
                }
                if (child->GetAttribute("type", wxEmptyString) == "ps2-gpio")
                {
                   parseXml_Gpio (*child);
                }
                if (child->GetAttribute("type", wxEmptyString) == "ps2-89C4051")
                {
                   parseXml_Gpio (*child);
                }
                if (child->GetAttribute("type", wxEmptyString) == "ascii")
                   parseXml_AsciiKeyboard (*child);
                if (child->GetAttribute("type", wxEmptyString) == "1871")
                   parseXml_1871Keyboard (*child);
                if (child->GetAttribute("type", wxEmptyString) == "latch")
                    parseXml_LatchKeyboard (*child);
                if (child->GetAttribute("type", wxEmptyString) == "matrix")
                    parseXml_MatrixKeyboard (*child);
            break;

            case TAG_CDP1851:
                if (child->HasAttribute("connection"))
                {
                    if (child->GetAttribute("connection", wxEmptyString) == "window")
                    {
                        pioConnection = PIO_CONNECTION_WINDOW;
                        parseXml_Cdp1851 (*child, child->GetAttribute("init", wxEmptyString) == "on", pioConnection);
                    }
                    else
                    {
                        if (child->GetAttribute("connection", wxEmptyString) == "printer")
                            pioConnection = PIO_CONNECTION_PRINTER;
                        if (child->GetAttribute("connection", wxEmptyString) == "none")
                            pioConnection = PIO_CONNECTION_NONE;
                        parseXml_Cdp1851 (*child, false, pioConnection);
                    }
                }
                else
                {
                    pioConnection = PIO_CONNECTION_WINDOW;
                    parseXml_Cdp1851 (*child, child->GetAttribute("init", wxEmptyString) == "on", pioConnection);
                }
            break;

            case TAG_CDP1852:
                parseXml_Cdp1852 (*child, child->GetAttribute("init", wxEmptyString) == "on");
            break;

            case TAG_CDP1854:
                if (child->GetAttribute("connection", wxEmptyString) == "tu58")
                    uartConnection = UART_CONNECTION_TU58;
                if (child->GetAttribute("connection", wxEmptyString) == "vt1802")
                    uartConnection = UART_CONNECTION_VT1802;
                if (child->GetAttribute("connection", wxEmptyString) == "vis1802")
                    uartConnection = UART_CONNECTION_VIS1802;
                if (child->GetAttribute("connection", wxEmptyString) == "vt100")
                    uartConnection = UART_CONNECTION_VT100;
                if (child->GetAttribute("connection", wxEmptyString) == "loop_back")
                {
                    computerConfiguration.videoTerminalConfiguration.loop_back = true;
                    uartConnection = UART_CONNECTION_LOOP_BACK;
                }
                parseXml_Cdp1854 (*child, uartConnection);
            break;

            case TAG_CDP1855:
                computerConfiguration.cdp1855Configuration.maxNumberOfMdu =  (int)parseXml_Number(*child, "num");
                parseXml_Cdp1855 (*child);
            break;

            case TAG_CDP1877:
                parseXml_Cdp1877 (*child);
            break;

            case TAG_CDP1878:
                parseXml_Cdp1878 (*child);
            break;

            case TAG_CD4536B:
                parseXml_Cd4536b (*child);
            break;
                
            case TAG_CT2425_FW:
                parseXml_Ct2425Coins (*child);
            break;
                
            case TAG_CT2425:
                parseXml_Ct2425 (*child);
            break;

            case TAG_MM57109:
                parseXml_Mm57109 (*child);
            break;

            case TAG_SCN2671:
                if (child->GetAttribute("connection", wxEmptyString) == "tu58")
                    uartConnection = UART_CONNECTION_TU58;
                if (child->GetAttribute("connection", wxEmptyString) == "vt1802")
                    uartConnection = UART_CONNECTION_VT1802;
                if (child->GetAttribute("connection", wxEmptyString) == "vis1802")
                    uartConnection = UART_CONNECTION_VIS1802;
                if (child->GetAttribute("connection", wxEmptyString) == "vt100")
                    uartConnection = UART_CONNECTION_VT100;
                if (child->GetAttribute("connection", wxEmptyString) == "loop_back")
                {
                    computerConfiguration.videoTerminalConfiguration.loop_back = true;
                    uartConnection = UART_CONNECTION_LOOP_BACK;
                }
                parseXml_Scn2671 (*child, uartConnection);
            break;

            case TAG_AD_CONVERTOR:
                parseXml_AdConvertor (*child);
            break;

            case TAG_AMI_INT_CONTROLLER:
                parseXml_AmiIntController (*child);
            break;

            case TAG_PECOMNET:
                parseXml_PecomNet (*child);
            break;

            case TAG_KEYPAD:
                if (child->GetAttribute("type", wxEmptyString) == "elf")
                    parseXml_ElfKeypad (*child);
                if (child->GetAttribute("type", wxEmptyString) == "latch")
                {
                    if (child->HasAttribute("pad"))
                    {
                        for (int pad=1; pad<MAX_LATCHKEYPADS; pad++)
                        {
                            padLetter.Printf("%c", pad+97-1);
                            padNumber.Printf("%c", pad+49-1);
                            if (child->GetAttribute("pad", wxEmptyString) == padLetter || child->GetAttribute("pad", wxEmptyString) == padNumber)
                            {
                                computerConfiguration.keyLatchConfiguration[pad].padNumberStr = " " + child->GetAttribute("pad", wxEmptyString);
                                computerConfiguration.keyLatchConfiguration[pad].padNumberStr = EMMA_CAPITALIZE(computerConfiguration.keyLatchConfiguration[pad].padNumberStr);
                                if (parseXml_Number(*child, "keys") == 10)
                                    computerConfiguration.numberOfPadKeys = 10;
                                parseXml_LatchKeypad (pad, *child);
                            }
                        }
                    }
                    else
                    {
                        computerConfiguration.keyLatchConfiguration[1].padNumberStr = "";
                        if (parseXml_Number(*child, "keys") == 10)
                            computerConfiguration.numberOfPadKeys = 10;
                        parseXml_LatchKeypad (1, *child);
                    }
                }
                if (child->GetAttribute("type", wxEmptyString) == "fred")
                    parseXml_FredKeypad (*child);
                if (child->GetAttribute("type", wxEmptyString) == "hug" || child->GetAttribute("type", wxEmptyString) == "eti")
                    parseXml_EtiKeypad (*child);
                if (child->GetAttribute("type", wxEmptyString) == "cv")
                    parseXml_CvKeypad (*child);
                if (child->GetAttribute("type", wxEmptyString) == "bit")
                {
                    for (int pad=0; pad<MAX_BITKEYPADS; pad++)
                    {
                        padLetter.Printf("%c", pad+97);
                        padNumber.Printf("%c", pad+49);
                        if (child->GetAttribute("pad", wxEmptyString) == padLetter || child->GetAttribute("pad", wxEmptyString) == padNumber)
                        {
                            computerConfiguration.bitKeypadConfiguration[pad].number = child->GetAttribute("pad", wxEmptyString);
                            computerConfiguration.bitKeypadConfiguration[pad].number = EMMA_CAPITALIZE(computerConfiguration.bitKeypadConfiguration[pad].number);
                            if (parseXml_Number(*child, "keys") == 10)
                                computerConfiguration.numberOfPadKeys = 10;
                            parseXml_BitKeypad (pad, *child);
                        }
                   }
                }
            break;

            case TAG_BITKEYPAD:
                for (int pad=0; pad<MAX_BITKEYPADS; pad++)
                {
                    padLetter.Printf("%c", pad+97);
                    padNumber.Printf("%c", pad+49);
                    if (child->GetAttribute("pad", wxEmptyString) == padLetter || child->GetAttribute("pad", wxEmptyString) == padNumber)
                    {
                        computerConfiguration.bitKeypadConfiguration[pad].number = child->GetAttribute("pad", wxEmptyString);
                        computerConfiguration.bitKeypadConfiguration[pad].number = EMMA_CAPITALIZE(computerConfiguration.bitKeypadConfiguration[pad].number);
                        if (parseXml_Number(*child, "keys") == 10)
                            computerConfiguration.numberOfPadKeys = 10;
                        parseXml_BitKeypad (pad, *child);
                    }
               }
            break;

            case TAG_CVKEYPAD:
                parseXml_CvKeypad (*child);
            break;

            case TAG_VT:
                computerConfiguration.videoTerminalConfiguration.linkEndpoint = child->GetAttribute("link", wxEmptyString);
                if (child->GetAttribute("type", wxEmptyString) == "vt100")
                    computerConfiguration.videoTerminalConfiguration.type = VT100;
                if (child->GetAttribute("type", wxEmptyString) == "vt52")
                {
                    computerConfiguration.videoTerminalConfiguration.type = VT52;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomFileName = "vt52.a.bin";
                }
                if (child->GetAttribute("type", wxEmptyString) == "external")
                {
                    computerConfiguration.videoTerminalConfiguration.external = true;
                    computerConfiguration.videoTerminalConfiguration.type = VTNONE;
                }
                if (child->GetAttribute("type", wxEmptyString) == "loop_back")
                {
                    computerConfiguration.videoTerminalConfiguration.loop_back = true;
                    computerConfiguration.videoTerminalConfiguration.type = VTNONE;
                }
                if (child->GetAttribute("connection", wxEmptyString) == "serial")
                {
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_UART_16450] = true;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_UART_1854] = true;
                    parseXml_SerialVt (*child);
                }
                if (child->GetAttribute("connection", wxEmptyString) == "scn2671")
                {
                    computerConfiguration.videoTerminalConfiguration.scn2671_defined = true;
                    parseXml_Scn2671Vt (*child);
                }
                if (child->GetAttribute("connection", wxEmptyString) == "uart1854")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].uart1854_defined = true;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_UART_16450] = true;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_UART_1854] = true;
                    parseXml_UartVt (*child, false);
                }
                if (child->GetAttribute("connection", wxEmptyString) == "uart16450")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].uart16450_defined = true;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_UART_16450] = true;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_UART_1854] = true;
                    parseXml_UartVt (*child, true);
                }
            break;

            case TAG_PRINTER:
                if (child->HasAttribute("connection"))
                {
                    if (child->GetAttribute("connection", wxEmptyString) == "cdp1851")
                    {
                        parseXml_Cdp1851_Printer (*child);
                    }
                }
                else
                {
                    if (child->GetAttribute("type", wxEmptyString) == "")
                    {
                        computerConfiguration.basicPrinterConfiguration.defined = true;
                        parseXml_Printer (*child, PRINTER_BASIC);
                    }
                    if (child->GetAttribute("type", wxEmptyString) == "q")
                    {
                        computerConfiguration.qSerialPrinterConfiguration.defined = true;
                        parseXml_Printer (*child, PRINTER_SERIAL_Q);
                    }
                    if (child->GetAttribute("type", wxEmptyString) == "centronics")
                    {
                        computerConfiguration.centronicsPrinterConfiguration.defined = true;
                        parseXml_Printer (*child, PRINTER_CENTRONICS);
                    }
                    if (child->GetAttribute("type", wxEmptyString) == "parallel")
                    {
                        computerConfiguration.parallelPrinterConfiguration.defined = true;
                        parseXml_Printer (*child, PRINTER_PARALLEL);
                    }
                    if (child->GetAttribute("type", wxEmptyString) == "serial")
                    {
                        computerConfiguration.serialPrinterConfiguration.defined = true;
                        parseXml_Printer (*child, PRINTER_SERIAL);
                    }
                    if (child->GetAttribute("type", wxEmptyString) == "thermal")
                    {
                        computerConfiguration.thermalPrinterConfiguration.defined = true;
                        parseXml_Printer (*child, COMXTHPRINTER);
                    }
                }
            break;

            case TAG_CASSETTE:
                if (child->GetAttribute("type", wxEmptyString) == "cv")
                {
                    if (child->GetAttribute("decks", wxEmptyString) == "2")
                        computerConfiguration.hwTapeConfiguration.twoDecks = true;
                    computerConfiguration.hwTapeConfiguration.defined = true;
                    computerConfiguration.hwTapeConfiguration.format = TAPE_FORMAT_CV;
                    parseXml_HwCassette (*child);
                }
                else
                {
                    if (child->GetAttribute("type", wxEmptyString) == "fred")
                    {
                        if (child->GetAttribute("decks", wxEmptyString) == "2")
                            computerConfiguration.hwTapeConfiguration.twoDecks = true;
                        computerConfiguration.hwTapeConfiguration.defined = true;
                        computerConfiguration.hwTapeConfiguration.format = TAPE_FORMAT_AUTO;
                        parseXml_HwCassette (*child);
                    }
                    else
                    {
                        if (child->GetAttribute("decks", wxEmptyString) == "2")
                            computerConfiguration.swTapeConfiguration.twoDecks = true;
                        computerConfiguration.swTapeConfiguration.defined = true;
                        parseXml_SwCassette (*child);
                    }
                }
            break;

            case TAG_SOUND:
                if (child->GetAttribute("type", wxEmptyString) == "q")
                    parseXml_QSound (*child);
                if (child->GetAttribute("type", wxEmptyString) == "studio")
                    parseXml_StudioSound (*child);
                if (child->GetAttribute("type", wxEmptyString) == "bit")
                    parseXml_OutBitSound (*child);
                if (child->GetAttribute("type", wxEmptyString) == "coin")
                    parseXml_CoinSound (*child);
                if (child->GetAttribute("type", wxEmptyString) == "input")
                    parseXml_InputSound (*child);
                if (child->GetAttribute("type", wxEmptyString) == "cdp1863" || child->GetAttribute("type", wxEmptyString) == "1863")
                    parseXml_Cdp1863Sound (*child);
                if (child->GetAttribute("type", wxEmptyString) == "8912")
                    parseXml_AY_3_8912Sound (*child);
                if (child->GetAttribute("type", wxEmptyString) == "vp550")
                    computerConfiguration.soundConfiguration.type = SOUND_SUPER_VP550;
                if (child->GetAttribute("type", wxEmptyString) == "vp551")
                    computerConfiguration.soundConfiguration.type = SOUND_SUPER_VP551;
                if (child->GetAttribute("stereo", wxEmptyString) == "on")
                    computerConfiguration.soundConfiguration.stereo = 2;
            break;

            case TAG_XMODEM:
                computerConfiguration.videoTerminalConfiguration.xModem_defined = true;
                parseXml_Xmodem (*child);
            break;

            case TAG_HEXMODEM:
                computerConfiguration.videoTerminalConfiguration.hexModem_cdp18s020 = (child->GetAttribute("type", wxEmptyString) == "cdp18S020");
                computerConfiguration.videoTerminalConfiguration.hexModem_defined = true;
                parseXml_Xmodem (*child);
            break;

            case TAG_EFBUTTONS:
                parseXml_EfButtons (*child);
            break;

            case TAG_DIP:
                parseXml_Dip (*child);
            break;

            case TAG_IOGROUP:
                parseXml_IoGroup (*child);
            break;
          
            case TAG_FLIPFLOP:
                parseXml_Flipflop (*child);
            break;

            case TAG_RTC:
                if (child->GetAttribute("type", wxEmptyString) == "cdp1879")
                    parseXml_RtcCdp1879 (*child);
                if (child->GetAttribute("type", wxEmptyString) == "m48t58")
                    parseXml_RtcM48T58 (*child);
                if (child->GetAttribute("type", wxEmptyString) == "ds12887")
                    parseXml_RtcDS12887 (*child);
                if (child->GetAttribute("type", wxEmptyString) == "mm58174")
                    parseXml_RtcMM58174 (*child);
            break;

            case TAG_USB:
                if (child->GetAttribute("type", wxEmptyString) == "superboard")
                    parseXml_UsbSuperBoard (*child);
            break;

            case TAG_KEYFILE:
                parseXml_KeyFile (*child);
            break;
                
            case TAG_SPLASH:
                parseXml_Splash (*child);
            break;
                
            case TAG_VIDEODUMP:
                parseXml_VideoDump (*child);
            break;
                
            case TAG_MEMACCESS:
                parseXml_MemAccess (*child);
            break;
                
            case TAG_GUI:
                parseXml_Gui (*child);
            break;
                
            case TAG_DIAG:
                parseXml_Diag (*child);
            break;
                
            case TAG_BATCHWAV:
                parseXml_BatchWav (*child);
            break;
        
            case TAG_DEBUGGER:
                parseXml_Debugger (*child);
            break;
                                
            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
       
        child = child->GetNext();
    }
    
    if (warningText_ != "")
        wxMessageBox(warningText_, "Warning list xml parser", wxICON_EXCLAMATION);

    applySuiteMachineOverrides(currentMachine(), computerConfiguration);
    
    for (std::vector<AssemblerConfiguration>::iterator assemblerInfo = computerConfiguration.assemblerConfiguration.begin (); assemblerInfo != computerConfiguration.assemblerConfiguration.end (); ++assemblerInfo)
    {
        if (!assemblerInfo->directoryName_defined)
            assemblerInfo->directoryName = computerConfiguration.mainDir_;
        if (!assemblerInfo->fileName_defined)
            assemblerInfo->fileName = "";
    }
    
    if (computerConfiguration.mainFrontPanelConfiguration.dataSwitchButtons == computerConfiguration.mainFrontPanelConfiguration.dataPushButtons)
    {
        computerConfiguration.mainFrontPanelConfiguration.dataSwitchButtons = false;
        computerConfiguration.mainFrontPanelConfiguration.dataPushButtons = true;
    }

    int numberOfFrontPanels_ = 0;
    
    wxPoint position, lastPosition = wxPoint(mainWindowX_, mainWindowY_+windowInfo.mainwY+windowInfo.yBorder);
    wxSize lastSize = computerConfiguration.frontPanelConfiguration[PANEL_MAIN].size;
    for (std::vector<FrontPanelConfiguration>::iterator frontPanel = computerConfiguration.frontPanelConfiguration.begin (); frontPanel != computerConfiguration.frontPanelConfiguration.end (); ++frontPanel)
    {
        switch (frontPanel->posType)
        {
            case POS_TYPE_GRID:
                position.x = lastPosition.x + lastSize.x * frontPanel->defaultPos.x;
                if (frontPanel->defaultPos.x > 0)
                    position.x += computerConfiguration.mainFrontPanelConfiguration.xBorder;
                position.y = lastPosition.y + lastSize.y * frontPanel->defaultPos.y;
                if (frontPanel->defaultPos.y > 0)
                    position.y += computerConfiguration.mainFrontPanelConfiguration.yBorder;
            break;

            case POS_TYPE_REAL:
                position = frontPanel->defaultPos;
            break;

            default: // POS_TYPE_RELATIVE:
                position.x = mainWindowX_ + frontPanel->defaultPos.x;
                position.y = mainWindowY_+windowInfo.mainwY+windowInfo.yBorder + frontPanel->defaultPos.y;
            break;

        }
        frontPanel->defaultPos.x = position.x;
        frontPanel->defaultPos.y = position.y;
        
        lastSize = frontPanel->size;
        lastPosition = position;
        numberOfFrontPanels_++;
    }
    
    if (!mode_.gui || !currentMachine()->isPrimary())
        return;

    position = XRCCTRL(*this, "VideoTraceWindow", wxTextCtrl)->GetPosition();
    XRCCTRL(*this, "VideoTraceWindow", wxTextCtrl)->SetPosition(wxPoint(videoConfigWidth_, position.y));

    position = XRCCTRL(*this, "OtherTraceWindow", wxTextCtrl)->GetPosition();
    XRCCTRL(*this, "OtherTraceWindow", wxTextCtrl)->SetPosition(wxPoint(otherConfigWidth_, position.y));
}

void XmlParser::parseXml_System(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "name",
        "config",
        "cpu",
        "clock",
        "boot",
        "f12",
        "init",
        "monitor",
        "dirname",
        "dma",
        "dma_in",
        "int",
        "statusbar",
        "comment",
        "wait",
        "autorun",
        "undefined"
    };

    enum
    {
        TAG_NAME,
        TAG_CONFIG,
        TAG_CPU,
        TAG_CLOCK,
        TAG_BOOT,
        TAG_F12,
        TAG_INIT,
        TAG_MONITOR,
        TAG_DIRNAME,
        TAG_DMA,
        TAG_DMA_IN,
        TAG_INT,
        TAG_STATUSBAR,
        TAG_COMMENT,
        TAG_WAIT,
        TAG_AUTORUN,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    computerConfiguration.dmaConfiguration.startOnFirstQ = false;
    computerConfiguration.dmaConfiguration.startOnFirstOut = 0;
    computerInfo.name = "";
    computerInfo.configuration = "";
    computerConfiguration.monitorConfiguration.ef = init_EfFlag();
    computerConfiguration.monitorConfiguration.ioGroupVector.clear();
    computerConfiguration.statusBarType = STATUSBAR_NONE;
    computerConfiguration.vis1870Configuration.statusBarLedOut = -1;

    wxString guiName;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_NAME:
                computerInfo.name = xmlTextToNative(child->GetNodeContent());
            break;

            case TAG_CONFIG:
                computerInfo.configuration = xmlTextToNative(child->GetNodeContent());
            break;
                
            case TAG_CPU:
                setCpuType(child->GetNodeContent());
            break;

            case TAG_CLOCK:
                computerConfiguration.clock_ = getDoubleString(child->GetNodeContent(), childName, 500, "500");
            break;
                
            case TAG_BOOT:
                computerConfiguration.autoBootConfiguration.defined = true;
                if (child->GetAttribute("start", wxEmptyString) == "no")
                 computerConfiguration.autoBootConfiguration.defined = false;
                if (child->GetAttribute("dma", wxEmptyString) == "out")
                    computerConfiguration.autoBootConfiguration.dmaOutOnBoot = true;
                if (child->GetAttribute("dma", wxEmptyString) == "zero")
                    computerConfiguration.autoBootConfiguration.dmaOutOnBootIfMem0is0 = true;

                computerConfiguration.autoBootConfiguration.address = getHexDec(child->GetNodeContent());
            break;
                
            case TAG_F12:
                if (child->GetNodeContent() == "stop")
                    computerConfiguration.f12reset = false;
            break;
                
            case TAG_INIT:
                if (child->GetAttribute("ef", wxEmptyString) == "1")
                    computerConfiguration.defaultEfConfiguration.ef1 = (int)parseXml_Number(*child);
                if (child->GetAttribute("ef", wxEmptyString) == "2")
                    computerConfiguration.defaultEfConfiguration.ef2 = (int)parseXml_Number(*child);
                if (child->GetAttribute("ef", wxEmptyString) == "3")
                    computerConfiguration.defaultEfConfiguration.ef3 = (int)parseXml_Number(*child);
                if (child->GetAttribute("ef", wxEmptyString) == "4")
                    computerConfiguration.defaultEfConfiguration.ef4 = (int)parseXml_Number(*child);
            break;

            case TAG_MONITOR:
                computerConfiguration.monitorConfiguration.defined = true;
                computerConfiguration.monitorConfiguration.ef = parseXml_EfFlag(*child, NANO_MONITOR_EF);
            break;

            case TAG_DIRNAME:
                computerConfiguration.mainComputerFolder_ = child->GetNodeContent();
                computerConfiguration.mainDir_ = dataDir_ + computerConfiguration.mainComputerFolder_;
                if (computerConfiguration.mainDir_.Right(1) != pathSeparator_)
                    computerConfiguration.mainDir_ += pathSeparator_;
            break;
                
            case TAG_DMA:
                computerConfiguration.dmaConfiguration.defined = true;
                if (child->GetAttribute("out", wxEmptyString) == "q")
                    computerConfiguration.dmaConfiguration.startOnFirstQ = true;
                else
                    computerConfiguration.dmaConfiguration.startOnFirstOut = (int)parseXml_Number(*child, "out");
                computerConfiguration.dmaConfiguration.cycleValue = (int)parseXml_Number(*child);
            break;

            case TAG_DMA_IN:
                if (child->GetNodeContent() == "reset")
                    computerConfiguration.dmaInReset_defined = true;
            break;

            case TAG_INT:
                computerConfiguration.interruptConfiguration.defined = true;
                computerConfiguration.interruptConfiguration.cycleValue = (int)parseXml_Number(*child);
            break;

            case TAG_WAIT:
                computerConfiguration.waitOnStartup = (child->GetNodeContent() == "on");
            break;

            case TAG_AUTORUN:
            {
                int seconds = (int)parseXml_Number(*child);
                if (seconds < 0)
                    seconds = 0;
                computerConfiguration.autoRunSeconds = seconds;
            }
            break;

            case TAG_STATUSBAR:
                if (child->GetNodeContent() == "comx")
                    computerConfiguration.statusBarType = STATUSBAR_COMX;
                if (child->GetNodeContent() == "diag")
                    computerConfiguration.statusBarType = STATUSBAR_DIAG;
                if (child->GetNodeContent() == "cidelsa")
                {
                    computerConfiguration.statusBarType = STATUSBAR_CIDELSA;
                    if (child->HasAttribute("out"))
                        computerConfiguration.vis1870Configuration.statusBarLedOut = (int)parseXml_Number(*child, "out");
                }
                if (child->GetNodeContent() == "vip2")
                    computerConfiguration.statusBarType = STATUSBAR_VIP2;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    if (mode_.gui && currentMachine()->isPrimary())
    {
        if (computerInfo.configuration == "")
            guiName = computerInfo.name;
        else
            guiName = computerInfo.configuration;
        guiName.Replace("&","&&");

        XRCCTRL(*this,"ConfigTextXml", wxStaticText)->SetLabel(guiName);
    }
}

void XmlParser::parseXml_ModKeys(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "mac",
        "windows",
        "linux",
        "reset",
        "stop",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_MAC,
        TAG_WINDOWS,
        TAG_LINUX,
        TAG_RESET,
        TAG_STOP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt, keyNumber;
    wxString keyConfiguration;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_MAC:
                computerConfiguration.modKeyConfiguration.macModifier = getModifier(child->GetNodeContent());
            break;
                
            case TAG_WINDOWS:
                computerConfiguration.modKeyConfiguration.windowsModifier = getModifier(child->GetNodeContent());
            break;
                
            case TAG_LINUX:
                computerConfiguration.modKeyConfiguration.linuxModifier = getModifier(child->GetNodeContent());
            break;
                
            case TAG_RESET:
                keyConfiguration = child->GetNodeContent();
                while (keyConfiguration != "")
                {
                    keyNumber = (int)getNextHexDec(&keyConfiguration);
                    if (keyNumber != 0)
                        computerConfiguration.modKeyConfiguration.resetKey.push_back(keyNumber);
                }
            break;

            case TAG_STOP:
                keyConfiguration = child->GetNodeContent();
                while (keyConfiguration != "")
                {
                    keyNumber = (int)getNextHexDec(&keyConfiguration);
                    if (keyNumber != 0)
                        computerConfiguration.modKeyConfiguration.stopKey.push_back(keyNumber);
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

int XmlParser::getModifier(wxString modText)
{
    wxString modKeyList[]=
    {
        "shift",
        "control",
        "alt",
        "cmd",
        "caps",
        "undefined"
    };

    int modKeyValueList[]=
    {
        wxMOD_SHIFT,
        wxMOD_CONTROL,
        wxMOD_ALT,
        wxMOD_CMD,
        WXK_CAPITAL,
        0
    };

    int textKeyInt = 0;
    
    while (modKeyList[textKeyInt] != "undefined")
    {
        if (modText == modKeyList[textKeyInt])
            return modKeyValueList[textKeyInt];
        textKeyInt++;
    }
    return 0;
}

void XmlParser::parseXml_Basic(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "pload",
        "id",
        "defus",
        "eop",
        "string",
        "array",
        "eod",
        "ram",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_PLOAD,
        TAG_ID,
        TAG_DEFUS,
        TAG_EOP,
        TAG_STRING,
        TAG_ARRAY,
        TAG_EOD,
        TAG_RAM,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString ploadUpper;

    computerConfiguration.basicConfiguration.defus.defined = false;
    computerConfiguration.basicConfiguration.eop.defined = false;
    computerConfiguration.basicConfiguration.string.defined = false;
    computerConfiguration.basicConfiguration.array.defined = false;
    computerConfiguration.basicConfiguration.eod.defined = false;
    computerConfiguration.basicConfiguration.ramAddress.defined = false;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
      
            case TAG_PLOAD:
                computerInfo.ploadExtension = child->GetNodeContent();
                ploadUpper = computerInfo.ploadExtension;
                ploadUpper.MakeUpper();
                for (int i=0; i<4; i++)
                {
                    if (i < (int)ploadUpper.Len())
                        computerConfiguration.basicConfiguration.pLoadSaveName[i] = ploadUpper.GetChar(i);
                    else
                        computerConfiguration.basicConfiguration.pLoadSaveName[i] = ' ';
                }
            break;

            case TAG_ID:
                ploadUpper = child->GetNodeContent();
                ploadUpper.MakeUpper();
                for (int i=0; i<4; i++)
                {
                    if (i < (int)ploadUpper.Len())
                        computerConfiguration.basicConfiguration.pLoadSaveName[i] = ploadUpper.GetChar(i);
                    else
                        computerConfiguration.basicConfiguration.pLoadSaveName[i] = ' ';
                }
            break;

            case TAG_DEFUS:
                computerConfiguration.basicConfiguration.defus.defined = true;
                computerConfiguration.basicConfiguration.defus.value = (int)parseXml_Number(*child);
            break;

            case TAG_EOP:
                computerConfiguration.basicConfiguration.eop.defined = true;
                computerConfiguration.basicConfiguration.eop.value = (int)parseXml_Number(*child);
            break;

            case TAG_STRING:
                computerConfiguration.basicConfiguration.string.defined = true;
                computerConfiguration.basicConfiguration.string.value = (int)parseXml_Number(*child);
            break;

            case TAG_ARRAY:
                computerConfiguration.basicConfiguration.array.defined = true;
                computerConfiguration.basicConfiguration.array.value = (int)parseXml_Number(*child);
            break;

            case TAG_EOD:
                computerConfiguration.basicConfiguration.eod.defined = true;
                computerConfiguration.basicConfiguration.eod.value = (int)parseXml_Number(*child);
            break;

            case TAG_RAM:
                computerConfiguration.basicConfiguration.ramAddress.defined = true;
                computerConfiguration.basicConfiguration.ramAddress.value = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Locations(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "key_input",
        "write_address",
        "read_address",
        "in_release",
        "code_start",
        "code_start_high",
        "code_start_low",
        "code_end_high",
        "code_end_low",
        "reg_end",
        "reset_state",
        "ut_state",
        "basic_state",
        "basic_state_cw",
        "run_state",
        "start_thermal",
        "stop_thermal",
        "start_fm_basic",
        "stop_fm_basic",
        "stop_cas",
        "stop_cas_micro",
        "start_cas_save",
        "start_cas_load",
        "start_cas_dload",
        "set_dos_filename",
        "batch_start_save",
        "batch_end_save",
        "start_xmodem_save",
        "start_xmodem_load",
        "start_ymodem_save",
        "start_hexmodem_save",
        "start_hexmodem_load",
        "start_binmodem_save",
        "start_binmodem_load",
        "stop_modem",
        "correct_caps",
        "elfosboot",
        "start_chip8",
        "cv_tape_play",
        "cv_tape_ff",
        "cv_tape_rec",
        "fred_tape_rec",
        "check_sw",
        "st2_buildin_game",
        "vic_buildin_game",
        "vis_buildin_game",
        "set_pseudo_am4kbas2020",
        "set_pseudo_am4kbas1978",
        "start_net",
        "stop_net",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_KEYINPUT,
        TAG_WRITE_ADDRESS,
        TAG_READ_ADDRESS,
        TAG_IN_RELEASE,
        TAG_CODE_START,
        TAG_CODE_START_HIGH,
        TAG_CODE_START_LOW,
        TAG_CODE_END_HIGH,
        TAG_CODE_END_LOW,
        TAG_REG_END,
        TAG_RESET_STATE,
        TAG_UT_STATE,
        TAG_BASIC_STATE,
        TAG_BASIC_STATE_CW,
        TAG_RUN_STATE,
        TAG_START_THERMAL,
        TAG_STOP_THERMAL,
        TAG_START_FM_BASIC,
        TAG_STOP_FM_BASIC,
        TAG_STOP_CAS,
        TAG_STOP_CAS_MICRO,
        TAG_START_CAS_SAVE,
        TAG_START_CAS_LOAD,
        TAG_START_CAS_DLOAD,
        TAG_SET_DOS_FILENAME,
        TAG_BATCH_START_SAVE,
        TAG_BATCH_END_SAVE,
        TAG_START_XMODEM_SAVE,
        TAG_START_XMODEM_LOAD,
        TAG_START_YMODEM_SAVE,
        TAG_START_HEXMODEM_SAVE,
        TAG_START_HEXMODEM_LOAD,
        TAG_START_BINMODEM_SAVE,
        TAG_START_BINMODEM_LOAD,
        TAG_STOP_MODEM,
        TAG_CORRECT_CAPS,
        TAG_ELFOS_BOOT,
        TAG_START_CHIP8,
        TAG_CV_TAPE_PLAY,
        TAG_CV_TAPE_FF,
        TAG_CV_TAPE_REC,
        TAG_FRED_TAPE_REC,
        TAG_CHECK_SW,
        TAG_STUDIO_BUILD_IN_GAME,
        TAG_VICTORY_BUILD_IN_GAME,
        TAG_VISICOM_BUILD_IN_GAME,
        TAG_SET_PSEUDO_AM4KBAS2020,
        TAG_SET_PSEUDO_AM4KBAS1978,
        TAG_START_NET,
        TAG_STOP_NET,
        TAG_COMMENT,
        TAG_UNDEFINED,
    };
    
    int tagTypeInt;
    wxString addressLocationConfiguration, addressValues;
    Word address;
    LocationInfo newInfo;
    CheckAddressInfo newAddressInfo;
    CheckRegInfo newRegInfo;
    char newtrigger;
    WriteAddress writeAddress;
    ReadAddress readAddress;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
      
            case TAG_KEYINPUT:
                addressLocationConfiguration = child->GetNodeContent();
                while (addressLocationConfiguration != "")
                {
                    address = getNextHexDec(&addressLocationConfiguration);
                    if (address != 0)
                        computerConfiguration.addressLocationConfiguration.keyInputAddress.push_back(address);
                }
            break;

            case TAG_WRITE_ADDRESS:
                writeAddress.address = (Word)getHexDec(child->GetNodeContent());
                writeAddress.value = (int)parseXml_Number(*child, "value");
                
                if (child->GetAttribute("function", wxEmptyString) == "debug")
                    writeAddress.function = WRITE_ADDRESS_DEBUG;

                computerConfiguration.addressLocationConfiguration.writeAddress.push_back(writeAddress);
            break;
               
            case TAG_READ_ADDRESS:
                readAddress.address = (Word)getHexDec(child->GetNodeContent());
                
                if (child->GetAttribute("function", wxEmptyString) == "debug")
                    readAddress.function = READ_ADDRESS_DEBUG;

                computerConfiguration.addressLocationConfiguration.readAddress.push_back(readAddress);
            break;

            case TAG_IN_RELEASE:
                addressLocationConfiguration = child->GetNodeContent();
                while (addressLocationConfiguration != "")
                {
                    address = getNextHexDec(&addressLocationConfiguration);
                    if (address != 0)
                        computerConfiguration.addressLocationConfiguration.inReleaseAddress.push_back(address);
                }
            break;

            case TAG_CODE_START:
                computerConfiguration.addressLocationConfiguration.code_start = (int)getHexDec(child->GetNodeContent());
            break;
                
            case TAG_CODE_START_HIGH:
                computerConfiguration.addressLocationConfiguration.code_start_high = (int)getHexDec(child->GetNodeContent());
            break;
                
            case TAG_CODE_START_LOW:
                computerConfiguration.addressLocationConfiguration.code_start_low = (int)getHexDec(child->GetNodeContent());
            break;

            case TAG_CODE_END_HIGH:
                computerConfiguration.addressLocationConfiguration.code_end_high = (int)getHexDec(child->GetNodeContent());
            break;
                
            case TAG_CODE_END_LOW:
                computerConfiguration.addressLocationConfiguration.code_end_low = (int)getHexDec(child->GetNodeContent());
            break;
                
            case TAG_REG_END:
                computerConfiguration.addressLocationConfiguration.reg_end = (int)getHexDec(child->GetNodeContent());
                computerConfiguration.addressLocationConfiguration.reg_end_adjust = 0;
                if (child->HasAttribute("adjust"))
                    computerConfiguration.addressLocationConfiguration.reg_end_adjust = (int)parseXml_Number(*child, "adjust");
            break;

            case TAG_RESET_STATE:
            case TAG_UT_STATE:
            case TAG_BASIC_STATE:
            case TAG_BASIC_STATE_CW:
            case TAG_RUN_STATE:
            case TAG_START_THERMAL:
            case TAG_STOP_THERMAL:
            case TAG_START_FM_BASIC:
            case TAG_STOP_FM_BASIC:
            case TAG_STOP_CAS:
            case TAG_STOP_CAS_MICRO:
            case TAG_START_CAS_SAVE:
            case TAG_START_CAS_LOAD:
            case TAG_START_CAS_DLOAD:
            case TAG_SET_DOS_FILENAME:
            case TAG_BATCH_START_SAVE:
            case TAG_BATCH_END_SAVE:
            case TAG_START_XMODEM_SAVE:
            case TAG_START_XMODEM_LOAD:
            case TAG_START_YMODEM_SAVE:
            case TAG_START_HEXMODEM_SAVE:
            case TAG_START_HEXMODEM_LOAD:
            case TAG_START_BINMODEM_SAVE:
            case TAG_START_BINMODEM_LOAD:
            case TAG_STOP_MODEM:
            case TAG_CORRECT_CAPS:
            case TAG_CV_TAPE_PLAY:
            case TAG_CV_TAPE_FF:
            case TAG_CV_TAPE_REC:
            case TAG_FRED_TAPE_REC:
            case TAG_ELFOS_BOOT:
            case TAG_START_CHIP8:
            case TAG_CHECK_SW:
            case TAG_STUDIO_BUILD_IN_GAME:
            case TAG_VICTORY_BUILD_IN_GAME:
            case TAG_VISICOM_BUILD_IN_GAME:
            case TAG_SET_PSEUDO_AM4KBAS2020:
            case TAG_SET_PSEUDO_AM4KBAS1978:
            case TAG_START_NET:
            case TAG_STOP_NET:
                newInfo.type = tagTypeInt-TAG_RESET_STATE;

                newInfo.additionalAddress = getHexDec(child->GetAttribute("info", wxEmptyString));

                if (child->HasAttribute("address"))
                {
                    addressLocationConfiguration = child->GetAttribute("address", wxEmptyString);
                    addressValues = child->GetAttribute("value", wxEmptyString);
                    while (addressLocationConfiguration != "")
                    {
                        newAddressInfo.checkAddress = getNextHexDec(&addressLocationConfiguration);
                        newAddressInfo.checkValue = getNextHexDec(&addressValues);

                        if (newAddressInfo.checkAddress != 0)
                            newInfo.checkAddressInfo.push_back(newAddressInfo);
                    }
                }

                if (child->HasAttribute("reg"))
                {
                    addressLocationConfiguration = child->GetAttribute("reg", wxEmptyString);
                    addressValues = child->GetAttribute("value", wxEmptyString);
                    while (addressLocationConfiguration != "")
                    {
                        newRegInfo.checkReg = getNextHexDec(&addressLocationConfiguration);
                        newRegInfo.checkValue = getNextHexDec(&addressValues);

                        if (newRegInfo.checkReg != 0)
                            newInfo.checkRegInfo.push_back(newRegInfo);
                    }
                }

                if (child->HasAttribute("command"))
                {
                    switch (tagTypeInt)
                    {
                        case TAG_RESET_STATE:
                            computerConfiguration.stateCommand_[RESETSTATE] = child->GetAttribute("command", wxEmptyString);
                        break;
                        case TAG_UT_STATE:
                            computerConfiguration.stateCommand_[UTSTATE] = child->GetAttribute("command", wxEmptyString);
                        break;
                        case TAG_BASIC_STATE:
                            computerConfiguration.stateCommand_[BASICSTATE] = child->GetAttribute("command", wxEmptyString);
                        break;
                        case TAG_BASIC_STATE_CW:
                            computerConfiguration.stateCommand_[BASICSTATECW] = child->GetAttribute("command", wxEmptyString);
                        break;
                    }
                }

                newtrigger = computerConfiguration.addressLocationConfiguration.locationInfo.size();

                computerConfiguration.addressLocationConfiguration.locationInfo.push_back(newInfo);

                addressLocationConfiguration = child->GetNodeContent();
                while (addressLocationConfiguration != "")
                {
                    address = getNextHexDec(&addressLocationConfiguration);
                    if (address != 0)
                    {
//#if defined (__linux__)
//                        if (computerConfiguration.locationTriggerConfiguration[address].index[0] == 0xff)
//#else
                        if (computerConfiguration.locationTriggerConfiguration[address].index[0] == -1)
//#endif
                            computerConfiguration.locationTriggerConfiguration[address].index[0] = newtrigger;
                        else
                            computerConfiguration.locationTriggerConfiguration[address].index.push_back(newtrigger);
                    }
                }
                
                newInfo.checkAddressInfo.clear();
                newInfo.checkRegInfo.clear();
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Bootstrap(wxXmlNode &node)
{
    int number;
    
    wxString tagList[]=
    {
        "address",
        "in",
        "out",
        "q",
        "io",
        "run",
        "timer",
        "read",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_ADDRESS,
        TAG_IN,
        TAG_OUT,
        TAG_Q,
        TAG_IO,
        TAG_RUN,
        TAG_TIMER,
        TAG_READ,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.bootstrapConfiguration.ioGroupVector.clear();
    computerConfiguration.bootstrapConfiguration.defined = true;
    computerConfiguration.bootstrapConfiguration.output = init_IoPort();
    computerConfiguration.bootstrapConfiguration.input = init_IoPort();
    computerConfiguration.bootstrapConfiguration.type = BOOTSTRAPREAD;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_ADDRESS:
                computerConfiguration.bootstrapConfiguration.address = getHexDec(child->GetNodeContent());
            break;

            case TAG_OUT:
                computerConfiguration.bootstrapConfiguration.type = BOOTSTRAPOUT;
                computerConfiguration.bootstrapConfiguration.output =  parseXml_IoPort(*child);
            break;
          
            case TAG_Q:
                computerConfiguration.bootstrapConfiguration.type = BOOTSTRAPQ;
            break;

            case TAG_IN:
                computerConfiguration.bootstrapConfiguration.type = BOOTSTRAPIN;
                computerConfiguration.bootstrapConfiguration.input = parseXml_IoPort(*child);
            break;
 
            case TAG_IO:
                number = (int)parseXml_Number(*child);
                    computerConfiguration.bootstrapConfiguration.type = BOOTSTRAPIO;
                computerConfiguration.bootstrapConfiguration.input = parseXml_IoPort(*child);
                computerConfiguration.bootstrapConfiguration.output = parseXml_IoPort(*child);
            break;

            case TAG_RUN:
                computerConfiguration.bootstrapConfiguration.type = BOOTSTRAPRUN;
            break;

            case TAG_TIMER:
                if (child->GetAttribute("type", wxEmptyString) == "onin")
                    computerConfiguration.bootstrapConfiguration.type = BOOTSTRAPTIMER_ONIN;
                else
                    computerConfiguration.bootstrapConfiguration.type = BOOTSTRAPTIMER;
                computerConfiguration.bootstrapConfiguration.timer = (int)parseXml_Number(*child);
            break;

            case TAG_READ:
                computerConfiguration.bootstrapConfiguration.type = BOOTSTRAPREAD;
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.bootstrapConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.bootstrapConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_IdeDisk(wxXmlNode &node)
{
    computerConfiguration.ideConfiguration.defined = true;
    computerConfiguration.fdcType_ = FDCTYPE_TU58_IDE;

    wxString tagList[]=
    {
        "filename",
        "dirname",
        "out",
        "in",
        "int",
        "tracks",
        "heads",
        "sectors",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_OUT,
        TAG_IN,
        TAG_INTERRUPT,
        TAG_TRACKS,
        TAG_HEADS,
        TAG_SECTORS,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt, driveNumber=0;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.ideConfiguration.ioGroupVector.clear();
    computerConfiguration.ideConfiguration.tracks = 2048;
    computerConfiguration.ideConfiguration.heads = 16;
    computerConfiguration.ideConfiguration.sectors = 64;
    
    computerConfiguration.ideConfiguration.status = init_IoPort();
    computerConfiguration.ideConfiguration.input = init_IoPort();
    computerConfiguration.ideConfiguration.selectOutput = init_IoPort();
    computerConfiguration.ideConfiguration.writeOutput = init_IoPort();

    computerConfiguration.ideConfiguration.picInterrupt = 0;
    
    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_FILENAME:
                driveNumber = (int)parseXml_Number(*child, "drive");
                floppy_[FDCTYPE_TU58_IDE][driveNumber] = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                driveNumber = (int)parseXml_Number(*child, "drive");
                floppyDir_[FDCTYPE_TU58_IDE][driveNumber] = dataDir_ + child->GetNodeContent();
                if (floppyDir_[FDCTYPE_TU58_IDE][driveNumber].Right(1) != pathSeparator_)
                    floppyDir_[FDCTYPE_TU58_IDE][driveNumber] += pathSeparator_;
            break;

            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "status")
                    computerConfiguration.ideConfiguration.status = parseXml_IoPort(*child, IDE_READ_STATUS_IN);
                if (child->GetAttribute("type", wxEmptyString) == "read")
                    computerConfiguration.ideConfiguration.input = parseXml_IoPort(*child, IDE_READ_PORT_IN);
            break;

           case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "select")
                    computerConfiguration.ideConfiguration.selectOutput = parseXml_IoPort(*child, IDE_SELECT_PORT_OUT);
                if (child->GetAttribute("type", wxEmptyString) == "write")
                    computerConfiguration.ideConfiguration.writeOutput = parseXml_IoPort(*child, IDE_WRITE_PORT_OUT);
            break;
                
            case TAG_INTERRUPT:
                computerConfiguration.ideConfiguration.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_TRACKS:
                computerConfiguration.ideConfiguration.tracks = (int)parseXml_Number(*child);
            break;

            case TAG_HEADS:
                computerConfiguration.ideConfiguration.heads = (int)parseXml_Number(*child);
            break;

            case TAG_SECTORS:
                computerConfiguration.ideConfiguration.sectors = (int)parseXml_Number(*child);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.ideConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.ideConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_FdcDisk(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "out",
        "in",
        "ef",
        "sides",
        "tracks",
        "sectors",
        "sectorlength",
        "maxfmtcount",
        "iogroup",
        "filename",
        "dirname",
        "clearaddress",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_SIDES,
        TAG_TRACKS,
        TAG_SECTORS,
        TAG_SECTOR_LENGTH,
        TAG_MAX_FMT_COUNT,
        TAG_IOGROUP,
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_CLEAR_ADDRESS,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt, diskNumber;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.fdcConfiguration.ioGroupVector.clear();
    computerConfiguration.fdcConfiguration.clearAddress = -1;
    computerConfiguration.fdcConfiguration.readInput = init_IoPort();
    computerConfiguration.fdcConfiguration.intrqInput = init_IoPort();
    computerConfiguration.fdcConfiguration.selectOutput = init_IoPort();
    computerConfiguration.fdcConfiguration.writeOutput = init_IoPort();
    computerConfiguration.fdcConfiguration.ef = init_EfFlag();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "read")
                    computerConfiguration.fdcConfiguration.readInput = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "intrq")
                    computerConfiguration.fdcConfiguration.intrqInput = parseXml_IoPort(*child);
            break;
                
            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "select")
                    computerConfiguration.fdcConfiguration.selectOutput = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "write")
                    computerConfiguration.fdcConfiguration.writeOutput = parseXml_IoPort(*child);
            break;
                
            case TAG_EF:
                    computerConfiguration.fdcConfiguration.ef = parseXml_EfFlag(*child);
            break;
                
            case TAG_SIDES:
                computerConfiguration.fdcConfiguration.heads = (int)parseXml_Number(*child);
            break;

            case TAG_TRACKS:
                computerConfiguration.fdcConfiguration.tracks = (int)parseXml_Number(*child);;
            break;

            case TAG_SECTORS:
                computerConfiguration.fdcConfiguration.sectors = (int)parseXml_Number(*child);
            break;

            case TAG_SECTOR_LENGTH:
                computerConfiguration.fdcConfiguration.sectorLength = (int)parseXml_Number(*child);
            break;

            case TAG_MAX_FMT_COUNT:
                computerConfiguration.fdcConfiguration.maxFmtCount = (int)parseXml_Number(*child);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.fdcConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.fdcConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_FILENAME:
                diskNumber = (int)parseXml_Number(*child, "disk");
                floppy_[FDCTYPE_17XX][diskNumber] = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                diskNumber = (int)parseXml_Number(*child, "disk");
                floppyDir_[FDCTYPE_17XX][diskNumber] = dataDir_ + child->GetNodeContent();
                if (floppyDir_[FDCTYPE_17XX][diskNumber].Right(1) != pathSeparator_)
                    floppyDir_[FDCTYPE_17XX][diskNumber] += pathSeparator_;
            break;
                
            case TAG_CLEAR_ADDRESS:
                computerConfiguration.fdcConfiguration.clearAddress = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Upd765(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "out",
        "in",
        "ef",
        "iogroup",
        "filename",
        "dirname",
        "hdname",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_IOGROUP,
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_HDNAME,
        TAG_COMMENT,
        TAG_UNDEFINED
    };

    int tagTypeInt, diskNumber;
    
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.fdcType_ = FDCTYPE_UPD765;
    computerConfiguration.upd765Configuration.ioGroupVector.clear();
    computerConfiguration.upd765Configuration.defined = true;
    computerConfiguration.upd765Configuration.readStatus = init_IoPort();
    computerConfiguration.upd765Configuration.readCommand = init_IoPort();
    computerConfiguration.upd765Configuration.dmaControl = init_IoPort();
    computerConfiguration.upd765Configuration.dmaCount = init_IoPort();
    computerConfiguration.upd765Configuration.writeCommand = init_IoPort();
    computerConfiguration.upd765Configuration.efInterrupt = EfFlag();
    
    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "status")
                    computerConfiguration.upd765Configuration.readStatus = parseXml_IoPort(*child, UPD765_READ_STATUS_IN);
                if (child->GetAttribute("type", wxEmptyString) == "command")
                    computerConfiguration.upd765Configuration.readCommand = parseXml_IoPort(*child, UPD765_READ_COMMAND_IN);
            break;
                
            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "control")
                    computerConfiguration.upd765Configuration.dmaControl = parseXml_IoPort(*child, UPD765_DMA_CONTROL_OUT);
                if (child->GetAttribute("type", wxEmptyString) == "count")
                    computerConfiguration.upd765Configuration.dmaCount = parseXml_IoPort(*child, UPD765_DMA_COUNT_OUT);
                if (child->GetAttribute("type", wxEmptyString) == "command")
                    computerConfiguration.upd765Configuration.writeCommand = parseXml_IoPort(*child, UPD765_WRITE_COMMAND_OUT);
            break;
                
            case TAG_EF:
                computerConfiguration.upd765Configuration.efInterrupt  = parseXml_EfFlag(*child, UPD765_EF);
            break;
                
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.upd765Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.upd765Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_FILENAME:
                diskNumber = (int)parseXml_Number(*child, "disk");
                floppy_[FDCTYPE_UPD765][diskNumber] = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                diskNumber = (int)parseXml_Number(*child, "disk");
                floppyDir_[FDCTYPE_UPD765][diskNumber] = dataDir_ + child->GetNodeContent();
                if (floppyDir_[FDCTYPE_UPD765][diskNumber].Right(1) != pathSeparator_)
                    floppyDir_[FDCTYPE_UPD765][diskNumber] += pathSeparator_;
            break;

            case TAG_HDNAME:
                diskNumber = (int)parseXml_Number(*child, "disk");
                floppyDirSwitched_[FDCTYPE_UPD765][diskNumber] = computerConfiguration.mainDir_ + child->GetNodeContent();
                if (floppyDirSwitched_[FDCTYPE_UPD765][diskNumber].Right(1) != pathSeparator_)
                    floppyDirSwitched_[FDCTYPE_UPD765][diskNumber] += pathSeparator_;
                if (child->GetAttribute("default", wxEmptyString) == "yes")
                    directoryMode_[FDCTYPE_UPD765][diskNumber] = true;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Tu58Disk(wxXmlNode &node)
{
    computerConfiguration.tu58Configuration.defined = true;
    computerConfiguration.fdcType_ = FDCTYPE_TU58_IDE;

    wxString tagList[]=
    {
        "filename",
        "dirname",
        "blocks",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_BLOCKS,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt, diskNumber = 0;
    
    for (int drive=0; drive<2; drive++)
        computerConfiguration.tu58Configuration.numberOfBlocks[drive] = 0;
    
    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_FILENAME:
                diskNumber = (int)parseXml_Number(*child, "disk");
                floppy_[FDCTYPE_TU58_IDE][diskNumber+2] = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                diskNumber = (int)parseXml_Number(*child, "disk");
                floppyDir_[FDCTYPE_TU58_IDE][diskNumber+2] = dataDir_ + child->GetNodeContent();
                if (floppyDir_[FDCTYPE_TU58_IDE][diskNumber+2].Right(1) != pathSeparator_)
                    floppyDir_[FDCTYPE_TU58_IDE][diskNumber+2] += pathSeparator_;
            break;

            case TAG_BLOCKS:
                diskNumber = (int)parseXml_Number(*child, "disk");
                computerConfiguration.tu58Configuration.numberOfBlocks[diskNumber] = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Ps2Keyboard(wxXmlNode &node)
{
    computerConfiguration.keyLatchConfiguration[0].defined = false;
    computerConfiguration.matrixKeyboardConfiguration.defined = false;
    computerConfiguration.cdp1871Configuration.defined = false;
    computerConfiguration.asciiKeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.defined = true;
    computerConfiguration.gpioPs2KeyboardConfiguration.defined = false;

    wxString tagList[]=
    {
        "out",
        "in",
        "ef",
        "caps",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_CAPS,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.ps2KeyboardConfiguration.ioGroupVector.clear();
    computerConfiguration.ps2KeyboardConfiguration.input = init_IoPort();
    computerConfiguration.ps2KeyboardConfiguration.output = init_IoPort();
    computerConfiguration.ps2KeyboardConfiguration.ef = init_EfFlag();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                computerConfiguration.ps2KeyboardConfiguration.input = parseXml_IoPort(*child, PS2_KEYBOARD_IN);
            break;
                
            case TAG_OUT:
                computerConfiguration.ps2KeyboardConfiguration.output = parseXml_IoPort(*child, PS2_KEYBOARD_OUT);
            break;
                
            case TAG_EF:
                computerConfiguration.ps2KeyboardConfiguration.ef = parseXml_EfFlag(*child, PS2_KEYBOARD_EF);
            break;
 
            case TAG_CAPS:
                computerConfiguration.forceUpperCase = true;
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.ps2KeyboardConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.ps2KeyboardConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Gpio(wxXmlNode &node)
{
    computerConfiguration.keyLatchConfiguration[0].defined = false;
    computerConfiguration.matrixKeyboardConfiguration.defined = false;
    computerConfiguration.cdp1871Configuration.defined = false;
    computerConfiguration.asciiKeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.defined = false;
    computerConfiguration.gpioPs2KeyboardConfiguration.defined = true;

    wxString tagList[]=
    {
        "out",
        "in",
        "ef",
        "keydef",
        "caps",
        "frequency",
        "jp4",
        "startup",
        "int",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_KEYDEF,
        TAG_CAPS,
        TAG_FREQ,
        TAG_JP4,
        TAG_STARTUP,
        TAG_INTERRUPT,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup, keyText;
    size_t ioGroupNumber = 0, textEfKeyInt;

    computerConfiguration.gpioPs2KeyboardConfiguration.ioGroupVector.clear();
    computerConfiguration.gpioPs2KeyboardConfiguration.input = init_IoPort();
    computerConfiguration.gpioPs2KeyboardConfiguration.output = init_IoPort();
    computerConfiguration.gpioPs2KeyboardConfiguration.ef = init_EfFlag();
    
    computerConfiguration.gpioPs2KeyboardConfiguration.picInterrupt = 0;
    computerConfiguration.gpioPs2KeyboardConfiguration.beepFrequency = 250;   // default, overridden by <frequency>

    for (int i=0; i<LAST_MATRIX_TEXT_KEY; i++)
        computerConfiguration.gpioPs2KeyboardConfiguration.textKey[i] = -1;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                computerConfiguration.gpioPs2KeyboardConfiguration.input = parseXml_IoPort(*child, PS2_GPIO_READ_DATA_IN);
            break;
                                
            case TAG_OUT:
                computerConfiguration.gpioPs2KeyboardConfiguration.output = parseXml_IoPort(*child, PS2_GPIO_WRITE_CONTROL_OUT);
            break;

            case TAG_EF:
                computerConfiguration.gpioPs2KeyboardConfiguration.ef = parseXml_EfFlag(*child, PS2_GPIO_EF);
            break;
 
            case TAG_JP4:
                computerConfiguration.gpioPs2KeyboardConfiguration.jp4 = true;
            break;

            case TAG_STARTUP:
                computerConfiguration.gpioPs2KeyboardConfiguration.startupString = child->GetNodeContent();
            break;

            case TAG_INTERRUPT:
                computerConfiguration.gpioPs2KeyboardConfiguration.interrupt = true;
                computerConfiguration.gpioPs2KeyboardConfiguration.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_CAPS:
                computerConfiguration.forceUpperCase = true;
            break;

            case TAG_FREQ:
                computerConfiguration.gpioPs2KeyboardConfiguration.beepFrequency = (int)parseXml_Number(*child);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.gpioPs2KeyboardConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.gpioPs2KeyboardConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_KEYDEF:
                if (child->GetAttribute("type", wxEmptyString) == "text")
                {
                    keyText = child->GetNodeContent();
                    textEfKeyInt = 0;
                    while (textKeyList[textEfKeyInt] != "undefined")
                    {
                        if (keyText == textKeyList[textEfKeyInt])
                        {
                            if (!child->HasAttribute("os"))
                                computerConfiguration.gpioPs2KeyboardConfiguration.textKey[textEfKeyInt] = (int)parseXml_Number(*child, "value");
#ifdef __WXMAC__
                            if (child->GetAttribute("os", wxEmptyString) == "mac")
                                computerConfiguration.gpioPs2KeyboardConfiguration.textKey[textEfKeyInt] = (int)parseXml_Number(*child, "value");
#endif
#ifdef __WXMSW__
                            if (child->GetAttribute("os", wxEmptyString) == "windows")
                                computerConfiguration.gpioPs2KeyboardConfiguration.textKey[textEfKeyInt] = (int)parseXml_Number(*child, "value");
#endif
#ifdef __linux__
                            if (child->GetAttribute("os", wxEmptyString) == "linux")
                                computerConfiguration.gpioPs2KeyboardConfiguration.textKey[textEfKeyInt] = (int)parseXml_Number(*child, "value");
#endif
                        }
                        textEfKeyInt++;
                    }
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_AsciiKeyboard(wxXmlNode &node)
{
    computerConfiguration.keyLatchConfiguration[0].defined = false;
    computerConfiguration.matrixKeyboardConfiguration.defined = false;
    computerConfiguration.cdp1871Configuration.defined = false;
    computerConfiguration.asciiKeyboardConfiguration.defined = true;
    computerConfiguration.ps2KeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.interrupt = false;
    computerConfiguration.gpioPs2KeyboardConfiguration.defined = false;

    wxString tagList[]=
    {
        "in",
        "ef",
        "caps",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IN,
        TAG_EF,
        TAG_CAPS,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.asciiKeyboardConfiguration.ioGroupVector.clear();
    computerConfiguration.asciiKeyboardConfiguration.input = init_IoPort();
    computerConfiguration.asciiKeyboardConfiguration.ef = init_EfFlag();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                computerConfiguration.asciiKeyboardConfiguration.input = parseXml_IoPort(*child, ASCII_KEYBOARD_IN);
            break;
                
            case TAG_EF:
                computerConfiguration.asciiKeyboardConfiguration.ef = parseXml_EfFlag(*child, ASCII_KEYBOARD_EF);
            break;
                
            case TAG_CAPS:
                computerConfiguration.forceUpperCase = true;
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.asciiKeyboardConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.asciiKeyboardConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_1871Keyboard(wxXmlNode &node)
{
    computerConfiguration.keyLatchConfiguration[0].defined = false;
    computerConfiguration.matrixKeyboardConfiguration.defined = false;
    computerConfiguration.cdp1871Configuration.defined = true;
    computerConfiguration.asciiKeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.interrupt = false;
    computerConfiguration.gpioPs2KeyboardConfiguration.defined = false;

    wxString tagList[]=
    {
        "in",
        "ef",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IN,
        TAG_EF,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };

    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.cdp1871Configuration.ioGroupVector.clear();
    computerConfiguration.cdp1871Configuration.input = init_IoPort();
    computerConfiguration.cdp1871Configuration.repeatEf = init_EfFlag();
    computerConfiguration.cdp1871Configuration.ef = init_EfFlag();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                computerConfiguration.cdp1871Configuration.input = parseXml_IoPort(*child, CDP1871_IN);
            break;
                
            case TAG_EF:
                if (child->GetAttribute("type", wxEmptyString) == "rpt")
                    computerConfiguration.cdp1871Configuration.repeatEf = parseXml_EfFlag(*child, CDP1871_REPEAT_EF);
                if (child->GetAttribute("type", wxEmptyString) == "data" || child->GetAttribute("type", wxEmptyString) == "ready" )
                    computerConfiguration.cdp1871Configuration.ef = parseXml_EfFlag(*child, CDP1871_EF);
            break;
                
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.cdp1871Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.cdp1871Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_LatchKeyboard(wxXmlNode &node)
{
    computerConfiguration.keyLatchConfiguration[0].defined = true;
    computerConfiguration.matrixKeyboardConfiguration.defined = false;
    computerConfiguration.cdp1871Configuration.defined = false;
    computerConfiguration.asciiKeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.interrupt = false;
    computerConfiguration.gpioPs2KeyboardConfiguration.defined = false;

    wxString tagList[]=
    {
        "out",
        "ef",
        "keydef",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_EF,
        TAG_KEYDEF,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED,
    };

    int tagTypeInt, keyValue;
    wxString keyText, iogroup;
    size_t ioGroupNumber = 0;
    
    for (int i=0; i<512; i++)
    {
        computerConfiguration.keyLatchConfiguration[0].pc[i] = -1;
        computerConfiguration.keyLatchConfiguration[0].pcShift[i] = -1;
        computerConfiguration.keyLatchConfiguration[0].pcForceShift[i] = -1;
        computerConfiguration.keyLatchConfiguration[0].pcForceNoShift[i] = -1;
    }
    
    computerConfiguration.keyLatchConfiguration[0].ioGroupVector.clear();
    computerConfiguration.keyLatchConfiguration[0].ef = init_EfFlag();
    computerConfiguration.keyLatchConfiguration[0].output = init_IoPort();
    computerConfiguration.keyLatchConfiguration[0].altRight = -1;
    computerConfiguration.keyLatchConfiguration[0].altLeft = -1;
    computerConfiguration.keyLatchConfiguration[0].ctrlRight = -1;
    computerConfiguration.keyLatchConfiguration[0].ctrlLeft = -1;
    computerConfiguration.keyLatchConfiguration[0].shift = -1;
    computerConfiguration.keyLatchConfiguration[0].switchAltCtrl = -1;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                computerConfiguration.keyLatchConfiguration[0].output = parseXml_IoPort(*child, LATCH_KEYBOARD_OUT);
            break;
                
            case TAG_EF:
                computerConfiguration.keyLatchConfiguration[0].ef = parseXml_EfFlag(*child, LATCH_KEYBOARD_EF);
            break;
                
            case TAG_KEYDEF:
                if (child->GetAttribute("type", wxEmptyString) == "")
                {
                    keyValue = (int)parseXml_Number(*child)&0x1ff;
                    if (keyValue != 0)
                    {
                        if (child->HasAttribute("out"))
                            computerConfiguration.keyLatchConfiguration[0].pc[keyValue] = (int)parseXml_Number(*child, "out");
                    }
                    if (child->HasAttribute("map"))
                    {
                        computerConfiguration.keyLatchConfiguration[0].pcMap[(int)parseXml_Number(*child, "map")] = (int)parseXml_Number(*child)&0x1ff;
                    }
                }
                
                if (child->GetAttribute("type", wxEmptyString) == "text")
                {
                    keyText = child->GetNodeContent();
                    if (keyText == "alt_right")
                        computerConfiguration.keyLatchConfiguration[0].altRight = (int)parseXml_Number(*child, "out");
                    if (keyText == "alt_left")
                        computerConfiguration.keyLatchConfiguration[0].altLeft = (int)parseXml_Number(*child, "out");
                    if (keyText == "ctrl_right")
                        computerConfiguration.keyLatchConfiguration[0].ctrlRight = (int)parseXml_Number(*child, "out");
                    if (keyText == "ctrl_left")
                        computerConfiguration.keyLatchConfiguration[0].ctrlLeft = (int)parseXml_Number(*child, "out");
                    if (keyText == "shift")
                        computerConfiguration.keyLatchConfiguration[0].shift = (int)parseXml_Number(*child, "out");
                    if (keyText == "switch")
                        computerConfiguration.keyLatchConfiguration[0].switchAltCtrl = (int)parseXml_Number(*child, "out");
                    if (keyText == "caps")
                        computerConfiguration.keyLatchConfiguration[0].caps = (int)parseXml_Number(*child, "out");
                }

                if (child->GetAttribute("type", wxEmptyString) == "force")
                {
                    keyValue = (int)parseXml_Number(*child)&0x1ff;
                    if (keyValue != 0)
                        if (child->HasAttribute("out"))
                            computerConfiguration.keyLatchConfiguration[0].pcForceShift[keyValue] = (int)parseXml_Number(*child, "out");
                }

                if (child->GetAttribute("type", wxEmptyString) == "force_noshift")
                {
                    keyValue = (int)parseXml_Number(*child)&0x1ff;
                    if (keyValue != 0)
                        if (child->HasAttribute("out"))
                            computerConfiguration.keyLatchConfiguration[0].pcForceNoShift[keyValue] = (int)parseXml_Number(*child, "out");
                }

                if (child->GetAttribute("type", wxEmptyString) == "shift")
                {
                    keyValue = (int)parseXml_Number(*child)&0x1ff;
                    if (keyValue != 0)
                        if (child->HasAttribute("out"))
                            computerConfiguration.keyLatchConfiguration[0].pcShift[keyValue] = (int)parseXml_Number(*child, "out");
                    if (child->HasAttribute("map"))
                    {
                        computerConfiguration.keyLatchConfiguration[0].pcMapShift[(int)parseXml_Number(*child, "map")] = (int)parseXml_Number(*child)&0x1ff;
                    }
                }
            break;

/*            case TAG_KEYDEFSHIFT:
                keyValue = (int)parseXml_Number(*child)&0x1ff;
                if (keyValue != 0)
                    computerConfiguration.keyLatchConfiguration[0].pcShift[keyValue] = (int)parseXml_Number(*child, "out");
            break;*/

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.keyLatchConfiguration[0].ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.keyLatchConfiguration[0].ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_MatrixKeyboard(wxXmlNode &node)
{
    computerConfiguration.keyLatchConfiguration[0].defined = false;
    computerConfiguration.matrixKeyboardConfiguration.defined = true;
    computerConfiguration.cdp1871Configuration.defined = false;
    computerConfiguration.asciiKeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.defined = false;
    computerConfiguration.ps2KeyboardConfiguration.interrupt = false;
    computerConfiguration.gpioPs2KeyboardConfiguration.defined = false;

    computerConfiguration.matrixKeyboardConfiguration.keyPressed = 0xff;

    wxString tagList[]=
    {
        "in",
        "out",
        "keydef",
        "keydeftext",
        "ef1",
        "ef2",
        "ef3",
        "ef4",
        "int",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IN,
        TAG_OUT,
        TAG_KEYDEF,
        TAG_KEYDEFTEXT,
        TAG_EF1,
        TAG_EF2,
        TAG_EF3,
        TAG_EF4,
        TAG_INT,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };

    wxString efKeyList[]=
    {
        "ctrl",
        "shift",
        "caps",
        "esc",
        "undefined"
    };

    int tagTypeInt, keyValue, textEfKeyInt;
    wxString keyText, iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.matrixKeyboardConfiguration.ioGroupVector.clear();
    for (int i=0; i<255; i++)
    {
        computerConfiguration.matrixKeyboardConfiguration.keyValue[i] = -1;
        computerConfiguration.matrixKeyboardConfiguration.bitValue[i] = 0;
        computerConfiguration.matrixKeyboardConfiguration.shiftValue[i] = 1;
        computerConfiguration.matrixKeyboardConfiguration.ctrlValue[i] = 1;
    }
    for (int i=0; i<LAST_MATRIX_EF_KEY; i++)
    {
        computerConfiguration.matrixKeyboardConfiguration.efKey[i] = 0;
        computerConfiguration.matrixKeyboardConfiguration.efKeyRev[i] = false;
    }
    for (int i=0; i<LAST_MATRIX_TEXT_KEY; i++)
    {
        computerConfiguration.matrixKeyboardConfiguration.textKey[i].keyValue = 0;
        computerConfiguration.matrixKeyboardConfiguration.textKey[i].bitMaskPressed = 0;
        computerConfiguration.matrixKeyboardConfiguration.textKey[i].bitMaskNotPressed = 0xff;
        computerConfiguration.matrixKeyboardConfiguration.textKey[i].ctrlValue = 1;
        computerConfiguration.matrixKeyboardConfiguration.textKey[i].shiftValue = 1;
    }
    
    computerConfiguration.matrixKeyboardConfiguration.useAddress = false;
    computerConfiguration.matrixKeyboardConfiguration.addressIndexed = false;
    computerConfiguration.matrixKeyboardConfiguration.picInterrupt = -1;
    

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                computerConfiguration.matrixKeyboardConfiguration.input = parseXml_IoPort(*child, MATRIX_KEYBOARD_IN);
                
                // Explicit addressmask: the read address selects the matrix data
                // (PTC-701 style, e.g. scan buffer 0x3F20-0x3F27). Without an
                // addressmask the keyboard uses the latched row from the output
                // port (VP3000 / Macbug style); addressMask stays at the
                // parseXml_IoPort default of 0xffff so in() indexes keyValue_
                // with the full row value.
                if (child->HasAttribute("addressmask") && computerConfiguration.matrixKeyboardConfiguration.input.addressMode)
                    computerConfiguration.matrixKeyboardConfiguration.addressIndexed = true;

                if (child->GetAttribute("useaddress", wxEmptyString) == "yes")
                    computerConfiguration.matrixKeyboardConfiguration.useAddress = true;

                if (child->GetAttribute("pol", wxEmptyString) == "rev")
                    computerConfiguration.matrixKeyboardConfiguration.keyPressed = 0;
            break;
            
            case TAG_OUT:
                
                computerConfiguration.matrixKeyboardConfiguration.output = parseXml_IoPort(*child, MATRIX_KEYBOARD_OUT);
            break;

            case TAG_KEYDEF:
                if (child->GetAttribute("type", wxEmptyString) == "")
                {
                    keyValue = (int)parseXml_Number(*child)&0xff;
                    computerConfiguration.matrixKeyboardConfiguration.keyValue[keyValue] = (int)parseXml_Number(*child, "address");
                    if (child->HasAttribute("bit"))
                        computerConfiguration.matrixKeyboardConfiguration.bitValue[keyValue] = 1 << (int)parseXml_Number(*child, "bit");
                    if (child->HasAttribute("mask"))
                        computerConfiguration.matrixKeyboardConfiguration.bitValue[keyValue] = parseXml_Number(*child, "mask");
                }
                if (child->GetAttribute("type", wxEmptyString) == "shift")
                {
                    keyValue = (int)parseXml_Number(*child)&0xff;
                    computerConfiguration.matrixKeyboardConfiguration.keyValue[keyValue] = (int)parseXml_Number(*child, "address");
                    if (child->HasAttribute("bit"))
                        computerConfiguration.matrixKeyboardConfiguration.bitValue[keyValue] = 1 << (int)parseXml_Number(*child, "bit");
                    if (child->HasAttribute("mask"))
                        computerConfiguration.matrixKeyboardConfiguration.bitValue[keyValue] = parseXml_Number(*child, "mask");
                    computerConfiguration.matrixKeyboardConfiguration.shiftValue[keyValue] = 0;
                }
                if (child->GetAttribute("type", wxEmptyString) == "ctrl")
                {
                    keyValue = (int)parseXml_Number(*child)&0xff;
                    computerConfiguration.matrixKeyboardConfiguration.keyValue[keyValue] = (int)parseXml_Number(*child, "address");
                    if (child->HasAttribute("bit"))
                        computerConfiguration.matrixKeyboardConfiguration.bitValue[keyValue] = 1 << (int)parseXml_Number(*child, "bit");
                    if (child->HasAttribute("mask"))
                        computerConfiguration.matrixKeyboardConfiguration.bitValue[keyValue] = parseXml_Number(*child, "mask");
                    computerConfiguration.matrixKeyboardConfiguration.ctrlValue[keyValue] = 0;
                }
                if (child->GetAttribute("type", wxEmptyString) == "text" || child->GetAttribute("type", wxEmptyString) == "text_ctrl")
                {
                    keyText = child->GetNodeContent();
                    textEfKeyInt = 0;
                    while (textKeyList[textEfKeyInt] != "undefined")
                    {
                        if (keyText == textKeyList[textEfKeyInt])
                        {
                            computerConfiguration.matrixKeyboardConfiguration.textKey[textEfKeyInt].keyValue = (int)parseXml_Number(*child, "address");
                            if (child->HasAttribute("bit"))
                                computerConfiguration.matrixKeyboardConfiguration.textKey[textEfKeyInt].bitMaskPressed = 1 << (int)parseXml_Number(*child, "bit");
                            if (child->HasAttribute("mask"))
                                computerConfiguration.matrixKeyboardConfiguration.textKey[textEfKeyInt].bitMaskPressed = parseXml_Number(*child, "mask");
                            computerConfiguration.matrixKeyboardConfiguration.textKey[textEfKeyInt].bitMaskNotPressed = computerConfiguration.matrixKeyboardConfiguration.textKey[textEfKeyInt].bitMaskPressed ^ 0xff;
                            if (child->GetAttribute("type", wxEmptyString) == "text_ctrl")
                                computerConfiguration.matrixKeyboardConfiguration.textKey[textEfKeyInt].ctrlValue = 0;
                       }
                        textEfKeyInt++;
                    }
                }
            break;
                
            case TAG_EF1:
            case TAG_EF2:
            case TAG_EF3:
            case TAG_EF4:
                keyText = child->GetNodeContent();
                textEfKeyInt = 0;
                while (efKeyList[textEfKeyInt] != "undefined")
                {
                    if (keyText == efKeyList[textEfKeyInt])
                    {
                        computerConfiguration.matrixKeyboardConfiguration.efKey[textEfKeyInt] = tagTypeInt-TAG_EF1+1;
                        if (child->GetAttribute("pol", wxEmptyString) == "rev")
                            computerConfiguration.matrixKeyboardConfiguration.efKeyRev[textEfKeyInt] = true;
                    }
                    textEfKeyInt++;
                }
            break;
                
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.matrixKeyboardConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.matrixKeyboardConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_INT:
                computerConfiguration.matrixKeyboardConfiguration.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_ElfKeypad(wxXmlNode &node)
{
    computerConfiguration.useHexKeyboard = true;
    computerConfiguration.hexDisplayConfiguration.defined = true;

    wxString tagList[]=
    {
        "in",
        "ef",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IN,
        TAG_EF,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.hexDisplayConfiguration.ioGroupVector.clear();
    computerConfiguration.hexDisplayConfiguration.ef = init_EfFlag();
    computerConfiguration.hexDisplayConfiguration.inEf = init_EfFlag();
    computerConfiguration.hexDisplayConfiguration.inEfElf = init_EfFlag();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                computerConfiguration.hexDisplayConfiguration.input = parseXml_IoPort(*child, HEX_KEY_IN);
            break;
                
            case TAG_EF:
                if (child->GetAttribute("type", wxEmptyString) == "data" || child->GetAttribute("type", wxEmptyString) == "ready" )
                    computerConfiguration.hexDisplayConfiguration.ef = parseXml_EfFlag(*child, HEX_KEY_EF);
                if (child->GetAttribute("type", wxEmptyString) == "in")
                    computerConfiguration.hexDisplayConfiguration.inEf = parseXml_EfFlag(*child);
                if (child->GetAttribute("type", wxEmptyString) == "in_elf")
                    computerConfiguration.hexDisplayConfiguration.inEfElf = parseXml_EfFlag(*child);
            break;
                                
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.hexDisplayConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.hexDisplayConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_BitKeypad(int padnumber, wxXmlNode &node)
{
    computerConfiguration.bitKeypadConfiguration[padnumber].defined = true;
    
    wxString tagList[]=
    {
        "in",
        "bit0",
        "bit1",
        "bit2",
        "bit3",
        "bit4",
        "bit5",
        "bit6",
        "bit7",
        "bit",
        "pressed",
        "repeat",
        "default",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IN,
        TAG_BIT0,
        TAG_BIT1,
        TAG_BIT2,
        TAG_BIT3,
        TAG_BIT4,
        TAG_BIT5,
        TAG_BIT6,
        TAG_BIT7,
        TAG_BIT,
        TAG_PRESSED,
        TAG_REPEAT,
        TAG_DEFAULT,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString bitNumber;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.bitKeypadConfiguration[padnumber].ioGroupVector.clear();
    computerConfiguration.bitKeypadConfiguration[padnumber].bitKeyPressed = 0;
    computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys = 0;
    computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys = 0;
    computerConfiguration.bitKeypadConfiguration[padnumber].repeat = true;
    computerConfiguration.bitKeypadConfiguration[padnumber].input = init_IoPort();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                computerConfiguration.bitKeypadConfiguration[padnumber].input = parseXml_IoPort(*child, BIT_KEYPAD_IN_0+padnumber);
            break;

            case TAG_BIT0:
            case TAG_BIT1:
            case TAG_BIT2:
            case TAG_BIT3:
            case TAG_BIT4:
            case TAG_BIT5:
            case TAG_BIT6:
            case TAG_BIT7:
                if (child->HasAttribute("ef"))
                {
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey.resize(computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys+1);
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].value = (int)parseXml_Number(*child);
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].ef = (int)parseXml_Number(*child, "ef");
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].mod = 0;
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].bitMaskPressed = 1 << (tagTypeInt - TAG_BIT0);
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].bitMaskReleased = computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].bitMaskPressed ^ 0xff;
                    computerConfiguration.bitKeypadEf[computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].ef] = true;
                    computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys++;
                }
                else if (child->HasAttribute("mod"))
                {
                    int modValue = 0;
                    wxString modStr = child->GetAttribute("mod", wxEmptyString);
                    if (modStr == "shift")
                        modValue = wxMOD_SHIFT;
                    else if (modStr == "ctrl" || modStr == "control")
#ifdef __WXMAC__
                        modValue = wxMOD_RAW_CONTROL;
#else
                        modValue = wxMOD_CONTROL;
#endif

                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey.resize(computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys+1);
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].value = (int)parseXml_Number(*child);
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].ef = 0;
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].mod = modValue;
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].bitMaskPressed = 1 << (tagTypeInt - TAG_BIT0);
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].bitMaskReleased = computerConfiguration.bitKeypadConfiguration[padnumber].bitModkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys].bitMaskPressed ^ 0xff;
                    computerConfiguration.bitKeypadConfiguration[padnumber].numberOfModKeys++;
                }
                else
                {
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitkey.resize(computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys+1);
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys].value = (int)parseXml_Number(*child);
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys].bitMaskPressed = 1 << (tagTypeInt - TAG_BIT0);
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys].bitMaskReleased = computerConfiguration.bitKeypadConfiguration[padnumber].bitkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys].bitMaskPressed ^ 0xff;
                    computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys++;
                }
            break;
                
            case TAG_BIT:
                computerConfiguration.bitKeypadConfiguration[padnumber].bitkey.resize(computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys+1);
                
                bitNumber = child->GetNodeContent();
                computerConfiguration.bitKeypadConfiguration[padnumber].bitkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys].value = (int)parseXml_Number(*child, "key");
                computerConfiguration.bitKeypadConfiguration[padnumber].bitkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys].bitMaskPressed = 0;
                
                while (bitNumber != "")
                    computerConfiguration.bitKeypadConfiguration[padnumber].bitkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys].bitMaskPressed |= (1 << (int)getNextHexDec(&bitNumber));
                    
                computerConfiguration.bitKeypadConfiguration[padnumber].bitkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys].bitMaskReleased = computerConfiguration.bitKeypadConfiguration[padnumber].bitkey[computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys].bitMaskPressed ^ 0xff;
                
                computerConfiguration.bitKeypadConfiguration[padnumber].numberOfKeys++;
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.bitKeypadConfiguration[padnumber].ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.bitKeypadConfiguration[padnumber].ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_PRESSED:
                computerConfiguration.bitKeypadConfiguration[padnumber].bitKeyPressed = (int)parseXml_Number(*child);
            break;

            case TAG_REPEAT:
                if (child->GetNodeContent() == "off")
                    computerConfiguration.bitKeypadConfiguration[padnumber].repeat = false;
            break;

            case TAG_DEFAULT:
                computerConfiguration.defaultKeyDefinition[0] = child->GetNodeContent();
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_CvKeypad(wxXmlNode &node)
{
    computerConfiguration.cvKeypadConfiguration.defined = true;
    
    wxString tagList[]=
    {
        "in",
        "ef",
        "pad",
        "keydef",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IN,
        TAG_EF,
        TAG_PAD,
        TAG_KEYDEF,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    wxString padModList[]=
    {
        "shift",
        "control",
        "alt",
        "cmd",
        "caps",
        "undefined"
    };

    int padModValueList[]=
    {
        wxMOD_SHIFT,
        wxMOD_CONTROL,
        wxMOD_ALT,
        wxMOD_CMD,
        WXK_CAPITAL,
        0
    };

    int padModIgnoreValueList[]=
    {
        WXK_SHIFT,
        WXK_CONTROL,
        WXK_ALT,
        WXK_COMMAND,
        WXK_CAPITAL,
        0
    };

    int tagTypeInt, keyValue, textEfKeyInt;
    wxString keyText, iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.cvKeypadConfiguration.ioGroupVector.clear();
    computerConfiguration.cvKeypadConfiguration.input = init_IoPort();
    computerConfiguration.cvKeypadConfiguration.ef = init_EfFlag();
    computerConfiguration.cvKeypadConfiguration.padMask = 0;
    computerConfiguration.cvKeypadConfiguration.modKey = 0;

    for (int i=0; i<255; i++)
        computerConfiguration.cvKeypadConfiguration.keydef[i] = -1;
    
    for (int i=0; i<LAST_MATRIX_TEXT_KEY; i++)
        computerConfiguration.cvKeypadConfiguration.textKey[i] = -1;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                computerConfiguration.cvKeypadConfiguration.input = parseXml_IoPort(*child, CV_KEYPAD_READ_DATA_IN);
            break;

            case TAG_EF:
                computerConfiguration.cvKeypadConfiguration.ef = parseXml_EfFlag(*child, CV_KEYPAD_DATA_READY_EF);
            break;

            case TAG_KEYDEF:
                if (child->GetAttribute("type", wxEmptyString) == "")
                {
                    keyValue = (int)parseXml_Number(*child)&0xff;
                    computerConfiguration.cvKeypadConfiguration.keydef[keyValue] = (int)parseXml_Number(*child, "value");
                }
                if (child->GetAttribute("type", wxEmptyString) == "text")
                {
                    keyText = child->GetNodeContent();
                    textEfKeyInt = 0;
                    while (textKeyList[textEfKeyInt] != "undefined")
                    {
                        if (keyText == textKeyList[textEfKeyInt])
                            computerConfiguration.cvKeypadConfiguration.textKey[textEfKeyInt] = (int)parseXml_Number(*child, "value");
                        textEfKeyInt++;
                    }
                }
            break;
                
            case TAG_PAD:
                computerConfiguration.cvKeypadConfiguration.padMask = (int)parseXml_Number(*child, "mask");
                keyText = child->GetNodeContent();
                textEfKeyInt = 0;
                while (padModList[textEfKeyInt] != "undefined")
                {
                    if (keyText == padModList[textEfKeyInt])
                    {
                        computerConfiguration.cvKeypadConfiguration.modKey = padModValueList[textEfKeyInt];
                        computerConfiguration.cvKeypadConfiguration.modKeyIgnore = padModIgnoreValueList[textEfKeyInt];
                    }
                    textEfKeyInt++;
                }
            break;
                
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.cvKeypadConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.cvKeypadConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_LatchKeypad(int pad, wxXmlNode &node)
{
    computerConfiguration.keyLatchConfiguration[pad].defined = true;

    wxString tagList[]=
    {
        "out",
        "ef",
        "keydef",
        "diagonal",
        "auto",
        "iogroup",
        "default",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_EF,
        TAG_KEYDEF,
        TAG_DIAGONAL,
        TAG_AUTO,
        TAG_IOGROUP,
        TAG_DEFAULT,
        TAG_COMMENT,
        TAG_UNDEFINED,
    };

    int tagTypeInt, keyValue;
    wxString keyText, iogroup;
    size_t ioGroupNumber = 0;
    DiagonalKeys diagonalKeys;

//    for (int i=0; i<16; i++)
//    {
//        computerConfiguration.keyLatchConfiguration[pad].pc[i] = i;
//    }
    for (int i=0; i<512; i++)
    {
        computerConfiguration.keyLatchConfiguration[pad].pc[i] = -1;
        computerConfiguration.keyLatchConfiguration[pad].pcShift[i] = -1;
        computerConfiguration.keyLatchConfiguration[pad].pcForceShift[i] = -1;
        computerConfiguration.keyLatchConfiguration[pad].pcForceNoShift[i] = -1;
        computerConfiguration.keyLatchConfiguration[pad].pcMapShift[i] = -1;
        computerConfiguration.keyLatchConfiguration[pad].pcMap[i] = -1;
    }
    
    computerConfiguration.keyLatchConfiguration[pad].ioGroupVector.clear();
    computerConfiguration.keyLatchConfiguration[pad].ef = init_EfFlag();
    computerConfiguration.keyLatchConfiguration[pad].output = init_IoPort();
    computerConfiguration.keyLatchConfiguration[pad].altRight = -1;
    computerConfiguration.keyLatchConfiguration[pad].altLeft = -1;
    computerConfiguration.keyLatchConfiguration[pad].ctrlRight = -1;
    computerConfiguration.keyLatchConfiguration[pad].ctrlLeft = -1;
    computerConfiguration.keyLatchConfiguration[pad].shift = -1;
    computerConfiguration.keyLatchConfiguration[pad].switchAltCtrl = -1;
    computerConfiguration.keyLatchConfiguration[pad].loadAutoConfig = false;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                computerConfiguration.keyLatchConfiguration[pad].output = parseXml_IoPort(*child, LATCH_KEYPAD_OUT1+pad-1);
                if (computerConfiguration.keyLatchConfiguration[1].output.portNumber[0] == computerConfiguration.keyLatchConfiguration[2].output.portNumber[0])
                {
                    computerConfiguration.ioMask[LATCH_KEYPAD_DOUBLE_OUT] = computerConfiguration.ioMask[LATCH_KEYPAD_OUT1+pad-1];
                    computerConfiguration.keyLatchConfiguration[1].output.ioDefinition = LATCH_KEYPAD_DOUBLE_OUT;
                    computerConfiguration.keyLatchConfiguration[2].output.ioDefinition = LATCH_KEYPAD_DOUBLE_OUT;

                }
                else
            break;
                
            case TAG_EF:
                computerConfiguration.keyLatchConfiguration[pad].ef = parseXml_EfFlag(*child, LATCH_KEYPAD_EF1+pad-1);
            break;
                
            case TAG_KEYDEF:
                if (child->GetAttribute("type", wxEmptyString) == "")
                {
                    keyValue = (int)parseXml_Number(*child)&0x1ff;
                    if (keyValue != 0)
                    {
                        if (child->HasAttribute("out"))
                            computerConfiguration.keyLatchConfiguration[pad].pc[keyValue] = (int)parseXml_Number(*child, "out");
                    }
                    if (child->HasAttribute("map"))
                    {
                        computerConfiguration.keyLatchConfiguration[pad].pcMap[(int)parseXml_Number(*child, "map")] = (int)parseXml_Number(*child)&0x1ff;
                    }
                }
                
                if (child->GetAttribute("type", wxEmptyString) == "text")
                {
                    keyText = child->GetNodeContent();
                    if (keyText == "alt_right")
                        computerConfiguration.keyLatchConfiguration[pad].altRight = (int)parseXml_Number(*child, "out");
                    if (keyText == "alt_left")
                        computerConfiguration.keyLatchConfiguration[pad].altLeft = (int)parseXml_Number(*child, "out");
                    if (keyText == "ctrl_right")
                        computerConfiguration.keyLatchConfiguration[pad].ctrlRight = (int)parseXml_Number(*child, "out");
                    if (keyText == "ctrl_left")
                        computerConfiguration.keyLatchConfiguration[pad].ctrlLeft = (int)parseXml_Number(*child, "out");
                    if (keyText == "shift")
                        computerConfiguration.keyLatchConfiguration[pad].shift = (int)parseXml_Number(*child, "out");
                    if (keyText == "switch")
                        computerConfiguration.keyLatchConfiguration[pad].switchAltCtrl = (int)parseXml_Number(*child, "out");
                    if (keyText == "caps")
                        computerConfiguration.keyLatchConfiguration[pad].caps = (int)parseXml_Number(*child, "out");
                }

                if (child->GetAttribute("type", wxEmptyString) == "file")
                {
                    computerConfiguration.keyPadDefinitionFile = child->GetNodeContent();
                }

                if (child->GetAttribute("type", wxEmptyString) == "force")
                {
                    keyValue = (int)parseXml_Number(*child)&0x1ff;
                    if (keyValue != 0)
                        if (child->HasAttribute("out"))
                            computerConfiguration.keyLatchConfiguration[pad].pcForceShift[keyValue] = (int)parseXml_Number(*child, "out");
                }

                if (child->GetAttribute("type", wxEmptyString) == "shift")
                {
                    keyValue = (int)parseXml_Number(*child)&0x1ff;
                    if (keyValue != 0)
                        if (child->HasAttribute("out"))
                            computerConfiguration.keyLatchConfiguration[pad].pcShift[keyValue] = (int)parseXml_Number(*child, "out");
                    if (child->HasAttribute("map"))
                    {
                        computerConfiguration.keyLatchConfiguration[pad].pcMapShift[(int)parseXml_Number(*child, "map")] = (int)parseXml_Number(*child)&0x1ff;
                    }
                }
            break;
                
            case TAG_DIAGONAL:
                diagonalKeys.mainKey = (int)parseXml_Number(*child);
                diagonalKeys.key1 = (int)parseXml_Number(*child, "key1");
                diagonalKeys.key2 = (int)parseXml_Number(*child, "key2");
                computerConfiguration.keyLatchConfiguration[pad].diagonalKeys.push_back(diagonalKeys);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.keyLatchConfiguration[pad].ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.keyLatchConfiguration[pad].ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_AUTO:
                if (child->GetNodeContent() == "on")
                    computerConfiguration.keyLatchConfiguration[pad].loadAutoConfig = true;
            break;
                
            case TAG_DEFAULT:
                if (pad == 2)
                    computerConfiguration.defaultKeyDefinition[1] = child->GetNodeContent();
                else
                    computerConfiguration.defaultKeyDefinition[0] = child->GetNodeContent();
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_FredKeypad(wxXmlNode &node)
{
    computerConfiguration.fredKeypadConfiguration.defined= true;
    computerConfiguration.defaultKeyDefinition[0] = "freddefault";

    wxString tagList[]=
    {
        "out",
        "in",
        "ef",
        "mode",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_MODE,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED,
    };

    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.fredKeypadConfiguration.ioGroupVector.clear();
    computerConfiguration.fredKeypadConfiguration.input_mode = 1;
    computerConfiguration.fredKeypadConfiguration.ef_mode = 1;
    computerConfiguration.fredKeypadConfiguration.coinArcadeControl = false;
    computerConfiguration.fredKeypadConfiguration.output = init_IoPort();
    computerConfiguration.fredKeypadConfiguration.inputKey = init_IoPort();
    computerConfiguration.fredKeypadConfiguration.inputKey.portNumber[0] = 0;
    computerConfiguration.fredKeypadConfiguration.inputCoin = init_IoPort();
    computerConfiguration.fredKeypadConfiguration.efKey = init_EfFlag();
    computerConfiguration.fredKeypadConfiguration.efKey.flagNumber = 1;
    computerConfiguration.fredKeypadConfiguration.efFireB = init_EfFlag();
    computerConfiguration.fredKeypadConfiguration.efCoin = init_EfFlag();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                computerConfiguration.fredKeypadConfiguration.output = parseXml_IoPort(*child, KEY_FRED_MODE_OUT);
            break;
                
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "key")
                {
                    computerConfiguration.fredKeypadConfiguration.inputKey = parseXml_IoPort(*child, KEY_TAPE_FRED_READ_DATA_IN);
                    if (child->HasAttribute("mode"))
                    {
                        computerConfiguration.fredKeypadConfiguration.input_mode = (int)parseXml_Number(*child, "mode");
                    }
                }
                if (child->GetAttribute("type", wxEmptyString) == "coin")
                {
                    computerConfiguration.fredKeypadConfiguration.coinArcadeControl = true;
                    computerConfiguration.fredKeypadConfiguration.inputCoin = parseXml_IoPort(*child, KEY_FRED_COIN_ARCADE_IN);
                }
            break;
                
            case TAG_EF:
                if (child->GetAttribute("type", wxEmptyString) == "key")
                {
                    computerConfiguration.fredKeypadConfiguration.efKey = parseXml_EfFlag(*child, KEY_TAPE_FRED_EF);
                    if (child->HasAttribute("mode"))
                    {
                        computerConfiguration.fredKeypadConfiguration.ef_mode = (int)parseXml_Number(*child, "mode");
                    }
                }
                if (child->GetAttribute("type", wxEmptyString) == "fireb")
                {
                    computerConfiguration.fredKeypadConfiguration.efFireB = parseXml_EfFlag(*child, KEY_FRED_COIN_ARCADE_EF);
                }
                if (child->GetAttribute("type", wxEmptyString) == "coin" || child->GetAttribute("type", wxEmptyString) == "error")
                {
                    computerConfiguration.fredKeypadConfiguration.efCoin = parseXml_EfFlag(*child, TAPE_ERROR_FRED_EF);
                }
            break;
                
            case TAG_MODE:
                if (child->GetNodeContent() == "hex")
                {
                    computerConfiguration.fredKeypadConfiguration.keypad_mode = FRED_HEX_MODE;
                }
                if (child->GetNodeContent() == "byte")
                {
                    computerConfiguration.fredKeypadConfiguration.keypad_mode = FRED_BYTE_MODE;
                }
                if (child->GetNodeContent() == "p-hex")
                {
                    computerConfiguration.fredKeypadConfiguration.keypad_mode = FRED_HEX_PULSE_MODE;
                }
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.fredKeypadConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.fredKeypadConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_EtiKeypad(wxXmlNode &node)
{
    computerConfiguration.etiKeypadConfiguration.defined= true;

    wxString tagList[]=
    {
        "out",
        "in",
        "ef",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED,
    };

    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.etiKeypadConfiguration.ioGroupVector.clear();
    computerConfiguration.etiKeypadConfiguration.output = init_IoPort();
    computerConfiguration.etiKeypadConfiguration.output.portNumber[0] = 2;
    computerConfiguration.etiKeypadConfiguration.input = init_IoPort();
    computerConfiguration.etiKeypadConfiguration.input.portNumber[0] = 2;
    computerConfiguration.etiKeypadConfiguration.ef = init_EfFlag();
    computerConfiguration.etiKeypadConfiguration.ef.flagNumber = 4;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                computerConfiguration.etiKeypadConfiguration.output  = parseXml_IoPort(*child, ETI_KEYPAD_OUT);
            break;
                
            case TAG_IN:
                computerConfiguration.etiKeypadConfiguration.input  = parseXml_IoPort(*child, ETI_KEYPAD_IN);
            break;
                
            case TAG_EF:
                computerConfiguration.etiKeypadConfiguration.ef  = parseXml_EfFlag(*child, ETI_KEYPAD_EF);
            break;
                
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.etiKeypadConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.etiKeypadConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_EfButtons(wxXmlNode &node)
{
    computerConfiguration.efButtonsConfiguration.defined = true;
    computerConfiguration.efButtonsConfiguration.keyPressed = 0;
    computerConfiguration.efButtonsConfiguration.multiMode = false;
    for (int i=1; i<5; i++)
    {
        computerConfiguration.efButtonsConfiguration.key[i].defined = false;
        computerConfiguration.efButtonsConfiguration.key[i].mod = false;
    }

    wxString tagList[]=
    {
        "ef1",
        "ef2",
        "ef3",
        "ef4",
        "keydef",
        "pressed",
        "multi",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_EF1,
        TAG_EF2,
        TAG_EF3,
        TAG_EF4,
        TAG_KEYDEF,
        TAG_PRESSED,
        TAG_MULTI,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString efString;
    int efNumber, efButtonNumber = 0;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_EF1:
            case TAG_EF2:
            case TAG_EF3:
            case TAG_EF4:
                if (child->GetAttribute("type", wxEmptyString) == "mod")
                {
                    computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].modString = child->GetNodeContent();
                    if (computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].modString == "alt")
                    {
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].defined = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].mod = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].value = wxMOD_ALT;
                    }
                    if (computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].modString == "control")
                    {
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].defined = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].mod = true;
#ifdef __WXMAC__
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].value = wxMOD_RAW_CONTROL;
#else
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].value = wxMOD_CONTROL;
#endif
                    }
                    if (computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].modString == "shift")
                    {
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].defined = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].mod = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].value = wxMOD_SHIFT;
                    }
                    if (computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].modString == "altgr")
                    {
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].defined = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].mod = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].value = wxMOD_ALTGR;
                    }
                    if (computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].modString == "meta")
                    {
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].defined = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].mod = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].value = wxMOD_META;
                    }
                    if (computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].modString == "command")
                    {
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].defined = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].mod = true;
                        computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].value = wxMOD_CONTROL;
                    }
                }
                else
                {
                    computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].resetInp = -1;
                    if (child->GetAttribute("type", wxEmptyString) == "reset")
                    {
                        if (child->HasAttribute("in"))
                            computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].resetInp = (int)parseXml_Number(*child, "in");
                    }
                    computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].defined = true;
                    computerConfiguration.efButtonsConfiguration.key[tagTypeInt-TAG_EF1+1].value = (int)parseXml_Number(*child);
                }
            break;
 
            case TAG_KEYDEF:
                computerConfiguration.efButtonsConfiguration.efButton.resize(efButtonNumber+1);
                computerConfiguration.efButtonsConfiguration.efButton[efButtonNumber].value = (int)parseXml_Number(*child, "key");
                efString = child->GetNodeContent();
                efNumber = 0;
                while (efString != "")
                {
                    computerConfiguration.efButtonsConfiguration.efButton[efButtonNumber].flag.resize(efNumber+1);
                    computerConfiguration.efButtonsConfiguration.efButton[efButtonNumber].flag[efNumber] = (int)getNextHexDec(&efString) & 0x7;
                    computerConfiguration.efButtonsConfiguration.key[computerConfiguration.efButtonsConfiguration.efButton[efButtonNumber].flag[efNumber++]].defined = true;
                }
                efButtonNumber++;
            break;
                
            case TAG_PRESSED:
                computerConfiguration.efButtonsConfiguration.keyPressed = (int)parseXml_Number(*child);
            break;

            case TAG_MULTI:
                computerConfiguration.efButtonsConfiguration.multiMode = true;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_AdConvertor(wxXmlNode &node)
{
    computerConfiguration.adConvertorConfiguration.defined = true;

    wxString tagList[]=
    {
        "out",
        "in",
        "address",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_ADDRESS,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    long start, end;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.adConvertorConfiguration.ioGroupVector.clear();
    computerConfiguration.adConvertorConfiguration.addressStart = -1;
    computerConfiguration.adConvertorConfiguration.addressEnd = -1;
    computerConfiguration.adConvertorConfiguration.output = init_IoPort();
    computerConfiguration.adConvertorConfiguration.input = init_IoPort();
	IoPort addressPort;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "adi")
                {
                	addressPort = parseXml_IoPort(*child);
                	if (addressPort.portNumber.size() == 1)
                	{
                	computerConfiguration.adConvertorConfiguration.addressStart = addressPort.portNumber[0];
                    computerConfiguration.adConvertorConfiguration.addressEnd = addressPort.portNumber[0];
                	}
                	else 
                	{
                	computerConfiguration.adConvertorConfiguration.addressStart = addressPort.portNumber[0];
                    computerConfiguration.adConvertorConfiguration.addressEnd = addressPort.portNumber[1];
                	}
                }
                else
                	computerConfiguration.adConvertorConfiguration.input = parseXml_IoPort(*child, AD_CONVERTOR_IN);
            break;
                                
            case TAG_OUT:
                computerConfiguration.adConvertorConfiguration.output = parseXml_IoPort(*child, AD_CONVERTOR_OUT);
            break;

            case TAG_ADDRESS:
                if (!parseXml_Range(*child, &start, &end))
                {
                    computerConfiguration.adConvertorConfiguration.addressStart = (Word) start;
                    computerConfiguration.adConvertorConfiguration.addressEnd = (Word) start;
                }
                else
                {
                    computerConfiguration.adConvertorConfiguration.addressStart = (Word) start;
                    computerConfiguration.adConvertorConfiguration.addressEnd = (Word) end;
                }
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.adConvertorConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.adConvertorConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_FrontPanel(wxXmlNode &node, int frontNumber)
{
    computerConfiguration.hexDisplayConfiguration.defined = true;

    wxString tagList[]=
    {
        "out",
        "in",
        "ef",
        "int",
        "cycle",
        "filename",
        "dirname",
        "item",
        "origin",
        "size",
        "pos",
        "background",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_INTERRUPT,
        TAG_CYCLE,
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_ITEM,
        TAG_ORIGIN,
        TAG_SIZE,
        TAG_POS,
        TAG_BACKGROUND,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    int xSize, ySize;
    wxString position, iogroup;
    size_t ioGroupNumber = 0;
    wxPoint origin = wxPoint(0, 0);
    
    guiItemConfigNumber_ = 0;
    
    computerConfiguration.multiSegDisplayConfiguration.segOutput = init_IoPort();
    computerConfiguration.multiSegDisplayConfiguration.segOutputHigh = init_IoPort();
    computerConfiguration.multiSegDisplayConfiguration.segDigitOutput = init_IoPort();
    computerConfiguration.multiSegDisplayConfiguration.segInput = init_IoPort();
    computerConfiguration.multiSegDisplayConfiguration.segEf = init_EfFlag();
    computerConfiguration.multiSegDisplayConfiguration.cycleValue =  -1;

    computerConfiguration.hexDisplayConfiguration.ioGroupVector.clear();
    computerConfiguration.hexDisplayConfiguration.ef = init_EfFlag();
    computerConfiguration.hexDisplayConfiguration.inEf = init_EfFlag();
    computerConfiguration.hexDisplayConfiguration.inEfElf = init_EfFlag();
    computerConfiguration.hexDisplayConfiguration.startEf = init_EfFlag();
    computerConfiguration.ledDisplayConfiguration.output = init_IoPort();

    computerConfiguration.frontPanelConfiguration[frontNumber].defaultPos = wxPoint(0, 0);
    computerConfiguration.frontPanelConfiguration[frontNumber].posType = POS_TYPE_RELATIVE;
    
    computerConfiguration.frontPanelConfiguration[frontNumber].picInterrupt = 0;
    computerConfiguration.frontPanelConfiguration[frontNumber].backgroundColorCode = -1;
    computerConfiguration.frontPanelConfiguration[frontNumber].frontPanelNumberBitText = -1;

    // Resolve the panel background before parsing item text colors so the fallback
    // is independent of the order of <background> and <item> in the XML.
    wxXmlNode *backgroundNode = node.GetChildren();
    while (backgroundNode)
    {
        if (backgroundNode->GetName() == "background")
        {
            computerConfiguration.frontPanelConfiguration[frontNumber].backgroundColorCode =
                textToColorCode(backgroundNode->GetAttribute("color", wxEmptyString), true);
        }
        backgroundNode = backgroundNode->GetNext();
    }

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "multitil")
                {
                    computerConfiguration.multiSegDisplayConfiguration.segOutput = parseXml_IoPort(*child, MULTI_TIL_DISPLAY_OUT);
                    {
                        wxString polarity = child->GetAttribute("polarity", wxEmptyString);
                        computerConfiguration.multiSegDisplayConfiguration.multitilPolarityToggle =
                            (polarity == "toggle" || polarity == "toggle-inverted");
                        // toggle-inverted: same alternating LCD phase, but starts with the opposite
                        // polarity (for firmware whose first frame is the un-complemented one).
                        computerConfiguration.multiSegDisplayConfiguration.multitilPolarityStartInverted =
                            (polarity == "toggle-inverted");
                    }
                }
                else if (child->GetAttribute("type", wxEmptyString) == "multitil_high")
                    computerConfiguration.multiSegDisplayConfiguration.segOutputHigh = parseXml_IoPort(*child, MULTI_TIL_DISPLAY_OUT_HIGH);
                else if (child->GetAttribute("type", wxEmptyString) == "multitil_digit")
                    computerConfiguration.multiSegDisplayConfiguration.segDigitOutput = parseXml_IoPort(*child, MULTI_TIL_DISPLAY_DIGIT);
                else
                    computerConfiguration.hexDisplayConfiguration.output = parseXml_IoPort(*child, HEX_DISPLAY_OUT);
            break;
                
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "multitil")
                    computerConfiguration.multiSegDisplayConfiguration.segInput = parseXml_IoPort(*child, MULTI_TIL_DISPLAY_IN);
                else
                {
                    if (child->GetAttribute("type", wxEmptyString) == "direct")
                    {
                        computerConfiguration.hexDisplayConfiguration.input = parseXml_IoPort(*child, SWITCHES_IN_DIRECT);
                    }
                    else
                    {
                        computerConfiguration.hexDisplayConfiguration.oneKeyIn = (child->GetAttribute("type", wxEmptyString) == "onekey");
                        computerConfiguration.useHexKeyboard = true;
                        computerConfiguration.defaultKeyDefinition[0] = "elfdefault";
                        if (child->HasAttribute("default"))
                            computerConfiguration.defaultKeyDefinition[0] = child->GetAttribute("default", wxEmptyString);
                        computerConfiguration.hexDisplayConfiguration.input = parseXml_IoPort(*child, HEX_KEY_IN);
                    }
                }
            break;
                
            case TAG_EF:
                if (child->GetAttribute("type", wxEmptyString) == "data" || child->GetAttribute("type", wxEmptyString) == "ready" )
                    computerConfiguration.hexDisplayConfiguration.ef = parseXml_EfFlag(*child, HEX_KEY_EF);
                if (child->GetAttribute("type", wxEmptyString) == "in")
                    computerConfiguration.hexDisplayConfiguration.inEf = parseXml_EfFlag(*child);
                if (child->GetAttribute("type", wxEmptyString) == "in_elf")
                    computerConfiguration.hexDisplayConfiguration.inEfElf = parseXml_EfFlag(*child);
                if (child->GetAttribute("type", wxEmptyString) == "start")
                    computerConfiguration.hexDisplayConfiguration.startEf = parseXml_EfFlag(*child);
                if (child->GetAttribute("type", wxEmptyString) == "multitil")
                    computerConfiguration.multiSegDisplayConfiguration.segEf = parseXml_EfFlag(*child, MULTI_TIL_DISPLAY_EF);

            break;

            case TAG_INTERRUPT:
                computerConfiguration.frontPanelConfiguration[frontNumber].picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_CYCLE:
                if (child->GetAttribute("type", wxEmptyString) == "multitil")
                    computerConfiguration.multiSegDisplayConfiguration.cycleValue = (int)parseXml_Number(*child);
            break;
                
            case TAG_ITEM:
                parseXml_FrontPanelItem (*child, frontNumber, origin);
            break;

            case TAG_ORIGIN:
                position = child->GetNodeContent();
                origin.x = (int)getNextHexDec(&position);
                origin.y = (int)getNextHexDec(&position, true);
            break;

            case TAG_SIZE:
                position = child->GetNodeContent();
                xSize = (int)getNextHexDec(&position);
                ySize = (int)getNextHexDec(&position);
                computerConfiguration.frontPanelConfiguration[frontNumber].size = wxSize(xSize, ySize);
            break;

            case TAG_POS:
                position = child->GetNodeContent();
                computerConfiguration.frontPanelConfiguration[frontNumber].defaultPos.x = (int)getNextHexDec(&position);
                computerConfiguration.frontPanelConfiguration[frontNumber].defaultPos.y = (int)getNextHexDec(&position);
                if (child->GetAttribute("type", wxEmptyString) == "grid")
                    computerConfiguration.frontPanelConfiguration[frontNumber].posType = POS_TYPE_GRID;
                if (child->GetAttribute("type", wxEmptyString) == "real")
                    computerConfiguration.frontPanelConfiguration[frontNumber].posType = POS_TYPE_REAL;
            break;

            case TAG_BACKGROUND:
                // Fixed panel background colour, e.g. <background color="white_fixed"/>
                // -1 (unknown or no colour given) keeps the light/dark mode background
                computerConfiguration.frontPanelConfiguration[frontNumber].backgroundColorCode = textToColorCode(child->GetAttribute("color", wxEmptyString), true);
            break;

            case TAG_FILENAME:
                if (child->HasAttribute("pol"))
                {
                    if (child->GetAttribute("pol", wxEmptyString) == "rev")
                        computerConfiguration.multiSegDisplayConfiguration.reversePolarity = true;
                }
                if (child->HasAttribute("high"))
                    computerConfiguration.multiSegDisplayConfiguration.multitilAddressLineHigh = (int)parseXml_Number(*child, "high");
                if (child->HasAttribute("wait"))
                    computerConfiguration.multiSegDisplayConfiguration.multitilAddressLineWait = (int)parseXml_Number(*child, "wait");

                computerConfiguration.multiSegDisplayConfiguration.tilFontFile = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                computerConfiguration.multiSegDisplayConfiguration.tilFontDirectory = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.multiSegDisplayConfiguration.tilFontDirectory.Right(1) != pathSeparator_)
                    computerConfiguration.multiSegDisplayConfiguration.tilFontDirectory += pathSeparator_;
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.hexDisplayConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.hexDisplayConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_FrontPanelItem(wxXmlNode &node, int frontNumber, wxPoint origin)
{
    wxString tagList[]=
    {
        "type",
        "value",
        "in",
        "out",
        "range",
        "function",
        "label",
        "label1",
        "label2",
        "init",
        "pos",
        "size",
        "filename",
        "dirname",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_TYPE,
        TAG_VALUE,
        TAG_IN,
        TAG_OUT,
        TAG_RANGE,
        TAG_FUNCTION,
        TAG_LABEL,
        TAG_LABEL1,
        TAG_LABEL2,
        TAG_INIT,
        TAG_POS,
        TAG_SIZE,
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    wxString itemFunctionList[]=
    {
        "in",
        "run",
        "mp",
        "run0",
        "load",
        "load_sys00",
        "pause",
        "step",
        "reset",
        "super_monitor",
        "super_mp",
        "stop",
        "read",
        "nano_monitor",
        "cardswitch",
        "power",
        "wait",
        "stop_sys00",
        "clear",
        "clear_run",
        "clear_reset",
        "clear_sys00",
        "st_sys00",
        "rs_sys00",
        "mn",
        "reg_sel",
        "bus_sel",
        "bitswitch_sys00",
        "r1_sys00",
        "r0_sys00",
        "win_sys00",
        "wp_sys00",
        "wr_sys00",
        "wm_sys00",
        "rpt_sys00",
        "cm_sys00",
        "px_sys00",
        "nvram",
        "in_int",
        "in_switch",
        "card",
        "dipmp",
        "ems",
        "tmc_ad",
        "bitswitch",
        "inp_bitswitch",
        "efswitch",
        "velf",
        "hex",
        "coin",
        "payphone",
        "ef",
        "thumb_minus",
        "thumb_plus",
        "f_s_clock",
        "data_io",
        "am",
        "powerled",
        "stopled",
        "readyled",
        "errorled",
        "qled",
        "resetled",
        "pauseled",
        "runled",
        "loadled",
        "bitled",
        "out_bitled",
        "switchled",
        "buttonled",
        "addressled",
        "nibbleled",
        "fetchled",
        "executeled",
        "waitled",
        "clearled",
        "idleled",
        "dmaled",
        "interruptled",
        "diskled",
        "mrdled",
        "mwrled",
        "cpustateled",
        "mathled",
        "mnled",
        "nbled",
        "datatil",
        "out_til",
        "addresstil",
        "multitil",
        "lcd_out",
        "lcd_text",
        "undefined"
    };

    int itemFunctionValueList[]=
    {
        BUTTON_FUNC_IN,             // 0
        BUTTON_FUNC_RUN,            // 1
        BUTTON_FUNC_MP,             // 2
        BUTTON_FUNC_RUN0,           // 3
        BUTTON_FUNC_LOAD,
        BUTTON_FUNC_LOAD_SYS00,
        BUTTON_FUNC_PAUSE,          // 5
        BUTTON_FUNC_STEP,
        BUTTON_FUNC_RESET,          // 7
        BUTTON_FUNC_SUPER_MONITOR,
        BUTTON_FUNC_SUPER_MP,
        BUTTON_FUNC_STOP,           // 9
        BUTTON_FUNC_READ,
        BUTTON_FUNC_NANO_MONITOR,   // 11
        BUTTON_FUNC_CARDSWITCH,
        BUTTON_FUNC_POWER,
        BUTTON_FUNC_WAIT,           // 14
        BUTTON_FUNC_STOP_SYS00,
        BUTTON_FUNC_CLEAR,
        BUTTON_FUNC_CLEAR_RUN,
        BUTTON_FUNC_CLEAR_RESET,    // 17
        BUTTON_FUNC_CLEAR_SYS00,
        BUTTON_FUNC_ST_SYS00,
        BUTTON_FUNC_RS_SYS00,
        BUTTON_FUNC_MN,
        BUTTON_FUNC_REG_SEL,
        BUTTON_FUNC_BUS_SEL,
        BUTTON_FUNC_BIT_SYS00,
        BUTTON_FUNC_R1_SYS00,
        BUTTON_FUNC_R0_SYS00,
        BUTTON_FUNC_WIN_SYS00,
        BUTTON_FUNC_WP_SYS00,
        BUTTON_FUNC_WR_SYS00,
        BUTTON_FUNC_WM_SYS00,
        BUTTON_FUNC_RPT_SYS00,
        BUTTON_FUNC_CM_SYS00,
        BUTTON_FUNC_PX_SYS00,
        BUTTON_FUNC_NVRAM_DISABLE,
        BUTTON_FUNC_IN_INTERRUPT,
        BUTTON_FUNC_IN_SWITCH,
        BUTTON_FUNC_CARD,
        BUTTON_FUNC_DIPMP,          // 21
        BUTTON_FUNC_EMS,
        BUTTON_FUNC_TMC_AD,
        BUTTON_FUNC_BIT,            // 24
        BUTTON_FUNC_BIT_INP,        // 25
        BUTTON_FUNC_EF_SWITCH,      // 26
        BUTTON_FUNC_VELF,
        BUTTON_FUNC_HEX,
        BUTTON_FUNC_COIN,
        BUTTON_FUNC_CT2425,
        BUTTON_FUNC_EF,
        BUTTON_FUNC_THUMB_MINUS,
        BUTTON_FUNC_THUMB_PLUS,
        BUTTON_FUNC_F_S_CLOCK,
        BUTTON_FUNC_DATA_IO,
        BUTTON_FUNC_AM,
        LED_FUNC_POWER,             // 29
        LED_FUNC_STOP,
        LED_FUNC_READY,
        LED_FUNC_ERROR,             // 32
        LED_FUNC_Q,
        LED_FUNC_RESET,
        LED_FUNC_PAUSE,             // 35
        LED_FUNC_RUN,
        LED_FUNC_LOAD,
        LED_FUNC_BIT,               // 38
        LED_FUNC_BIT_OUT,           // 39
        LED_FUNC_SWITCH,
        LED_FUNC_BUTTON,
        LED_FUNC_ADDRESS,
        LED_FUNC_NIBBLE,
        LED_FUNC_FETCH,
        LED_FUNC_EXECUTE,
        LED_FUNC_WAIT,
        LED_FUNC_CLEAR,
        LED_FUNC_IDLE,
        LED_FUNC_DMA,
        LED_FUNC_INTERRUPT,
        LED_FUNC_DISK,
        LED_FUNC_MRD,
        LED_FUNC_MWR,
        LED_FUNC_CPUSTATE,
        LED_FUNC_MATH,
        LED_FUNC_MN,
        LED_FUNC_NB,
        TIL_DATA,
        TIL_FUNC_OUT,
        TIL_ADDRESS,
        TIL_MULTI,
        LCD_FUNC_OUT,
        LCD_TEXT_FUNC_BIT_OUT,
        0
    };

    int tagTypeInt, itemFunctionId;
    int xpos, ypos;
    int xSize, ySize;
    int rangeLow, rangeHigh;
    int addressLine = -1;
    bool dpQvalue = false;
    wxString position, size, range, itemFunctionText;

    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration.resize(guiItemConfigNumber_+1);
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = -1;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = -1;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].rangeLow = -1;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].rangeHigh = -1;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = -1;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = false;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = false;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].label = "";
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].label2 = "";
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].position = wxPoint(0,0);
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].size = wxSize(0,0);
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].textSize = 12;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].textOffsetY = 0;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].keypadSize = 0;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].keypadIconSize = 0;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].keypadLabelPos = wxPoint(-1000, -1000);
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].keypadLabel2Margin = wxPoint(-1000, -1000);
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].keypadIconMargin = wxPoint(-1000, -1000);
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].initup = BUTTON_DOWN;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].dirName = computerConfiguration.mainDir_;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].input = init_IoPort();;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].output = init_IoPort();;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput = init_IoPort();;
    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].useImageDir = false;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_TYPE:
                if (child->HasAttribute("icon"))
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].icon = child->GetAttribute("icon", wxEmptyString);
                if (child->GetAttribute("font", wxEmptyString) == "keypad")
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].buttonFont = 1;
                {
                    GuiItemConfiguration &item = computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_];
                    int numberValue;
                    wxPoint pointValue;
                    if (parseXml_PlatformNumber(*child, "keypadsize", numberValue))
                        item.keypadSize = numberValue;
                    if (parseXml_PlatformNumber(*child, "iconsize", numberValue))
                        item.keypadIconSize = numberValue;
                    if (parseXml_PlatformPoint(*child, "labelpos", pointValue))
                        item.keypadLabelPos = pointValue;
                    if (parseXml_PlatformPoint(*child, "label2margin", pointValue))
                        item.keypadLabel2Margin = pointValue;
                    if (parseXml_PlatformPoint(*child, "iconmargin", pointValue))
                        item.keypadIconMargin = pointValue;
                }

                if (child->GetNodeContent() == "switch")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = true;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = SWITCH_BUTTON_VERTICAL;
                    if (child->HasAttribute("direction"))
                    {
                        if (child->GetAttribute("direction", wxEmptyString) == "horizontal")
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = SWITCH_BUTTON_HORIZONTAL;
                    }
                    if (child->HasAttribute("form"))
                    {
                        if (child->GetAttribute("form", wxEmptyString) == "elf2k_power")
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = ELF2K_POWER_BUTTON;
                        if (child->GetAttribute("form", wxEmptyString) == "square")
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = SWITCH_BUTTON_SQUARE_GREEN;
                    }
                }
                
                if (child->GetNodeContent() == "dipswitch")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = true;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = DIP_SWITCH_BUTTON;
                }

                if (child->GetNodeContent() == "rot")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = true;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = ROT_SWITCH_BUTTON;
                }

                if (child->GetNodeContent() == "thumb_minus")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = true;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = THUMB_MINUS_BUTTON;
                }
                
                if (child->GetNodeContent() == "thumb_plus")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = true;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = THUMB_PLUS_BUTTON;
                }
                
                if (child->GetNodeContent() == "spin_adi")
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = ADI_SPINCTRL;

                if (child->GetNodeContent() == "spin_adi_volt")
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = ADI_VOLT_SPINCTRL;

                if (child->GetNodeContent() == "spin_ads")
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = ADS_SPINCTRL;

                if (child->GetNodeContent() == "spin_ads_volt")
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = ADS_VOLT_SPINCTRL;

                if (child->GetNodeContent() == "cpu_slider")
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = CPU_SLIDER;

                if (child->GetNodeContent() == "push")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = true;
                    if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type != PUSH_SWITCH_BUTTON)
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON;
                    if (child->HasAttribute("size"))
                    {
                        if (child->GetAttribute("size", wxEmptyString) == "small")
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_SMALL;
                        if (child->GetAttribute("size", wxEmptyString) == "large")
                        {
                            if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == PUSH_BUTTON_GREEN)
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_ROUND_GREEN_LARGE;
                            else
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_ROUND_RED_LARGE;
                        }
                    }

                    if (child->HasAttribute("form"))
                    {
                        if (child->GetAttribute("form", wxEmptyString) == "rectangle")
                        {
                            if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == PUSH_BUTTON_SMALL)
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_RECTANGLE_SMALL;
                            else
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_RECTANGLE;
                        }
                        if (child->GetAttribute("form", wxEmptyString) == "round")
                        {
                            if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type != PUSH_BUTTON_ROUND_GREEN_LARGE && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type != PUSH_BUTTON_ROUND_RED_LARGE)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_ROUND_BLACK;
                        }
                        if (child->GetAttribute("form", wxEmptyString) == "flex")
                        {
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_FLEX;
                        }
                    }
                }

                if (child->HasAttribute("color"))
                {
                    if (child->GetAttribute("color", wxEmptyString) == "red")
                    {
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == PUSH_BUTTON)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_RED;
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == PUSH_BUTTON_ROUND_BLACK)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_ROUND_RED;
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == SWITCH_BUTTON_VERTICAL)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = SWITCH_BUTTON_VERTICAL_RED;
                    }
                    if (child->GetAttribute("color", wxEmptyString) == "blue")
                    {
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == PUSH_BUTTON)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_BLUE;
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == SWITCH_BUTTON_VERTICAL)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = SWITCH_BUTTON_BLUE;
                    }
                    if (child->GetAttribute("color", wxEmptyString) == "orange")
                    {
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == PUSH_BUTTON)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_ORANGE;
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == SWITCH_BUTTON_VERTICAL)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = SWITCH_BUTTON_ORANGE;
                    }
                    if (child->GetAttribute("color", wxEmptyString) == "yellow")
                    {
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == PUSH_BUTTON)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_YELLOW;
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == SWITCH_BUTTON_VERTICAL)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = SWITCH_BUTTON_YELLOW;
                    }
                    if (child->GetAttribute("color", wxEmptyString) == "green")
                    {
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == PUSH_BUTTON)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_GREEN;
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == PUSH_BUTTON_ROUND_RED_LARGE)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_BUTTON_ROUND_GREEN_LARGE;
             //           if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == SWITCH_BUTTON_VERTICAL)
             //               computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = SWITCH_BUTTON_SQUARE_GREEN;
                        if(computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == SWITCH_BUTTON_VERTICAL)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = SWITCH_BUTTON_VERTICAL_GREEN;
                    }
                }

                if (child->GetNodeContent() == "text")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PANEL_TEXT;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 = textToColorCode(child->GetAttribute("color", wxEmptyString));
                    if (!child->HasAttribute("color") &&
                        computerConfiguration.frontPanelConfiguration[frontNumber].backgroundColorCode == GUI_COL_WHITE_FIXED)
                    {
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 = GUI_COL_BLACK_FIXED;
                    }

                    if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 == -1)
                    {
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].color1 = textToWxColour(child->GetAttribute("color", wxEmptyString));
                    }
                }
                
               if (child->GetNodeContent() == "lcd_text")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PANEL_BIT_TEXT;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 = textToColorCode(child->GetAttribute("color1", wxEmptyString), true);
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor2 = textToColorCode(child->GetAttribute("color2", wxEmptyString), true);
                    
                    if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 == -1)
                    {
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].color1 = textToWxColour(child->GetAttribute("color1", wxEmptyString));
                    }
                    if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor2 == -1)
                    {
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].color2 = textToWxColour(child->GetAttribute("color2", wxEmptyString));
                    }
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LCD_TEXT_FUNC_BIT_OUT;
                    computerConfiguration.frontPanelConfiguration[frontNumber].frontPanelNumberBitText = frontNumber;
                }

                if (child->GetNodeContent() == "thumb_text")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = THUMB_TEXT;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 = textToColorCode(child->GetAttribute("color", wxEmptyString));
                    if (!child->HasAttribute("color") &&
                        computerConfiguration.frontPanelConfiguration[frontNumber].backgroundColorCode == GUI_COL_WHITE_FIXED)
                    {
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 = GUI_COL_BLACK_FIXED;
                    }

                    if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 == -1)
                    {
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].color1 = textToWxColour(child->GetAttribute("color", wxEmptyString));
                    }
                }

                if (child->GetNodeContent() == "png")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PANEL_PNG;
                }

                if (child->GetNodeContent() == "rect")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PANEL_RECTANGLE;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].color1 = wxColour(190, 196, 184);
                    if (child->HasAttribute("color"))
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].color1 = textToWxColour(child->GetAttribute("color", wxEmptyString));
                }

                if (child->GetNodeContent() == "line")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PANEL_LINE;
                    // Default to the theme text colour, matching the labels.
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 = GUI_COL_BLACK;
                    if (child->HasAttribute("color"))
                    {
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 = textToColorCode(child->GetAttribute("color", wxEmptyString), true);
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].systemColor1 == -1)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].color1 = textToWxColour(child->GetAttribute("color", wxEmptyString));
                    }
                    if (child->HasAttribute("width"))
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].lineWidth = (int)parseXml_Number(*child, "width");
                    if (child->HasAttribute("run"))
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].lineRun = (int)parseXml_Number(*child, "run");
                    if (child->HasAttribute("radius"))
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].lineRadius = (int)parseXml_Number(*child, "radius");
                }
                
                if (child->GetNodeContent() == "led")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = LED_SMALL_RED;
                    if (child->GetAttribute("form", wxEmptyString) == "realred")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = LED_REAL_RED;
                    if (child->GetAttribute("form", wxEmptyString) == "realgreen")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = LED_REAL_GREEN;
                    if (child->GetAttribute("form", wxEmptyString) == "realorange")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = LED_REAL_ORANGE;
                    if (child->GetAttribute("form", wxEmptyString) == "large")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = LED_LARGE_RED;
                    if (child->GetAttribute("form", wxEmptyString) == "largegreen")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = LED_LARGE_GREEN;
                    if (child->GetAttribute("form", wxEmptyString) == "largeorange")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = LED_LARGE_ORANGE;
                    if (child->GetAttribute("form", wxEmptyString) == "largecolor")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = LED_LARGE_COLOR;
                    if (child->GetAttribute("form", wxEmptyString) == "disable")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = LED_SMALL_RED_DISABLE;
                }

                if (child->GetNodeContent() == "til")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = TIL_311;
                    if (child->GetAttribute("form", wxEmptyString) == "313")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = TIL_313;
                    if (child->GetAttribute("font", wxEmptyString) == "italic")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = TIL_313_ITALIC;
                    if (child->GetAttribute("form", wxEmptyString) == "man2815")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = TIL_MAN2815;
                    if (child->GetAttribute("form", wxEmptyString) == "lcd")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = TIL_LCD;
                    if (child->GetAttribute("form", wxEmptyString) == "lcd_colon")
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = TIL_LCD_DOT;
                }

                if (child->GetNodeContent() == "lcd")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LCD_FUNC_OUT;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = LCD_CD4056;
                }

                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type >= SWITCH_BUTTON_VERTICAL && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type < SWITCH_BUTTON_VERTICAL_PIO && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function == BUTTON_FUNC_BIT)
                    computerConfiguration.mainFrontPanelConfiguration.dataSwitchButtons = true;
                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type >= PUSH_BUTTON && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function == BUTTON_FUNC_BIT)
                    computerConfiguration.mainFrontPanelConfiguration.dataPushButtons = true;
            break;

            case TAG_IN:
                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].input = parseXml_IoPort(*child, BITSWITCH_INP);
            break;

            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "til" || child->GetAttribute("type", wxEmptyString) == "lcd")
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput = parseXml_IoPort(*child, TIL_OUT);
                    if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1 && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput.portNumber[0] != -1)
                    {
                        computerConfiguration.ledDisplayConfiguration.outtil[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput.portNumber[0]] [computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                        computerConfiguration.ledDisplayConfiguration.outtilDpQ[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput.portNumber[0]] [computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = dpQvalue;
                    }
                }
                else
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].output = parseXml_IoPort(*child, BITLED_OUT);
            break;

            case TAG_VALUE:
                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = (int)parseXml_Number(*child);
                // Generic buttons use their function id as the value/window id. The
                // System 00 manual-panel bit selectors instead carry a bit index in
                // <value> (bus_sel 0-2, reg_sel 0-3, bitswitch_sys00 0-7), so for those
                // the parsed value must be preserved (see the 0xC0 offset case below).
                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function >= BUTTON_FUNC_IN
                    && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function < BUTTON_FUNC_CARD
                    && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function != BUTTON_FUNC_REG_SEL
                    && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function != BUTTON_FUNC_BUS_SEL
                    && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function != BUTTON_FUNC_BIT_SYS00
                    && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function != BUTTON_FUNC_R1_SYS00
                    && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function != BUTTON_FUNC_R0_SYS00)
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function;
                
                if (child->HasAttribute("address"))
                    addressLine = (int)parseXml_Number(*child, "address");

                switch (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function)
                {
                    case BUTTON_FUNC_DIPMP:
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x50;
                    break;

                    case BUTTON_FUNC_EMS:
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x60;
                    break;

                    case BUTTON_FUNC_TMC_AD:
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x70;
                    break;

                    case BUTTON_FUNC_BIT:
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x80;
                    break;

                    case BUTTON_FUNC_REG_SEL:
                    case BUTTON_FUNC_BUS_SEL:
                    case BUTTON_FUNC_BIT_SYS00:
                    case BUTTON_FUNC_R1_SYS00:
                    case BUTTON_FUNC_R0_SYS00:
                        // System 00 manual panel bit-toggle switches: the bit number is
                        // carried in value and needs a unique window-id base. 0xC0-0xFF
                        // is free in the EVT_BUTTON table (no collisions with 0x50-0xB0).
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0xC0;
                    break;

                    case BUTTON_FUNC_EF_SWITCH:
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x90;
                    break;
                        
                    case BUTTON_FUNC_BIT_INP:
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0xA0;
                    break;
                        
                    case BUTTON_FUNC_CARD:
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x100;
                    break;

                    case LED_FUNC_BIT:
                    case LED_FUNC_BIT_OUT:
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value >= 8)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = 0;
//                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                    break;

                    case LCD_TEXT_FUNC_BIT_OUT:
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value >= 8)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = 0;
                    break;

                    case LED_FUNC_ADDRESS:
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value >= MAX_BIT_LEDS - 8)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = 0;
//                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                    break;

                    case LED_FUNC_CPUSTATE:
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value >= MAX_CPU_STATE_LEDS)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = 0;
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += SC0LED;
                    break;
                        
                    case TIL_DATA:
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value >= MAX_DATA_TIL)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = 0;
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                        {
                            computerConfiguration.ledDisplayConfiguration.datatil[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                            computerConfiguration.ledDisplayConfiguration.datatilDpQ[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = dpQvalue;
                        }
                    break;

                    case TIL_FUNC_OUT:
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value >= 2)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = 0;
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1 && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput.portNumber[0] != -1)
                        {
                            computerConfiguration.ledDisplayConfiguration.outtil[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput.portNumber[0]] [computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                            computerConfiguration.ledDisplayConfiguration.outtilDpQ[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput.portNumber[0]] [computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = dpQvalue;
                        }
                    break;

                    case TIL_ADDRESS:
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value >= MAX_ADDRESS_TIL)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = 0;
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                            computerConfiguration.ledDisplayConfiguration.addresstil[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                    break;

                    case TIL_MULTI:
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value >= MAX_MULTI_TIL)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = 0;
                        if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                            computerConfiguration.multiSegDisplayConfiguration.multitil[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                        if (addressLine != -1)
                            computerConfiguration.multiSegDisplayConfiguration.multitilAddressLine[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = addressLine;
                    break;
                }
            break;
                
            case TAG_RANGE:
                range = child->GetNodeContent();
                rangeLow = (int)getNextHexDec(&range);
                rangeHigh = (int)getNextHexDec(&range);
                if (rangeLow > rangeHigh)
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].rangeLow = rangeHigh;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].rangeHigh = rangeLow;
                }
                else
                {
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].rangeLow = rangeLow;
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].rangeHigh = rangeHigh;
                }
            break;

            case TAG_FUNCTION:
                itemFunctionText = child->GetNodeContent();
                itemFunctionId = 0;
                while (itemFunctionList[itemFunctionId] != "undefined")
                {
                    if (itemFunctionText == itemFunctionList[itemFunctionId])
                    {
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = itemFunctionValueList[itemFunctionId];
                        if (itemFunctionId >= BUTTON_FUNC_IN && itemFunctionId < BUTTON_FUNC_CARD)
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = itemFunctionId+20;

                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].reversePol = child->GetAttribute("pol", wxEmptyString) == "rev";

                        switch (itemFunctionId)
                        {
                            case BUTTON_FUNC_IN:
                            case BUTTON_FUNC_AM:
                            case BUTTON_FUNC_IN_SWITCH:
                            case BUTTON_FUNC_IN_INTERRUPT:
                            case BUTTON_FUNC_EF:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = true;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = true;
                                if (itemFunctionId == BUTTON_FUNC_AM)
                                {
                                    if (child->HasAttribute("key"))
                                        computerConfiguration.mainFrontPanelConfiguration.amKey = (int)parseXml_Number(*child, "key");
                                    else
                                        computerConfiguration.mainFrontPanelConfiguration.amKey = 77;
                                }
                            break;

                            case BUTTON_FUNC_HEX:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = true;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = true;
                                computerConfiguration.mainFrontPanelConfiguration.dataPushButtons = true;
                            break;

                            case BUTTON_FUNC_COIN:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0xA0;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = true;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = true;
                                computerConfiguration.mainFrontPanelConfiguration.dataPushButtons = true;
                            break;

                            case BUTTON_FUNC_CT2425:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0xb0;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = true;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = true;
                                computerConfiguration.mainFrontPanelConfiguration.dataPushButtons = true;
                            break;

                            case BUTTON_FUNC_POWER:
                                computerConfiguration.mainFrontPanelConfiguration.powerButtonDefined = true;
                            break;
                                
                            case BUTTON_FUNC_WAIT:
                            case BUTTON_FUNC_STOP_SYS00:
                                computerConfiguration.mainFrontPanelConfiguration.waitButtonDefined = true;
                            break;
                                
                            case BUTTON_FUNC_DIPMP:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x50;
                            break;

                            case BUTTON_FUNC_EMS:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x60;
                            break;

                            case BUTTON_FUNC_TMC_AD:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x70;
                            break;

                            case BUTTON_FUNC_BIT:
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type >= SWITCH_BUTTON_VERTICAL && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type < SWITCH_BUTTON_VERTICAL_PIO)
                                    computerConfiguration.mainFrontPanelConfiguration.dataSwitchButtons = true;
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type >= PUSH_BUTTON)
                                    computerConfiguration.mainFrontPanelConfiguration.dataPushButtons = true;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x80;
                            break;

                            case BUTTON_FUNC_BIT_INP:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0xA0;
                            break;

                            case BUTTON_FUNC_EF_SWITCH:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x8f;
                            break;

                            case BUTTON_FUNC_CARD:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += 0x100;
                            break;

                            case BUTTON_FUNC_RUN:
                                if (child->GetAttribute("type", wxEmptyString) == "reset")
                                    computerConfiguration.runPressType = RUN_TYPE_RESET;
                                if (child->GetAttribute("type", wxEmptyString) == "boot")
                                    computerConfiguration.runPressType = RUN_TYPE_BOOT;
                                if (child->GetAttribute("type", wxEmptyString) == "switch")
                                    computerConfiguration.runPressType = RUN_TYPE_SWITCH;
                                if (child->GetAttribute("type", wxEmptyString) == "velf")
                                    computerConfiguration.runPressType = RUN_TYPE_VELF;
                                if (child->GetAttribute("type", wxEmptyString) == "uc1800")
                                    computerConfiguration.runPressType = RUN_TYPE_UC1800;
                                if (child->GetAttribute("type", wxEmptyString) == "microtutor")
                                    computerConfiguration.runPressType = RUN_TYPE_MICROTUTOR;
                            break;

                            case BUTTON_FUNC_LOAD:
                                if (child->GetAttribute("type", wxEmptyString) == "switch")
                                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type = PUSH_SWITCH_BUTTON;
                            break;

                            case BUTTON_FUNC_RUN0:
                                if (child->GetAttribute("type", wxEmptyString) == "reset")
                                    computerConfiguration.runPressType = RUN_TYPE_RESET;
                                if (child->GetAttribute("type", wxEmptyString) == "boot")
                                    computerConfiguration.runPressType = RUN_TYPE_BOOT;
                            break;

                            case BUTTON_FUNC_RESET:
                                if (child->GetAttribute("type", wxEmptyString) == "full")
                                    computerConfiguration.resetPressType = RESET_TYPE_FULL;
                            break;
                                
                            case BUTTON_FUNC_STEP:
                            case BUTTON_FUNC_PAUSE:
                                if (child->GetAttribute("type", wxEmptyString) == "cosmicos")
                                    computerConfiguration.stepPressType = STEP_TYPE_COSMICOS;
                                if (child->GetAttribute("type", wxEmptyString) == "switch_push")
                                    computerConfiguration.stepPressType = STEP_TYPE_SWITCH_PUSH;
                            break;

                            case LED_FUNC_LOAD:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = LOADLED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;

                            case LED_FUNC_RESET:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = RESETLED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;

                            case LED_FUNC_PAUSE:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = PAUSELED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;

                            case LED_FUNC_RUN:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = RUNLED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;

                            case LED_FUNC_FETCH:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = SC0LED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;

                            case LED_FUNC_EXECUTE:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = SC1LED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;

                            case LED_FUNC_WAIT:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = WAITLED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;

                            case LED_FUNC_CLEAR:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = CLEARLED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;

                            case LED_FUNC_IDLE:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = IDLELED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;

                            case LED_FUNC_DMA:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = DMALED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;
                                
                            case LED_FUNC_DISK:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = DISKLED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;
                                
                            case LED_FUNC_MRD:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = MRDLED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;
                                
                            case LED_FUNC_MWR:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = MWRLED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;
                                
                            case LED_FUNC_INTERRUPT:
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value = INTERRUPTLED;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].function = LED_FUNC_CPUSTATE;
                            break;
                                
                            case LED_FUNC_NIBBLE:
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                                    computerConfiguration.mainFrontPanelConfiguration.nibbleLeds = true;
                            break;

                            case LED_FUNC_BIT:
                                // cycle="show" is a global flag; check it before the value
                                // guard (value is parsed from a later <value> tag)
                                if (child->GetAttribute("cycle", wxEmptyString) == "show")
                                    computerConfiguration.ledDisplayConfiguration.showDataOnCycle = true;
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                                {
                                    if (child->GetAttribute("load", wxEmptyString) == "show")
                                        computerConfiguration.ledDisplayConfiguration.showDataOnLoad = true;
                                }
                            break;

                            case LED_FUNC_BUTTON:
                                computerConfiguration.ledDisplayConfiguration.followButton = true;
                            break;
                                
                            case LED_FUNC_SWITCH:
                                computerConfiguration.ledDisplayConfiguration.followSwitches = true;
                            break;
                                
                            case LED_FUNC_ADDRESS:
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                                if (child->GetAttribute("cycle", wxEmptyString) == "show")
                                    computerConfiguration.ledDisplayConfiguration.showAddressOnCycle = true;
                            break;

                            case LED_FUNC_CPUSTATE:
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                                {
                                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value += SC0LED;
                                }
                            break;

                            case TIL_DATA:
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                                {
                                    computerConfiguration.ledDisplayConfiguration.datatil[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                                    if (child->GetAttribute("dp", wxEmptyString) == "q")
                                        computerConfiguration.ledDisplayConfiguration.datatilDpQ[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                                }
                                else
                                {
                                    if (child->GetAttribute("dp", wxEmptyString) == "q")
                                        dpQvalue = true;
                                }
                                if (child->GetAttribute("cycle", wxEmptyString) == "show")
                                    computerConfiguration.ledDisplayConfiguration.showDataOnCycle = true;
                            break;

                            case TIL_FUNC_OUT:
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1 && computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput.portNumber[0] != -1)
                                {
                                    computerConfiguration.ledDisplayConfiguration.outtil[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput.portNumber[0]] [computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                                    if (child->GetAttribute("dp", wxEmptyString) == "q")
                                        computerConfiguration.ledDisplayConfiguration.outtilDpQ[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].tilOutput.portNumber[0]][computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                                }
                                else
                                {
                                    if (child->GetAttribute("dp", wxEmptyString) == "q")
                                        dpQvalue = true;
                                }
                            break;

                            case TIL_ADDRESS:
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                                    computerConfiguration.ledDisplayConfiguration.addresstil[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                                if (child->GetAttribute("cycle", wxEmptyString) == "show")
                                    computerConfiguration.ledDisplayConfiguration.showAddressOnCycle = true;
                            break;

                            case TIL_MULTI:
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value != -1)
                                    computerConfiguration.multiSegDisplayConfiguration.multitil[computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value] = true;
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value > computerConfiguration.multiSegDisplayConfiguration.multiTilNumber)
                                {
                                    computerConfiguration.multiSegDisplayConfiguration.multiTilNumber = computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].value;
                                    if (addressLine != -1)
                                        computerConfiguration.multiSegDisplayConfiguration.multitilAddressLine[computerConfiguration.multiSegDisplayConfiguration.multiTilNumber] = addressLine;
                                }
                                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].type == TIL_MAN2815)
                                    computerConfiguration.multiSegDisplayConfiguration.man2815 = true;
                            break;
                        }
                        if (child->HasAttribute("action"))
                        {
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = false;
                            computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = false;
                            if (child->GetAttribute("action", wxEmptyString) == "press")
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = true;
                            if (child->GetAttribute("action", wxEmptyString) == "release")
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = true;
                            if (child->GetAttribute("action", wxEmptyString) == "both")
                            {
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnPress = true;
                                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].actOnRelease = true;
                            }
                        }
                    }
                    itemFunctionId++;
                }
            break;

            case TAG_LABEL:
            case TAG_LABEL1:
                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].label = xmlTextToNative(child->GetNodeContent());
                {
                    int numberValue;
                    bool platformSpecific = false;
                    if (parseXml_PlatformNumber(*child, "size", numberValue, &platformSpecific))
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].textSize =
                            numberValue + (platformSpecific ? 0 : EMMA_LABEL_SIZE_ADJUST);
                    if (parseXml_PlatformNumber(*child, "dy", numberValue))
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].textOffsetY = numberValue;
                }
                if (child->HasAttribute("font") && child->GetAttribute("font", wxEmptyString) == "script")
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].fontStyle = 1;
            break;

            case TAG_LABEL2:
                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].label2 = xmlTextToNative(child->GetNodeContent());
                {
                    int numberValue;
                    bool platformSpecific = false;
                    if (parseXml_PlatformNumber(*child, "size", numberValue, &platformSpecific))
                        computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].textSize =
                            numberValue + (platformSpecific ? 0 : EMMA_LABEL_SIZE_ADJUST);
                }
            break;
                
            case TAG_INIT:
                if (child->GetNodeContent() == "up")
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].initup = BUTTON_UP;
            break;
                
            case TAG_POS:
                position = child->GetNodeContent();
                xpos = (int)getNextHexDec(&position) + origin.x;
                ypos = (int)getNextHexDec(&position) + origin.y;
                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].position = wxPoint(xpos, ypos);
            break;

            case TAG_SIZE:
                size = child->GetNodeContent();
                xSize = (int)getNextHexDec(&size);
                ySize = (int)getNextHexDec(&size);
                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].size = wxSize(xSize, ySize);
            break;

            case TAG_COMMENT:
            break;

            case TAG_FILENAME:
                if (child->GetAttribute("dirname", wxEmptyString) == "images")
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].useImageDir = true;
                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].fileName = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].dirName = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].dirName != pathSeparator_)
                    computerConfiguration.frontPanelConfiguration[frontNumber].guiItemConfiguration[guiItemConfigNumber_].dirName += pathSeparator_;
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }

    guiItemConfigNumber_++;
}

void XmlParser::parseXml_Cdp1851_Printer(wxXmlNode &node)
{
    computerConfiguration.cdp1851PrinterConfiguration.defined = true;

    wxString tagList[]=
    {
        "busy",
        "ack",
        "port_a",
        "port_b",
        "out",
        "in",
        "rdy",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_BUSY,
        TAG_ACK,
        TAG_PORT_A,
        TAG_PORT_B,
        TAG_OUT,
        TAG_IN,
        TAG_RDY,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_BUSY:
                computerConfiguration.cdp1851PrinterConfiguration.busyCycleTime = getDouble(child->GetNodeContent(), childName, -1, "", false);

            break;
                
            case TAG_ACK:
                computerConfiguration.cdp1851PrinterConfiguration.ackCycleTime = getDouble(child->GetNodeContent(), childName, -1, "", false);
            break;
                
            case TAG_PORT_A:
                computerConfiguration.cdp1851PrinterConfiguration.portFunction[0] = get_Cdp1851_Printer_function(child->GetAttribute("type", wxEmptyString));
                parseXml_Cdp1851_PrinterPort(*child, 0);
            break;

            case TAG_PORT_B:
                computerConfiguration.cdp1851PrinterConfiguration.portFunction[1] = get_Cdp1851_Printer_function(child->GetAttribute("type", wxEmptyString));
                parseXml_Cdp1851_PrinterPort(*child, 1);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Cdp1851_PrinterPort(wxXmlNode &node, int port)
{
    wxString tagList[]=
    {
        "bit",
        "rdy",
        "strobe",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_BIT,
        TAG_RDY,
        TAG_STROBE,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt, bit;
    Byte mask;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_BIT:
                bit = (int)parseXml_Number(*child, "num");
                switch (get_Cdp1851_Printer_function(child->GetNodeContent()))
                {
                    case CDP1851_PRINTER_FUNC_INIT:
                        computerConfiguration.cdp1851PrinterConfiguration.init.bitNumber = bit;
                        computerConfiguration.cdp1851PrinterConfiguration.init.portNumber = port;
                        computerConfiguration.cdp1851PrinterConfiguration.init.active = (int)parseXml_Number(*child, "active");
                    break;
                        
                    case CDP1851_PRINTER_FUNC_SELECT_OUT:
                        computerConfiguration.cdp1851PrinterConfiguration.selectOut.bitNumber = bit;
                        computerConfiguration.cdp1851PrinterConfiguration.selectOut.portNumber = port;
                        computerConfiguration.cdp1851PrinterConfiguration.selectOut.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_STROBE:
                        computerConfiguration.cdp1851PrinterConfiguration.strobe.bitNumber = bit;
                        computerConfiguration.cdp1851PrinterConfiguration.strobe.portNumber = port;
                        computerConfiguration.cdp1851PrinterConfiguration.strobe.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_AUTO_LF:
                        computerConfiguration.cdp1851PrinterConfiguration.autoLf.bitNumber = bit;
                        computerConfiguration.cdp1851PrinterConfiguration.autoLf.portNumber = port;
                        computerConfiguration.cdp1851PrinterConfiguration.autoLf.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_SELECT_IN:
                        computerConfiguration.cdp1851PrinterConfiguration.selectIn.bitNumber = bit;
                        computerConfiguration.cdp1851PrinterConfiguration.selectIn.portNumber = port;
                        computerConfiguration.cdp1851PrinterConfiguration.selectIn.active = (int)parseXml_Number(*child, "active");
                    break;
                        
                    case CDP1851_PRINTER_FUNC_ERROR:
                        computerConfiguration.cdp1851PrinterConfiguration.error.bitNumber = bit;
                        computerConfiguration.cdp1851PrinterConfiguration.error.portNumber = port;
                        computerConfiguration.cdp1851PrinterConfiguration.error.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_PAPER_OUT:
                        computerConfiguration.cdp1851PrinterConfiguration.paperOut.bitNumber = bit;
                        computerConfiguration.cdp1851PrinterConfiguration.paperOut.portNumber = port;
                        computerConfiguration.cdp1851PrinterConfiguration.paperOut.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_BUSY:
                        computerConfiguration.cdp1851PrinterConfiguration.busy.bitNumber = bit;
                        computerConfiguration.cdp1851PrinterConfiguration.busy.portNumber = port;
                        computerConfiguration.cdp1851PrinterConfiguration.busy.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_ACK:
                        computerConfiguration.cdp1851PrinterConfiguration.ack.bitNumber = bit;
                        computerConfiguration.cdp1851PrinterConfiguration.ack.portNumber = port;
                        computerConfiguration.cdp1851PrinterConfiguration.ack.active = (int)parseXml_Number(*child, "active");
                    break;
                }
            break;
                
            case TAG_RDY:
                computerConfiguration.cdp1851PrinterConfiguration.portRdyFunction[port] = get_Cdp1851_Printer_function(child->GetNodeContent());
                
                mask = 0x10;
                if (port == 1)
                    mask = 0x40;
                switch (computerConfiguration.cdp1851PrinterConfiguration.portStrobeFunction[port])
                {
                    case CDP1851_PRINTER_FUNC_ACK:
                        computerConfiguration.cdp1851PrinterConfiguration.ackMask = mask;
                        computerConfiguration.cdp1851PrinterConfiguration.ack.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_BUSY:
                        computerConfiguration.cdp1851PrinterConfiguration.busyMask = mask;
                        computerConfiguration.cdp1851PrinterConfiguration.busy.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_SELECT_IN:
                        computerConfiguration.cdp1851PrinterConfiguration.selectInMask = mask;
                        computerConfiguration.cdp1851PrinterConfiguration.selectIn.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_ERROR:
                        computerConfiguration.cdp1851PrinterConfiguration.errorMask = mask;
                        computerConfiguration.cdp1851PrinterConfiguration.error.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_PAPER_OUT:
                        computerConfiguration.cdp1851PrinterConfiguration.paperOutMask = mask;
                        computerConfiguration.cdp1851PrinterConfiguration.paperOut.active = (int)parseXml_Number(*child, "active");
                    break;
                }
            break;

            case TAG_STROBE:
                computerConfiguration.cdp1851PrinterConfiguration.portStrobeFunction[port] = get_Cdp1851_Printer_function(child->GetNodeContent());
                
                mask = 0x20;
                if (port == 1)
                    mask = 0x80;
                switch (computerConfiguration.cdp1851PrinterConfiguration.portStrobeFunction[port])
                {
                    case CDP1851_PRINTER_FUNC_ACK:
                        computerConfiguration.cdp1851PrinterConfiguration.ackMask = mask;
                        computerConfiguration.cdp1851PrinterConfiguration.ack.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_BUSY:
                        computerConfiguration.cdp1851PrinterConfiguration.busyMask = mask;
                        computerConfiguration.cdp1851PrinterConfiguration.busy.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_SELECT_IN:
                        computerConfiguration.cdp1851PrinterConfiguration.selectInMask = mask;
                        computerConfiguration.cdp1851PrinterConfiguration.selectIn.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_ERROR:
                        computerConfiguration.cdp1851PrinterConfiguration.errorMask = mask;
                        computerConfiguration.cdp1851PrinterConfiguration.error.active = (int)parseXml_Number(*child, "active");
                    break;

                    case CDP1851_PRINTER_FUNC_PAPER_OUT:
                        computerConfiguration.cdp1851PrinterConfiguration.paperOutMask = mask;
                        computerConfiguration.cdp1851PrinterConfiguration.paperOut.active = (int)parseXml_Number(*child, "active");
                    break;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

int XmlParser::get_Cdp1851_Printer_function(wxString function)
{
    wxString functionList[]=
    {
        "latch",
        "io",
        "init",
        "select_out",
        "strobe",
        "auto_lf",
        "select_in",
        "error",
        "paper_out",
        "ack",
        "busy",
        "undefined"
    };

    int tagTypeInt = 0;
    while (tagTypeInt != CDP1851_PRINTER_FUNC_NONE && functionList[tagTypeInt] != function)
        tagTypeInt++;
    
    return tagTypeInt;
}

void XmlParser::parseXml_Cdp1851(wxXmlNode &node, bool windowOn, int connection)
{
    Cdp1851Configuration cdp1851;
    
    cdp1851.windowOpen = windowOn;

    wxString tagList[]=
    {
        "out",
        "in",
        "ef",
        "pos",
        "init",
        "iogroup",
        "int",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_POS,
        TAG_INIT,
        TAG_IOGROUP,
        TAG_INTERRUPT,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString position, iogroup;
    size_t ioGroupNumber = 0;

    cdp1851.ioGroupVector.clear();
    cdp1851.writePortA = init_IoPort();
    cdp1851.writePortB = init_IoPort();
    cdp1851.readPortA = init_IoPort();
    cdp1851.readPortB = init_IoPort();
    cdp1851.efaRdy = init_EfFlag();
    cdp1851.efbRdy = init_EfFlag();
    cdp1851.efIrq = init_EfFlag();
    cdp1851.initPortA = 0;
    cdp1851.initPortB = 0;
    cdp1851.picInterrupt = 0;
    cdp1851.connection = connection;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "a")
                    cdp1851.writePortA = parseXml_IoPort(*child, CDP1851_WRITE_A_OUT);
                if (child->GetAttribute("type", wxEmptyString) == "b")
                    cdp1851.writePortB = parseXml_IoPort(*child, CDP1851_WRITE_B_OUT);
                if (child->GetAttribute("type", wxEmptyString) == "control")
                    cdp1851.writeControl = parseXml_IoPort(*child, CDP1851_WRITE_CONTROL_OUT);
            break;
                
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "a")
                    cdp1851.readPortA = parseXml_IoPort(*child, CDP1851_READ_A_OUT);
                if (child->GetAttribute("type", wxEmptyString) == "b")
                    cdp1851.readPortB = parseXml_IoPort(*child, CDP1851_READ_B_OUT);
                if (child->GetAttribute("type", wxEmptyString) == "status")
                    cdp1851.readStatus = parseXml_IoPort(*child, CDP1851_READ_STATUS_IN);
            break;
                
            case TAG_EF:
                if (child->GetAttribute("type", wxEmptyString) == "a")
                    cdp1851.efaRdy = parseXml_EfFlag(*child, CDP1851_A_EF);
                if (child->GetAttribute("type", wxEmptyString) == "b")
                    cdp1851.efbRdy = parseXml_EfFlag(*child, CDP1851_B_EF);
                if (child->GetAttribute("type", wxEmptyString) == "irq")
                    cdp1851.efIrq = parseXml_EfFlag(*child, CDP1851_IRQ);
            break;

            case TAG_POS:
                position = child->GetNodeContent();
                cdp1851.defaultPos.x = (int)getNextHexDec(&position);
                cdp1851.defaultPos.y = (int)getNextHexDec(&position);
                if (cdp1851.defaultPos.x != -1)
                    cdp1851.defaultPos.x += defaultFrontPanelX_;
                if (cdp1851.defaultPos.y != -1)
                    cdp1851.defaultPos.y += defaultFrontPanelY_;
            break;

            case TAG_INIT:
                if (child->GetAttribute("type", wxEmptyString) == "a")
                    cdp1851.initPortA = (Byte)parseXml_Number(*child);
                if (child->GetAttribute("type", wxEmptyString) == "b")
                    cdp1851.initPortB = (Byte)parseXml_Number(*child);
            break;
                
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    cdp1851.ioGroupVector.resize(ioGroupNumber+1);
                    cdp1851.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_INTERRUPT:
                cdp1851.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    computerConfiguration.cdp1851Configuration.push_back(cdp1851);
}

void XmlParser::parseXml_Cdp1852(wxXmlNode &node, bool windowOn)
{
    Cdp1852Configuration cdp1852;
    
    cdp1852.windowOpen = windowOn;

    wxString tagList[]=
    {
        "out",
        "in",
        "ef",
        "pos",
        "iogroup",
        "int",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_POS,
        TAG_IOGROUP,
        TAG_INTERRUPT,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString position, iogroup;
    size_t ioGroupNumber = 0;

    cdp1852.ioGroupVector.clear();
    cdp1852.writePort = init_IoPort();
    cdp1852.readPort = init_IoPort();
    cdp1852.efStb = init_EfFlag();
    cdp1852.picInterrupt = 0;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                cdp1852.writePort = parseXml_IoPort(*child, CDP1852_WRITE_OUT);
            break;
                
            case TAG_IN:
                cdp1852.readPort = parseXml_IoPort(*child, CDP1852_READ_IN);
            break;
                
            case TAG_EF:
                cdp1852.efStb = parseXml_EfFlag(*child, CDP1852_EF);
            break;

            case TAG_POS:
                position = child->GetNodeContent();
                cdp1852.defaultPos.x = (int)getNextHexDec(&position);
                cdp1852.defaultPos.y = (int)getNextHexDec(&position);
                if (cdp1852.defaultPos.x != -1)
                    cdp1852.defaultPos.x += defaultFrontPanelX_;
                if (cdp1852.defaultPos.y != -1)
                    cdp1852.defaultPos.y += defaultFrontPanelY_;
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    cdp1852.ioGroupVector.resize(ioGroupNumber+1);
                    cdp1852.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_INTERRUPT:
                cdp1852.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    computerConfiguration.cdp1852Configuration.push_back(cdp1852);
}

void XmlParser::parseXml_Cdp1854(wxXmlNode &node, int connection)
{
    Cdp1854Configuration cdp1854;

    wxString tagList[]=
    {
        "in",
        "out",
        "ef",
        "int",
        "serialport",
        "baud",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IN,
        TAG_OUT,
        TAG_EF,
        TAG_INTERRUPT,
        TAG_SERIALPORT,
        TAG_BAUD,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    int baud, number;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    cdp1854.ioGroupVector.clear();
    cdp1854.in = init_IoPort();
    cdp1854.status = init_IoPort();
    cdp1854.out = init_IoPort();
    cdp1854.control = init_IoPort();
    cdp1854.ef = init_EfFlag();
    cdp1854.efInterrupt = init_EfFlag();
    cdp1854.interrupt = false;

    cdp1854.baudR = 4;
    cdp1854.baudT = 4;
    cdp1854.baudCorrectionR = 0.5;
    cdp1854.baudCorrectionT = 0.5;
    cdp1854.connection = connection;
    cdp1854.picInterrupt = 0;
    cdp1854.threUnchangedAtControl = true;
    cdp1854.busyPolarity = false;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "register")
                    cdp1854.in = parseXml_IoPort(*child, UART1854_READ_RECEIVER_IN);
                if (child->GetAttribute("type", wxEmptyString) == "status")
                {
                    cdp1854.status = parseXml_IoPort(*child, UART1854_READ_STATUS_IN);
                    if (child->GetAttribute("busy", wxEmptyString) == "rev")
                        cdp1854.busyPolarity = true;
                }
            break;

            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "register")
                    cdp1854.out = parseXml_IoPort(*child, UART1854_LOAD_TRANSMITTER_OUT);
                if (child->GetAttribute("type", wxEmptyString) == "control")
                    cdp1854.control = parseXml_IoPort(*child, UART1854_LOAD_CONTROL_OUT);
                if (child->GetAttribute("thre", wxEmptyString) == "unchanged")
                    cdp1854.threUnchangedAtControl = true;
            break;
                
            case TAG_EF:
                if (child->GetAttribute("type", wxEmptyString) == "int")
                    cdp1854.efInterrupt = parseXml_EfFlag(*child, UART1854_EF_INTERRUPT);
                else
                    cdp1854.ef = parseXml_EfFlag(*child, UART1854_EF);
            break;
                
            case TAG_INTERRUPT:
                cdp1854.interrupt = true;
                cdp1854.picInterrupt = (int)parseXml_Number(*child);
            break;

/*            case TAG_SERIALPORT:
                cdp1854.serialPort = child->GetNodeContent();
            break;*/

            case TAG_BAUD:
                baud = (int)parseXml_Number(*child);
                number = 0;
                while (baud < parserBaudRateValue_[number] && parserBaudRateValue_[number] != 50)
                    number++;
                if (child->GetAttribute("type", wxEmptyString) == "receive")
                    cdp1854.baudR = number;
                if (child->GetAttribute("type", wxEmptyString) == "transmit")
                    cdp1854.baudT = number;
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    cdp1854.ioGroupVector.resize(ioGroupNumber+1);
                    cdp1854.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    
    computerConfiguration.cdp1854Configuration.push_back(cdp1854);
}

void XmlParser::parseXml_Cdp1855(wxXmlNode &node)
{
    computerConfiguration.cdp1855Configuration.defined = true;
    
    wxString tagList[]=
    {
        "out",
        "in",
        "io",
        "ef",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_IO,
        TAG_EF,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.cdp1855Configuration.ioGroupVector.clear();
    computerConfiguration.cdp1855Configuration.x = init_IoPort();
    computerConfiguration.cdp1855Configuration.y = init_IoPort();
    computerConfiguration.cdp1855Configuration.z = init_IoPort();
    computerConfiguration.cdp1855Configuration.control = init_IoPort();
    computerConfiguration.cdp1855Configuration.status = init_IoPort();
    computerConfiguration.cdp1855Configuration.ef = init_EfFlag();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "control")
                    computerConfiguration.cdp1855Configuration.control = parseXml_IoPort(*child, MDU_CONTROL);
             break;
                
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "status")
                    computerConfiguration.cdp1855Configuration.status = parseXml_IoPort(*child, MDU_STATUS);
            break;

            case TAG_IO:
                if (child->GetAttribute("type", wxEmptyString) == "x")
                    computerConfiguration.cdp1855Configuration.x = parseXml_IoPort(*child, MDU_X);
                if (child->GetAttribute("type", wxEmptyString) == "y")
                    computerConfiguration.cdp1855Configuration.y = parseXml_IoPort(*child, MDU_Y);
                if (child->GetAttribute("type", wxEmptyString) == "z")
                    computerConfiguration.cdp1855Configuration.z = parseXml_IoPort(*child, MDU_Z);
            break;

            case TAG_EF:
                computerConfiguration.cdp1855Configuration.ef = parseXml_EfFlag(*child, MDU_EF);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.cdp1855Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.cdp1855Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Cdp1877(wxXmlNode &node)
{
    Cdp1877Configuration cdp1877;
    
    wxString tagList[]=
    {
        "out",
        "in",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    cdp1877.ioGroupVector.clear();
    cdp1877.writeMien = init_IoPort();
    cdp1877.readStatus = init_IoPort();
    cdp1877.readPolling = init_IoPort();
    cdp1877.readVector = init_IoPort();
    cdp1877.readIrq = init_IoPort();
    cdp1877.writeMask = init_IoPort();
    cdp1877.writeControl = init_IoPort();
    cdp1877.writePage = init_IoPort();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "mien")
                    cdp1877.writeMien = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "mask")
                    cdp1877.writeMask = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "control")
                    cdp1877.writeControl = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "page")
                    cdp1877.writePage = parseXml_IoPort(*child);
            break;
                
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "irq")
                    cdp1877.readIrq = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "status")
                    cdp1877.readStatus = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "polling")
                    cdp1877.readPolling = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "vector")
                    cdp1877.readVector = parseXml_IoPort(*child);
            break;
                

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    cdp1877.ioGroupVector.resize(ioGroupNumber+1);
                    cdp1877.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    computerConfiguration.cdp1877Configuration.push_back(cdp1877);
}

void XmlParser::parseXml_AmiIntController(wxXmlNode &node)
{
    AmiIntControllerConfiguration amiIntController;
    
    wxString tagList[]=
    {
        "register",
        "cause_multiplier",
        "sources",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_REGISTER,
        TAG_CAUSE_MULTIPLIER,
        TAG_SOURCES,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    amiIntController.defined = true;
    amiIntController.causeRegister = 0;
    amiIntController.causeRegisterMask = 0xFFFF;
    amiIntController.causeMultiplier = 4;
    amiIntController.numberOfSources = 6;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_REGISTER:
            {
                wxString content = child->GetNodeContent();
                amiIntController.causeRegister = (Word)(getNextHexDec(&content) & 0xffff);
                if (child->HasAttribute("addressmask"))
                {
                    wxString maskStr = child->GetAttribute("addressmask", wxEmptyString);
                    amiIntController.causeRegisterMask = (Word)(getNextHexDec(&maskStr) & 0xffff);
                }
            }
            break;

            case TAG_CAUSE_MULTIPLIER:
            {
                wxString content = child->GetNodeContent();
                amiIntController.causeMultiplier = (int)(getNextHexDec(&content) & 0xff);
            }
            break;

            case TAG_SOURCES:
            {
                wxString content = child->GetNodeContent();
                amiIntController.numberOfSources = (int)(getNextHexDec(&content) & 0xff);
                if (amiIntController.numberOfSources > AMI_INT_MAX_SOURCES)
                    amiIntController.numberOfSources = AMI_INT_MAX_SOURCES;
            }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    computerConfiguration.amiIntControllerConfiguration = amiIntController;
}

void XmlParser::parseXml_Cdp1878(wxXmlNode &node)
{
    Cdp1878Configuration cdp1878;

    cdp1878.defined = true;
    
    wxString tagList[]=
    {
        "out",
        "in",
        "io",
        "ef",
        "clock",
        "int",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_IO,
        TAG_EF,
        TAG_CLOCK,
        TAG_INTERRUPT,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    cdp1878.ioGroupVector.clear();
    cdp1878.counterHighA = init_IoPort();
    cdp1878.counterLowA = init_IoPort();
    cdp1878.counterHighB = init_IoPort();
    cdp1878.counterLowB = init_IoPort();
    cdp1878.controlA = init_IoPort();
    cdp1878.controlB = init_IoPort();
    cdp1878.interruptA = init_IoPort();
    cdp1878.interruptB = init_IoPort();
    cdp1878.ef = init_EfFlag();
    cdp1878.picInterrupt = 0;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                if (child->GetAttribute("counter", wxEmptyString) == "a")
                {
                    if (child->GetAttribute("type", wxEmptyString) == "control")
                        cdp1878.controlA = parseXml_IoPort(*child, TIMER_CONTROL_A);
                }
                if (child->GetAttribute("counter", wxEmptyString) == "b")
                {
                    if (child->GetAttribute("type", wxEmptyString) == "control")
                        cdp1878.controlB = parseXml_IoPort(*child, TIMER_CONTROL_B);
                }
             break;
                
            case TAG_IN:
                if (child->GetAttribute("counter", wxEmptyString) == "a")
                {
                    if (child->GetAttribute("type", wxEmptyString) == "interrupt")
                        cdp1878.interruptA = parseXml_IoPort(*child, TIMER_INTERRUPT);
                }
                if (child->GetAttribute("counter", wxEmptyString) == "b")
                {
                    if (child->GetAttribute("type", wxEmptyString) == "interrupt")
                        cdp1878.interruptB = parseXml_IoPort(*child, TIMER_INTERRUPT);
                }
            break;

            case TAG_IO:
                if (child->GetAttribute("counter", wxEmptyString) == "a")
                {
                    if (child->GetAttribute("type", wxEmptyString) == "low")
                        cdp1878.counterLowA = parseXml_IoPort(*child, TIMER_COUNTER_LOW_A);
                    if (child->GetAttribute("type", wxEmptyString) == "high")
                        cdp1878.counterHighA = parseXml_IoPort(*child, TIMER_COUNTER_HIGH_A);
                }
                if (child->GetAttribute("counter", wxEmptyString) == "b")
                {
                    if (child->GetAttribute("type", wxEmptyString) == "low")
                        cdp1878.counterLowB = parseXml_IoPort(*child, TIMER_COUNTER_LOW_B);
                    if (child->GetAttribute("type", wxEmptyString) == "high")
                        cdp1878.counterHighB = parseXml_IoPort(*child, TIMER_COUNTER_HIGH_B);
                }
            break;

            case TAG_EF:
                cdp1878.ef = parseXml_EfFlag(*child, TIMER_EF);
            break;

            case TAG_CLOCK:
                if (child->GetAttribute("counter", wxEmptyString) == "a")
                    cdp1878.clockA = getDouble(child->GetNodeContent(), childName, 500, "500", false);
                if (child->GetAttribute("counter", wxEmptyString) == "b")
                    cdp1878.clockB = getDouble(child->GetNodeContent(), childName, 500, "500", false);
            break;
                
            case TAG_INTERRUPT:
                cdp1878.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    cdp1878.ioGroupVector.resize(ioGroupNumber+1);
                    cdp1878.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    computerConfiguration.cdp1878Configuration.push_back(cdp1878);
}

void XmlParser::parseXml_Cd4536b(wxXmlNode &node)
{
    Cd4536bConfiguration cd4536bIo;
    
    wxString tagList[]=
    {
        "out",
        "ef",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_EF,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    cd4536bIo.ioGroupVector.clear();
    cd4536bIo.writeControl = init_IoPort();
    cd4536bIo.ef = init_EfFlag();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                cd4536bIo.writeControl = parseXml_IoPort(*child, CD4536B_WRITE_OUT);
            break;
                
            case TAG_EF:
                cd4536bIo.ef = parseXml_EfFlag(*child, CD4536B_EF);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    cd4536bIo.ioGroupVector.resize(ioGroupNumber+1);
                    cd4536bIo.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    computerConfiguration.cd4536bConfiguration.push_back(cd4536bIo);
}

void XmlParser::parseXml_Mm57109(wxXmlNode &node)
{
    computerConfiguration.mm57109Configuration.defined = true;
    
    wxString tagList[]=
    {
        "out",
        "in",
        "ef",
        "clock",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_CLOCK,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.mm57109Configuration.ioGroupVector.clear();
    computerConfiguration.mm57109Configuration.input = init_IoPort();
    computerConfiguration.mm57109Configuration.output = init_IoPort();
    computerConfiguration.mm57109Configuration.ef = init_EfFlag();
    computerConfiguration.mm57109Configuration.clock = 0.4;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                computerConfiguration.mm57109Configuration.output = parseXml_IoPort(*child, MM_OUTPUT);
            break;
                
            case TAG_IN:
                computerConfiguration.mm57109Configuration.input = parseXml_IoPort(*child, MM_INPUT);
            break;

            case TAG_EF:
                computerConfiguration.mm57109Configuration.ef = parseXml_EfFlag(*child, MM_EF);
            break;

		case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.mm57109Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.mm57109Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_CLOCK:
                computerConfiguration.mm57109Configuration.clock = getDouble(child->GetNodeContent(), childName, 500, "500", false);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Scn2671(wxXmlNode &node, int connection)
{
    Scn2671Configuration scn2671;

    wxString tagList[]=
    {
        "io",
        "in",
        "out",
        "int",
        "keydef",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IO,
        TAG_IN,
        TAG_OUT,
        TAG_INTERRUPT,
        TAG_KEYDEF,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt, textEfKeyInt;
    wxString iogroup, keyText;
    size_t ioGroupNumber = 0;

    scn2671.ioGroupVector.clear();
    scn2671.command = init_IoPort();
    scn2671.isr = init_IoPort();
    scn2671.cmr = init_IoPort();
    scn2671.txhr = init_IoPort();
    scn2671.rxhr = init_IoPort();
    scn2671.brr = init_IoPort();
    scn2671.csr = init_IoPort();
    scn2671.imr = init_IoPort();
    scn2671.kmr = init_IoPort();
    scn2671.khr = init_IoPort();
    scn2671.ksr = init_IoPort();
    scn2671.commandMisc = init_IoPort();

    scn2671.interrupt = false;

    scn2671.baudR = 4;
    scn2671.baudT = 4;
    scn2671.baudCorrectionR = 0.5;
    scn2671.baudCorrectionT = 0.5;
    scn2671.connection = connection;
    scn2671.picInterrupt = 0;

    scn2671.vt4801coding = false;

    for (int i=0; i<LAST_MATRIX_TEXT_KEY; i++)
    {
        scn2671.textKey[i].keyValue = 0;
        scn2671.textKey[i].ctrlValue = 0;
        scn2671.textKey[i].shiftValue = 0;
    }

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IO:
                if (child->GetAttribute("type", wxEmptyString) == "cmr")
                    scn2671.cmr = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "imr")
                    scn2671.imr = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "kmr")
                    scn2671.kmr = parseXml_IoPort(*child);
            break;

            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "command")
                    scn2671.command = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "txhr")
                    scn2671.txhr = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "brr")
                    scn2671.brr = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "command_misc")
                    scn2671.commandMisc = parseXml_IoPort(*child);
            break;
                
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "isr")
                    scn2671.isr = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "rxhr")
                    scn2671.rxhr = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "csr")
                    scn2671.csr = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "khr")
                    scn2671.khr = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "ksr")
                    scn2671.ksr = parseXml_IoPort(*child);
            break;

            case TAG_INTERRUPT:
                scn2671.interrupt = true;
                scn2671.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_KEYDEF:
                if (child->GetAttribute("type", wxEmptyString) == "text")
                {
                    keyText = child->GetNodeContent();
                    textEfKeyInt = 0;
                    while (textKeyList[textEfKeyInt] != "undefined")
                    {
                        if (keyText == textKeyList[textEfKeyInt])
                        {
                            scn2671.textKey[textEfKeyInt].keyValue = (int)parseXml_Number(*child, "value");
                            if (child->GetAttribute("vt", wxEmptyString) == "ctrl")
                                scn2671.textKey[textEfKeyInt].ctrlValue = 1;
                            if (child->GetAttribute("vt", wxEmptyString) == "shift")
                                scn2671.textKey[textEfKeyInt].shiftValue = 1;
                       }
                        textEfKeyInt++;
                    }
                }
                if (child->GetAttribute("type", wxEmptyString) == "vt4801")
                {
	                scn2671.vt4801coding = true;
                }
            break;
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    scn2671.ioGroupVector.resize(ioGroupNumber+1);
                    scn2671.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    
    computerConfiguration.scn2671Configuration.push_back(scn2671);
}

void XmlParser::parseXml_SerialVt(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "font",
        "wav",
        "dirname",
        "out",
        "ef",
        "int",
        "q",
        "serialport",
        "baud",
        "backspace",
        "characters",
        "power",
        "bits",
        "parity",
        "parity_sense",
        "interlace",
        "newline",
        "wrap",
        "shift3",
        "xon_xoff",
        "ansi_vt52",
        "key_click",
        "bell",
        "frequency",
        "cursor",
        "screen",
        "repeat",
        "scroll",
        "echo",
        "border",
        "pos",
        "color",
        "caps",
        "show",
        "iogroup",
        "blocking_write",
        "stopbit",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FONT,
        TAG_WAV,
        TAG_DIRNAME,
        TAG_OUT,
        TAG_EF,
        TAG_INTERRUPT,
        TAG_Q,
        TAG_SERIALPORT,
        TAG_BAUD,
        TAG_BACKSPACE,
        TAG_CHARACTERS,
        TAG_POWER,
        TAG_BITS,
        TAG_PARITY,
        TAG_PARITY_SENSE,
        TAG_INTERLACE,
        TAG_NEW_LINE,
        TAG_WRAP_AROUND,
        TAG_SHIFT_3,
        TAG_XON_XOFF,
        TAG_ANSI_VT52,
        TAG_KEY_CLICK,
        TAG_BELL,
        TAG_FREQUENCY,
        TAG_CURSOR,
        TAG_SCREEN,
        TAG_REPEAT,
        TAG_SCROLL,
        TAG_ECHO,
        TAG_BORDER,
        TAG_POS,
        TAG_COLOR,
        TAG_CAPS,
        TAG_SHOW,
        TAG_IOGROUP,
        TAG_BLOCKING_WRITE,
        TAG_STOPBIT,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    int baud, number, red, green, blue, xpos, ypos;
    long width, height;
    wxString color, position, iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.videoTerminalConfiguration.ioGroupVector.clear();
    computerConfiguration.videoTerminalConfiguration.output = init_IoPort();
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].charactersPerRow = 80;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = 8;
    computerConfiguration.videoTerminalConfiguration.defaultCharacterWidth = 10;
    computerConfiguration.videoTerminalConfiguration.backSpaceCharacter = 8;
#if defined(__ARM64__)
    computerConfiguration.videoTerminalConfiguration.externalBlockingWrite = true;
#else
    computerConfiguration.videoTerminalConfiguration.externalBlockingWrite = false;
#endif
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].stopBit = 1;

    bitset<32> SetUpFeature;
    if (computerConfiguration.videoTerminalConfiguration.type == VT52)
        SetUpFeature = computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt52SetUpFeature;
    if (computerConfiguration.videoTerminalConfiguration.type == VT100)
        SetUpFeature = computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt100SetUpFeature;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_FONT:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomFileName = child->GetNodeContent();
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_CHAR_ROM] = true;
            break;

            case TAG_WAV:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavFileName = child->GetNodeContent();
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_WAV_FILE] = true;
            break;

            case TAG_DIRNAME:
                if (child->GetAttribute("type", wxEmptyString) == "font")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomDirectory = dataDir_ + child->GetNodeContent();
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomDirectory.Right(1) != pathSeparator_)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomDirectory += pathSeparator_;
                }
                if (child->GetAttribute("type", wxEmptyString) == "wav")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavDirectory = dataDir_ + child->GetNodeContent();
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavDirectory.Right(1) != pathSeparator_)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavDirectory += pathSeparator_;
                }
            break;

            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "q")
                {
                    computerConfiguration.videoTerminalConfiguration.qOutput = parseXml_IoPort(*child, VIDEO_TERMINAL_Q_OUT);
                    computerConfiguration.videoTerminalConfiguration.qOutputBitMask = parseXml_Number(*child, "bitmask");
                    if (child->GetAttribute("pol", wxEmptyString) == "rev")
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].reverseQ = 1;
                    else
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].reverseQ = 0;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_Q] = true;
                }
                else
                    computerConfiguration.videoTerminalConfiguration.output = parseXml_IoPort(*child);
            break;
                
            case TAG_EF:
                if (child->GetAttribute("type", wxEmptyString) == "int")
                    computerConfiguration.videoTerminalConfiguration.efInterrupt = parseXml_EfFlag(*child);
                else
                {
                    computerConfiguration.videoTerminalConfiguration.ef = parseXml_EfFlag(*child);
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].efReverse = (computerConfiguration.videoTerminalConfiguration.ef.reverse == 1);
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_EF] = true;
                }
            break;
                
            case TAG_INTERRUPT:
                computerConfiguration.videoTerminalConfiguration.interrupt = true;
                computerConfiguration.videoTerminalConfiguration.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_Q:
                if (child->GetAttribute("pol", wxEmptyString) == "rev")
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].reverseQ = 1;
                else
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].reverseQ = 0;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_Q] = true;
            break;
                
            case TAG_SERIALPORT:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].serialPort = child->GetNodeContent();
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_SERIAL_PORT] = true;
            break;

            case TAG_BAUD:
                baud = (int)parseXml_Number(*child);
                number = 0;
                while (baud < parserBaudRateValue_[number] && parserBaudRateValue_[number] != 50)
                    number++;
                if (child->GetAttribute("type", wxEmptyString) == "receive")
                {
                    computerConfiguration.videoTerminalConfiguration.baudR = number;
                    if (child->HasAttribute("correction"))
                        computerConfiguration.videoTerminalConfiguration.baudCorrectionR = getDouble(child->GetAttribute("correction", wxEmptyString), childName, -1, "", true);
                }
                if (child->GetAttribute("type", wxEmptyString) == "transmit")
                {
                    computerConfiguration.videoTerminalConfiguration.baudT = number;
                    if (child->HasAttribute("correction"))
                        computerConfiguration.videoTerminalConfiguration.baudCorrectionT = getDouble(child->GetAttribute("correction", wxEmptyString), childName, -1, "", true);
                }
            break;

            case TAG_BACKSPACE:
                computerConfiguration.videoTerminalConfiguration.backSpaceCharacter = (int)parseXml_Number(*child);
            break;
                
            case TAG_CHARACTERS:
                if (child->GetNodeContent() == "132")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].charactersPerRow = 132;
                    computerConfiguration.videoTerminalConfiguration.defaultCharacterWidth = 8;
                }
                if (child->GetNodeContent() == "64")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].charactersPerRow = 64;
                    computerConfiguration.videoTerminalConfiguration.defaultCharacterWidth = 10;
                }
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_CHARACTERS] = true;
            break;

            case TAG_POWER:
                if (child->GetNodeContent() == "60")
                    SetUpFeature[VTPOWER] = 0;
                if (child->GetNodeContent() == "50")
                    SetUpFeature[VTPOWER] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT0] = true;
            break;
                
            case TAG_BITS:
                if (computerConfiguration.videoTerminalConfiguration.external || computerConfiguration.videoTerminalConfiguration.loop_back)
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = (int)parseXml_Number(*child);
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter < 5)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = 5;
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter > 8)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = 8;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BITS_PER_CHARACTER] = true;
                }
                else
                {
                    if (child->GetNodeContent() == "7")
                        SetUpFeature[VTBITS] = 0;
                    if (child->GetNodeContent() == "8")
                        SetUpFeature[VTBITS] = 1;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT1] = true;
                }
            break;
                
            case TAG_PARITY:
                if (child->GetNodeContent() == "off")
                {
                    SetUpFeature[VTPARITY] = 0;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].parity = false;
                }
                if (child->GetNodeContent() == "on")
                {
                    SetUpFeature[VTPARITY] = 1;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].parity = true;
                }
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT2] = true;
            break;
                
            case TAG_PARITY_SENSE:
                if (child->GetNodeContent() == "odd")
                {
                    SetUpFeature[VTPARITYSENSE] = 0;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].paritySense = false;
                }
                if (child->GetNodeContent() == "even")
                {
                    SetUpFeature[VTPARITYSENSE] = 1;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].paritySense = true;
                }
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT3] = true;
            break;
                
            case TAG_INTERLACE:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTINTERLACE] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTINTERLACE] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT4] = true;
            break;
                
            case TAG_NEW_LINE:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTNEWLINE] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTNEWLINE] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT5] = true;
            break;
                
            case TAG_WRAP_AROUND:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTWRAPAROUND] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTWRAPAROUND] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT6] = true;
            break;

            case TAG_SHIFT_3:
                if (child->GetNodeContent() == "uk")
                    SetUpFeature[VTUSASCII] = 0;
                if (child->GetNodeContent() == "us")
                    SetUpFeature[VTUSASCII] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT7] = true;
            break;
                
            case TAG_XON_XOFF:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTAUTOXON] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTAUTOXON] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT8] = true;
            break;

            case TAG_ANSI_VT52:
                if (child->GetNodeContent() == "vt52")
                    SetUpFeature[VTANSI] = 0;
                if (child->GetNodeContent() == "ansi")
                    SetUpFeature[VTANSI] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT9] = true;
            break;

            case TAG_KEY_CLICK:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTKEYCLICK] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTKEYCLICK] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT10] = true;
            break;

            case TAG_BELL:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTBELL] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTBELL] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT11] = true;
            break;

            case TAG_FREQUENCY:
                computerConfiguration.videoTerminalConfiguration.defaultBellFrequency = (int)parseXml_Number(*child);
            break;

            case TAG_CURSOR:
                if (child->GetNodeContent() == "line")
                    SetUpFeature[VTCURSORBLOCK] = 0;
                if (child->GetNodeContent() == "block")
                    SetUpFeature[VTCURSORBLOCK] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT12] = true;
            break;

            case TAG_SCREEN:
                if (child->GetNodeContent() == "dark")
                    SetUpFeature[VTREVERSESCREEN] = 0;
                if (child->GetNodeContent() == "light")
                    SetUpFeature[VTREVERSESCREEN] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT13] = true;
            break;

            case TAG_REPEAT:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTREPEAT] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTREPEAT] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT14] = true;
            break;

            case TAG_SCROLL:
                if (child->GetNodeContent() == "jump")
                    SetUpFeature[VTSMOOTHSCROLL] = 0;
                if (child->GetNodeContent() == "smooth")
                    SetUpFeature[VTSMOOTHSCROLL] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT15] = true;
            break;

            case TAG_ECHO:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTLOCALECHO] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTLOCALECHO] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT16] = true;
            break;

            case TAG_BORDER:
                if (!parseXml_Size(*child, &width, &height))
                {
                    warningText_ += "Incorrect border size";
                    warningText_ += childName;
                    warningText_ += "\n";
                }
                else
                {
                    screenInfo.borderX[VIDEOVT] = (int)width;
                    screenInfo.borderY[VIDEOVT] = (int)height;
                }
            break;

            case TAG_POS:
                position = child->GetNodeContent();
                xpos = (int)getNextHexDec(&position);
                ypos = (int)getNextHexDec(&position);
                if (xpos != -1)
                    xpos += computerConfiguration.videoTerminalConfiguration.defaultX;
                if (ypos != -1)
                    ypos += computerConfiguration.videoTerminalConfiguration.defaultY;
                computerConfiguration.videoTerminalConfiguration.defaultX = xpos;
                computerConfiguration.videoTerminalConfiguration.defaultY = ypos;
            break;

            case TAG_COLOR:
                color = child->GetNodeContent();
                red = (int)getNextHexDec(&color) & 0xff;
                green = (int)getNextHexDec(&color) & 0xff;
                blue = (int)getNextHexDec(&color) & 0xff;
                
                if (child->GetAttribute("type", wxEmptyString) == "fore")
                    screenInfo.defaultColour[COL_VT_FORE].Printf("#%02X%02X%02X", red, green, blue);
                if (child->GetAttribute("type", wxEmptyString) == "back")
                    screenInfo.defaultColour[COL_VT_BACK].Printf("#%02X%02X%02X", red, green, blue);
                if (child->GetAttribute("type", wxEmptyString) == "high")
                    screenInfo.defaultColour[COL_VT_HIGH].Printf("#%02X%02X%02X", red, green, blue);
            break;
                
            case TAG_CAPS:
                computerConfiguration.forceUpperCase = true;
            break;

            case TAG_SHOW:
                if (child->GetNodeContent() == "no")
                    computerConfiguration.videoTerminalConfiguration.show = false;
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.videoTerminalConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.videoTerminalConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_BLOCKING_WRITE:
                if (child->GetNodeContent() == "no")
                    computerConfiguration.videoTerminalConfiguration.externalBlockingWrite = false;
                else
                    computerConfiguration.videoTerminalConfiguration.externalBlockingWrite = true;
            break;

            case TAG_STOPBIT:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].stopBit = getDouble(convertLocale(child->GetNodeContent()), childName, -1, "", false);
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_STOPBITS] = true;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    
    if (computerConfiguration.videoTerminalConfiguration.type == VT52)
        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt52SetUpFeature = SetUpFeature;
    if (computerConfiguration.videoTerminalConfiguration.type == VT100)
        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt100SetUpFeature = SetUpFeature;
}

void XmlParser::parseXml_Scn2671Vt(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "font",
        "wav",
        "dirname",
        "in",
        "out",
        "ef",
        "int",
        "serialport",
        "baud",
        "backspace",
        "characters",
        "power",
        "bits",
        "parity",
        "parity_sense",
        "interlace",
        "newline",
        "wrap",
        "shift3",
        "xon_xoff",
        "ansi_vt52",
        "key_click",
        "bell",
        "frequency",
        "cursor",
        "screen",
        "repeat",
        "scroll",
        "echo",
        "border",
        "pos",
        "color",
        "caps",
        "show",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FONT,
        TAG_WAV,
        TAG_DIRNAME,
        TAG_IN,
        TAG_OUT,
        TAG_EF,
        TAG_INTERRUPT,
        TAG_SERIALPORT,
        TAG_BAUD,
        TAG_BACKSPACE,
        TAG_CHARACTERS,
        TAG_POWER,
        TAG_BITS,
        TAG_PARITY,
        TAG_PARITY_SENSE,
        TAG_INTERLACE,
        TAG_NEW_LINE,
        TAG_WRAP_AROUND,
        TAG_SHIFT_3,
        TAG_XON_XOFF,
        TAG_ANSI_VT52,
        TAG_KEY_CLICK,
        TAG_BELL,
        TAG_FREQUENCY,
        TAG_CURSOR,
        TAG_SCREEN,
        TAG_REPEAT,
        TAG_SCROLL,
        TAG_ECHO,
        TAG_BORDER,
        TAG_POS,
        TAG_COLOR,
        TAG_CAPS,
        TAG_SHOW,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    int baud, number, red, green, blue, xpos, ypos;
    long width, height;
    wxString color, position, iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.videoTerminalConfiguration.ioGroupVector.clear();
    computerConfiguration.videoTerminalConfiguration.ef = init_EfFlag();
    computerConfiguration.videoTerminalConfiguration.efInterrupt = init_EfFlag();
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].charactersPerRow = 80;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = 8;
    computerConfiguration.videoTerminalConfiguration.defaultCharacterWidth = 10;
    computerConfiguration.videoTerminalConfiguration.interrupt = false;
    computerConfiguration.videoTerminalConfiguration.uartOut = init_IoPort();
    computerConfiguration.videoTerminalConfiguration.uartControl = init_IoPort();
    computerConfiguration.videoTerminalConfiguration.uartIn = init_IoPort();
    computerConfiguration.videoTerminalConfiguration.uartStatus = init_IoPort();
    computerConfiguration.videoTerminalConfiguration.backSpaceCharacter = 8;
    computerConfiguration.videoTerminalConfiguration.threUnchangedAtControl = false;
    computerConfiguration.videoTerminalConfiguration.busyPolarity = false;
    
    computerConfiguration.videoTerminalConfiguration.picInterrupt = 0;

    bitset<32> SetUpFeature;
    if (computerConfiguration.videoTerminalConfiguration.type == VT52)
        SetUpFeature = computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt52SetUpFeature;
    if (computerConfiguration.videoTerminalConfiguration.type == VT100)
        SetUpFeature = computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt100SetUpFeature;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_FONT:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomFileName = child->GetNodeContent();
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_CHAR_ROM] = true;
            break;

            case TAG_WAV:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavFileName = child->GetNodeContent();
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_WAV_FILE] = true;
            break;

            case TAG_DIRNAME:
                if (child->GetAttribute("type", wxEmptyString) == "font")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomDirectory = dataDir_ + child->GetNodeContent();
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomDirectory.Right(1) != pathSeparator_)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomDirectory += pathSeparator_;
                }
                if (child->GetAttribute("type", wxEmptyString) == "wav")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavDirectory = dataDir_ + child->GetNodeContent();
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavDirectory.Right(1) != pathSeparator_)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavDirectory += pathSeparator_;
                }
            break;
                
            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "register")
                    computerConfiguration.videoTerminalConfiguration.uartIn = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "status")
                {
                    computerConfiguration.videoTerminalConfiguration.uartStatus = parseXml_IoPort(*child);
                    if (child->GetAttribute("busy", wxEmptyString) == "rev")
                        computerConfiguration.videoTerminalConfiguration.busyPolarity = true;
                }
            break;

            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "register")
                    computerConfiguration.videoTerminalConfiguration.uartOut = parseXml_IoPort(*child);
                if (child->GetAttribute("type", wxEmptyString) == "control")
                    computerConfiguration.videoTerminalConfiguration.uartControl = parseXml_IoPort(*child);
                if (child->GetAttribute("thre", wxEmptyString) == "unchanged")
                    computerConfiguration.videoTerminalConfiguration.threUnchangedAtControl = true;
            break;
                
            case TAG_EF:
                if (child->GetAttribute("type", wxEmptyString) == "int")
                    computerConfiguration.videoTerminalConfiguration.efInterrupt = parseXml_EfFlag(*child);
                else
                {
                    computerConfiguration.videoTerminalConfiguration.ef = parseXml_EfFlag(*child);
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_EF] = true;
                }
            break;
                
            case TAG_INTERRUPT:
                computerConfiguration.videoTerminalConfiguration.interrupt = true;
                computerConfiguration.videoTerminalConfiguration.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_SERIALPORT:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].serialPort = child->GetNodeContent();
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_SERIAL_PORT] = true;
            break;

            case TAG_BAUD:
                baud = (int)parseXml_Number(*child);
                number = 0;
                while (baud < parserBaudRateValue_[number] && parserBaudRateValue_[number] != 50)
                    number++;
                if (child->GetAttribute("type", wxEmptyString) == "receive")
                    computerConfiguration.videoTerminalConfiguration.baudR = number;
                if (child->GetAttribute("type", wxEmptyString) == "transmit")
                    computerConfiguration.videoTerminalConfiguration.baudT = number;
            break;

            case TAG_BACKSPACE:
                computerConfiguration.videoTerminalConfiguration.backSpaceCharacter = (int)parseXml_Number(*child);
            break;
                
            case TAG_CHARACTERS:
                if (child->GetNodeContent() == "132")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].charactersPerRow = 132;
                    computerConfiguration.videoTerminalConfiguration.defaultCharacterWidth = 8;
                }
                if (child->GetNodeContent() == "64")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].charactersPerRow = 64;
                    computerConfiguration.videoTerminalConfiguration.defaultCharacterWidth = 10;
                }
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_CHARACTERS] = true;
            break;
                
            case TAG_POWER:
                if (child->GetNodeContent() == "60")
                    SetUpFeature[VTPOWER] = 0;
                if (child->GetNodeContent() == "50")
                    SetUpFeature[VTPOWER] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT0] = true;
            break;
                
            case TAG_BITS:
                if (computerConfiguration.videoTerminalConfiguration.external || computerConfiguration.videoTerminalConfiguration.loop_back)
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = (int)parseXml_Number(*child);
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter < 5)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = 5;
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter > 8)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = 8;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BITS_PER_CHARACTER] = true;
                }
                else
                {
                    if (child->GetNodeContent() == "7")
                        SetUpFeature[VTBITS] = 0;
                    if (child->GetNodeContent() == "8")
                        SetUpFeature[VTBITS] = 1;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT1] = true;
                }
            break;
                
            case TAG_PARITY:
                if (child->GetNodeContent() == "off")
                {
                    SetUpFeature[VTPARITY] = 0;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].parity = false;
                }
                if (child->GetNodeContent() == "on")
                {
                    SetUpFeature[VTPARITY] = 1;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].parity = true;
                }
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT2] = true;
            break;
                
            case TAG_PARITY_SENSE:
                if (child->GetNodeContent() == "odd")
                {
                    SetUpFeature[VTPARITYSENSE] = 0;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].paritySense = false;
                }
                if (child->GetNodeContent() == "even")
                {
                    SetUpFeature[VTPARITYSENSE] = 1;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].paritySense = true;
                }
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT3] = true;
            break;
                
            case TAG_INTERLACE:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTINTERLACE] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTINTERLACE] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT4] = true;
            break;
                
            case TAG_NEW_LINE:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTNEWLINE] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTNEWLINE] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT5] = true;
            break;
                
            case TAG_WRAP_AROUND:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTWRAPAROUND] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTWRAPAROUND] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT6] = true;
            break;

            case TAG_SHIFT_3:
                if (child->GetNodeContent() == "uk")
                    SetUpFeature[VTUSASCII] = 0;
                if (child->GetNodeContent() == "us")
                    SetUpFeature[VTUSASCII] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT7] = true;
            break;
                
            case TAG_XON_XOFF:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTAUTOXON] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTAUTOXON] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT8] = true;
            break;

            case TAG_ANSI_VT52:
                if (child->GetNodeContent() == "vt52")
                    SetUpFeature[VTANSI] = 0;
                if (child->GetNodeContent() == "ansi")
                    SetUpFeature[VTANSI] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT9] = true;
            break;

            case TAG_KEY_CLICK:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTKEYCLICK] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTKEYCLICK] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT10] = true;
            break;

            case TAG_BELL:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTBELL] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTBELL] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT11] = true;
            break;

            case TAG_FREQUENCY:
                computerConfiguration.videoTerminalConfiguration.defaultBellFrequency = (int)parseXml_Number(*child);
            break;

            case TAG_CURSOR:
                if (child->GetNodeContent() == "line")
                    SetUpFeature[VTCURSORBLOCK] = 0;
                if (child->GetNodeContent() == "block")
                    SetUpFeature[VTCURSORBLOCK] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT12] = true;
            break;

            case TAG_SCREEN:
                if (child->GetNodeContent() == "dark")
                    SetUpFeature[VTREVERSESCREEN] = 0;
                if (child->GetNodeContent() == "light")
                    SetUpFeature[VTREVERSESCREEN] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT13] = true;
            break;

            case TAG_REPEAT:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTREPEAT] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTREPEAT] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT14] = true;
            break;

            case TAG_SCROLL:
                if (child->GetNodeContent() == "jump")
                    SetUpFeature[VTSMOOTHSCROLL] = 0;
                if (child->GetNodeContent() == "smooth")
                    SetUpFeature[VTSMOOTHSCROLL] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT15] = true;
            break;

            case TAG_ECHO:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTLOCALECHO] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTLOCALECHO] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT16] = true;
            break;

            case TAG_BORDER:
                if (!parseXml_Size(*child, &width, &height))
                {
                    warningText_ += "Incorrect border size";
                    warningText_ += childName;
                    warningText_ += "\n";
                }
                else
                {
                    screenInfo.borderX[VIDEOVT] = (int)width;
                    screenInfo.borderY[VIDEOVT] = (int)height;
                }
            break;

            case TAG_POS:
                position = child->GetNodeContent();
                xpos = (int)getNextHexDec(&position);
                ypos = (int)getNextHexDec(&position);
                if (xpos != -1)
                    xpos += computerConfiguration.videoTerminalConfiguration.defaultX;
                if (ypos != -1)
                    ypos += computerConfiguration.videoTerminalConfiguration.defaultY;
                computerConfiguration.videoTerminalConfiguration.defaultX = xpos;
                computerConfiguration.videoTerminalConfiguration.defaultY = ypos;
            break;

            case TAG_COLOR:
                color = child->GetNodeContent();
                red = (int)getNextHexDec(&color) & 0xff;
                green = (int)getNextHexDec(&color) & 0xff;
                blue = (int)getNextHexDec(&color) & 0xff;
                
                if (child->GetAttribute("type", wxEmptyString) == "fore")
                    screenInfo.defaultColour[COL_VT_FORE].Printf("#%02X%02X%02X", red, green, blue);
                if (child->GetAttribute("type", wxEmptyString) == "back")
                    screenInfo.defaultColour[COL_VT_BACK].Printf("#%02X%02X%02X", red, green, blue);
                if (child->GetAttribute("type", wxEmptyString) == "high")
                    screenInfo.defaultColour[COL_VT_HIGH].Printf("#%02X%02X%02X", red, green, blue);
            break;
                
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.videoTerminalConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.videoTerminalConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_CAPS:
                computerConfiguration.forceUpperCase = true;
            break;

            case TAG_SHOW:
                if (child->GetNodeContent() == "no")
                    computerConfiguration.videoTerminalConfiguration.show = false;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    
    if (computerConfiguration.videoTerminalConfiguration.type == VT52)
        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt52SetUpFeature = SetUpFeature;
    if (computerConfiguration.videoTerminalConfiguration.type == VT100)
        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt100SetUpFeature = SetUpFeature;
}


void XmlParser::parseXml_UartVt(wxXmlNode &node, bool uart16450)
{
    wxString tagList[]=
    {
        "font",
        "wav",
        "dirname",
        "in",
        "out",
        "ef",
        "int",
        "serialport",
        "baud",
        "backspace",
        "characters",
        "power",
        "bits",
        "parity",
        "parity_sense",
        "interlace",
        "newline",
        "wrap",
        "shift3",
        "xon_xoff",
        "ansi_vt52",
        "key_click",
        "bell",
        "frequency",
        "cursor",
        "screen",
        "repeat",
        "scroll",
        "echo",
        "border",
        "pos",
        "color",
        "caps",
        "show",
        "iogroup",
        "blocking_write",
        "stopbit",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FONT,
        TAG_WAV,
        TAG_DIRNAME,
        TAG_IN,
        TAG_OUT,
        TAG_EF,
        TAG_INTERRUPT,
        TAG_SERIALPORT,
        TAG_BAUD,
        TAG_BACKSPACE,
        TAG_CHARACTERS,
        TAG_POWER,
        TAG_BITS,
        TAG_PARITY,
        TAG_PARITY_SENSE,
        TAG_INTERLACE,
        TAG_NEW_LINE,
        TAG_WRAP_AROUND,
        TAG_SHIFT_3,
        TAG_XON_XOFF,
        TAG_ANSI_VT52,
        TAG_KEY_CLICK,
        TAG_BELL,
        TAG_FREQUENCY,
        TAG_CURSOR,
        TAG_SCREEN,
        TAG_REPEAT,
        TAG_SCROLL,
        TAG_ECHO,
        TAG_BORDER,
        TAG_POS,
        TAG_COLOR,
        TAG_CAPS,
        TAG_SHOW,
        TAG_IOGROUP,
        TAG_BLOCKING_WRITE,
        TAG_STOPBIT,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    int baud, number, red, green, blue, xpos, ypos;
    long width, height;
    wxString color, position, iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.videoTerminalConfiguration.ioGroupVector.clear();
    computerConfiguration.videoTerminalConfiguration.ef = init_EfFlag();
    computerConfiguration.videoTerminalConfiguration.efInterrupt = init_EfFlag();
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].charactersPerRow = 80;
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = 8;
    computerConfiguration.videoTerminalConfiguration.defaultCharacterWidth = 10;
    computerConfiguration.videoTerminalConfiguration.interrupt = false;
    computerConfiguration.videoTerminalConfiguration.uartOut = init_IoPort();
    computerConfiguration.videoTerminalConfiguration.uartControl = init_IoPort();
    computerConfiguration.videoTerminalConfiguration.uartIn = init_IoPort();
    computerConfiguration.videoTerminalConfiguration.uartStatus = init_IoPort();
    computerConfiguration.videoTerminalConfiguration.backSpaceCharacter = 8;
    computerConfiguration.videoTerminalConfiguration.threUnchangedAtControl = false;
    computerConfiguration.videoTerminalConfiguration.busyPolarity = false;
#if defined(__ARM64__)
    computerConfiguration.videoTerminalConfiguration.externalBlockingWrite = true;
#else
    computerConfiguration.videoTerminalConfiguration.externalBlockingWrite = false;
#endif
    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].stopBit = 0;

    computerConfiguration.videoTerminalConfiguration.picInterrupt = 0;

    bitset<32> SetUpFeature;
    if (computerConfiguration.videoTerminalConfiguration.type == VT52)
        SetUpFeature = computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt52SetUpFeature;
    if (computerConfiguration.videoTerminalConfiguration.type == VT100)
        SetUpFeature = computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt100SetUpFeature;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_FONT:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomFileName = child->GetNodeContent();
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_CHAR_ROM] = true;
            break;

            case TAG_WAV:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavFileName = child->GetNodeContent();
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_WAV_FILE] = true;
            break;

            case TAG_DIRNAME:
                if (child->GetAttribute("type", wxEmptyString) == "font")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomDirectory = dataDir_ + child->GetNodeContent();
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomDirectory.Right(1) != pathSeparator_)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vtCharRomDirectory += pathSeparator_;
                }
                if (child->GetAttribute("type", wxEmptyString) == "wav")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavDirectory = dataDir_ + child->GetNodeContent();
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavDirectory.Right(1) != pathSeparator_)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].wavDirectory += pathSeparator_;
                }
            break;
                
            case TAG_IN:
                if (uart16450)
                {
                    if (child->GetAttribute("type", wxEmptyString) == "port" || child->GetAttribute("type", wxEmptyString) == "read")
                        computerConfiguration.videoTerminalConfiguration.uartIn = parseXml_IoPort(*child);
                    if (child->GetAttribute("type", wxEmptyString) == "status")
                        computerConfiguration.videoTerminalConfiguration.uartStatus = parseXml_IoPort(*child);
                }
                else
                {
                    if (child->GetAttribute("type", wxEmptyString) == "register")
                        computerConfiguration.videoTerminalConfiguration.uartIn = parseXml_IoPort(*child);
                    if (child->GetAttribute("type", wxEmptyString) == "status")
                    {
                        computerConfiguration.videoTerminalConfiguration.uartStatus = parseXml_IoPort(*child);
                        if (child->GetAttribute("busy", wxEmptyString) == "rev")
                            computerConfiguration.videoTerminalConfiguration.busyPolarity = true;
                    }
                }
            break;

            case TAG_OUT:
                if (uart16450)
                {
                    if (child->GetAttribute("type", wxEmptyString) == "port" || child->GetAttribute("type", wxEmptyString) == "write")
                        computerConfiguration.videoTerminalConfiguration.uartOut = parseXml_IoPort(*child);
                    if (child->GetAttribute("type", wxEmptyString) == "select")
                        computerConfiguration.videoTerminalConfiguration.uartControl = parseXml_IoPort(*child);
                }
                else
                {
                    if (child->GetAttribute("type", wxEmptyString) == "register")
                        computerConfiguration.videoTerminalConfiguration.uartOut = parseXml_IoPort(*child);
                    if (child->GetAttribute("type", wxEmptyString) == "control")
                        computerConfiguration.videoTerminalConfiguration.uartControl = parseXml_IoPort(*child);
                    if (child->GetAttribute("thre", wxEmptyString) == "unchanged")
                        computerConfiguration.videoTerminalConfiguration.threUnchangedAtControl = true;
                }
            break;
                
            case TAG_EF:
                if (child->GetAttribute("type", wxEmptyString) == "int")
                    computerConfiguration.videoTerminalConfiguration.efInterrupt = parseXml_EfFlag(*child);
                else
                {
                    computerConfiguration.videoTerminalConfiguration.ef = parseXml_EfFlag(*child);
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].efReverse = (computerConfiguration.videoTerminalConfiguration.ef.reverse == 1);
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_EF] = true;
                }
            break;
                
            case TAG_INTERRUPT:
                computerConfiguration.videoTerminalConfiguration.interrupt = true;
                computerConfiguration.videoTerminalConfiguration.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_SERIALPORT:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].serialPort = child->GetNodeContent();
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_SERIAL_PORT] = true;
            break;

            case TAG_BAUD:
                baud = (int)parseXml_Number(*child);
                number = 0;
                while (baud < parserBaudRateValue_[number] && parserBaudRateValue_[number] != 50)
                    number++;
                if (child->GetAttribute("type", wxEmptyString) == "receive")
                    computerConfiguration.videoTerminalConfiguration.baudR = number;
                if (child->GetAttribute("type", wxEmptyString) == "transmit")
                    computerConfiguration.videoTerminalConfiguration.baudT = number;
            break;

            case TAG_BACKSPACE:
                computerConfiguration.videoTerminalConfiguration.backSpaceCharacter = (int)parseXml_Number(*child);
            break;
                
            case TAG_CHARACTERS:
                if (child->GetNodeContent() == "132")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].charactersPerRow = 132;
                    computerConfiguration.videoTerminalConfiguration.defaultCharacterWidth = 8;
                }
                if (child->GetNodeContent() == "64")
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].charactersPerRow = 64;
                    computerConfiguration.videoTerminalConfiguration.defaultCharacterWidth = 10;
                }
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_CHARACTERS] = true;
            break;
                
            case TAG_POWER:
                if (child->GetNodeContent() == "60")
                    SetUpFeature[VTPOWER] = 0;
                if (child->GetNodeContent() == "50")
                    SetUpFeature[VTPOWER] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT0] = true;
            break;
                
            case TAG_BITS:
                if (computerConfiguration.videoTerminalConfiguration.external || computerConfiguration.videoTerminalConfiguration.loop_back)
                {
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = (int)parseXml_Number(*child);
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter < 5)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = 5;
                    if (computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter > 8)
                        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].bitsPerCharacter = 8;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BITS_PER_CHARACTER] = true;
                }
                else
                {
                    if (child->GetNodeContent() == "7")
                        SetUpFeature[VTBITS] = 0;
                    if (child->GetNodeContent() == "8")
                        SetUpFeature[VTBITS] = 1;
                    computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT1] = true;
                }
            break;
                
            case TAG_PARITY:
                if (child->GetNodeContent() == "off")
                {
                    SetUpFeature[VTPARITY] = 0;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].parity = false;
                }
                if (child->GetNodeContent() == "on")
                {
                    SetUpFeature[VTPARITY] = 1;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].parity = true;
                }
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT2] = true;
            break;
                
            case TAG_PARITY_SENSE:
                if (child->GetNodeContent() == "odd")
                {
                    SetUpFeature[VTPARITYSENSE] = 0;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].paritySense = false;
                }
                if (child->GetNodeContent() == "even")
                {
                    SetUpFeature[VTPARITYSENSE] = 1;
                    computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].paritySense = true;
                }
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT3] = true;
            break;
                
            case TAG_INTERLACE:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTINTERLACE] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTINTERLACE] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT4] = true;
            break;
                
            case TAG_NEW_LINE:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTNEWLINE] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTNEWLINE] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT5] = true;
            break;
                
            case TAG_WRAP_AROUND:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTWRAPAROUND] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTWRAPAROUND] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT6] = true;
            break;

            case TAG_SHIFT_3:
                if (child->GetNodeContent() == "uk")
                    SetUpFeature[VTUSASCII] = 0;
                if (child->GetNodeContent() == "us")
                    SetUpFeature[VTUSASCII] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT7] = true;
            break;
                
            case TAG_XON_XOFF:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTAUTOXON] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTAUTOXON] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT8] = true;
            break;

            case TAG_ANSI_VT52:
                if (child->GetNodeContent() == "vt52")
                    SetUpFeature[VTANSI] = 0;
                if (child->GetNodeContent() == "ansi")
                    SetUpFeature[VTANSI] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT9] = true;
            break;

            case TAG_KEY_CLICK:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTKEYCLICK] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTKEYCLICK] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT10] = true;
            break;

            case TAG_BELL:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTBELL] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTBELL] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT11] = true;
            break;

            case TAG_FREQUENCY:
                computerConfiguration.videoTerminalConfiguration.defaultBellFrequency = (int)parseXml_Number(*child);
            break;

            case TAG_CURSOR:
                if (child->GetNodeContent() == "line")
                    SetUpFeature[VTCURSORBLOCK] = 0;
                if (child->GetNodeContent() == "block")
                    SetUpFeature[VTCURSORBLOCK] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT12] = true;
            break;

            case TAG_SCREEN:
                if (child->GetNodeContent() == "dark")
                    SetUpFeature[VTREVERSESCREEN] = 0;
                if (child->GetNodeContent() == "light")
                    SetUpFeature[VTREVERSESCREEN] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT13] = true;
            break;

            case TAG_REPEAT:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTREPEAT] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTREPEAT] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT14] = true;
            break;

            case TAG_SCROLL:
                if (child->GetNodeContent() == "jump")
                    SetUpFeature[VTSMOOTHSCROLL] = 0;
                if (child->GetNodeContent() == "smooth")
                    SetUpFeature[VTSMOOTHSCROLL] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT15] = true;
            break;

            case TAG_ECHO:
                if (child->GetNodeContent() == "off")
                    SetUpFeature[VTLOCALECHO] = 0;
                if (child->GetNodeContent() == "on")
                    SetUpFeature[VTLOCALECHO] = 1;
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_BIT16] = true;
            break;

            case TAG_BORDER:
                if (!parseXml_Size(*child, &width, &height))
                {
                    warningText_ += "Incorrect border size";
                    warningText_ += childName;
                    warningText_ += "\n";
                }
                else
                {
                    screenInfo.borderX[VIDEOVT] = (int)width;
                    screenInfo.borderY[VIDEOVT] = (int)height;
                }
            break;

            case TAG_POS:
                position = child->GetNodeContent();
                xpos = (int)getNextHexDec(&position);
                ypos = (int)getNextHexDec(&position);
                if (xpos != -1)
                    xpos += computerConfiguration.videoTerminalConfiguration.defaultX;
                if (ypos != -1)
                    ypos += computerConfiguration.videoTerminalConfiguration.defaultY;
                computerConfiguration.videoTerminalConfiguration.defaultX = xpos;
                computerConfiguration.videoTerminalConfiguration.defaultY = ypos;
            break;

            case TAG_COLOR:
                color = child->GetNodeContent();
                red = (int)getNextHexDec(&color) & 0xff;
                green = (int)getNextHexDec(&color) & 0xff;
                blue = (int)getNextHexDec(&color) & 0xff;
                
                if (child->GetAttribute("type", wxEmptyString) == "fore")
                    screenInfo.defaultColour[COL_VT_FORE].Printf("#%02X%02X%02X", red, green, blue);
                if (child->GetAttribute("type", wxEmptyString) == "back")
                    screenInfo.defaultColour[COL_VT_BACK].Printf("#%02X%02X%02X", red, green, blue);
                if (child->GetAttribute("type", wxEmptyString) == "high")
                    screenInfo.defaultColour[COL_VT_HIGH].Printf("#%02X%02X%02X", red, green, blue);
            break;
                
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.videoTerminalConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.videoTerminalConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_BLOCKING_WRITE:
                if (child->GetNodeContent() == "no")
                    computerConfiguration.videoTerminalConfiguration.externalBlockingWrite = false;
                else
                    computerConfiguration.videoTerminalConfiguration.externalBlockingWrite = true;
            break;

            case TAG_STOPBIT:
                computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].stopBit = getDouble(convertLocale(child->GetNodeContent()), childName, -1, "", false);
                computerConfiguration.videoTerminalConfiguration.specifiedInXml[XML_VT_STOPBITS] = true;
            break;

            case TAG_CAPS:
                computerConfiguration.forceUpperCase = true;
            break;

            case TAG_SHOW:
                if (child->GetNodeContent() == "no")
                    computerConfiguration.videoTerminalConfiguration.show = false;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    
    if (computerConfiguration.videoTerminalConfiguration.type == VT52)
        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt52SetUpFeature = SetUpFeature;
    if (computerConfiguration.videoTerminalConfiguration.type == VT100)
        computerConfiguration.videoTerminalConfiguration.terminalInterfaceSetting[XML_SETTING].vt100SetUpFeature = SetUpFeature;
}

void XmlParser::parseXml_Printer(wxXmlNode &node, int printerType)
{
    wxString tagList[]=
    {
        "iogroup",
        "out",
        "in",
        "ef",
        "filename",
        "dirname",
        "bits",
        "parity",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IOGROUP,
        TAG_OUT,
        TAG_IN,
        TAG_EF,
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_BITS,
        TAG_PARITY,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt, ioValue;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.printerOn_ = true;
    computerConfiguration.serialPrinterConfiguration.bits = 8;
    computerConfiguration.serialPrinterConfiguration.parity = PRINTER_PARITY_NONE;

    switch (printerType)
    {
        case PRINTER_BASIC:
            computerConfiguration.basicPrinterConfiguration.output = init_IoPort();
            computerConfiguration.basicPrinterConfiguration.ef = init_EfFlag();
            computerConfiguration.basicPrinterConfiguration.ioGroupVector.clear();
        break;

        case PRINTER_PARALLEL:
            computerConfiguration.parallelPrinterConfiguration.output = init_IoPort();
            computerConfiguration.parallelPrinterConfiguration.input = init_IoPort();
            computerConfiguration.parallelPrinterConfiguration.ioGroupVector.clear();
        break;

        case PRINTER_SERIAL:
            computerConfiguration.serialPrinterConfiguration.output = init_IoPort();
            computerConfiguration.serialPrinterConfiguration.input = init_IoPort();
            computerConfiguration.serialPrinterConfiguration.ioGroupVector.clear();
        break;

        case COMXTHERMAL:
            computerConfiguration.thermalPrinterConfiguration.output = init_IoPort();
            computerConfiguration.thermalPrinterConfiguration.input = init_IoPort();
            computerConfiguration.thermalPrinterConfiguration.ef = init_EfFlag();
            computerConfiguration.thermalPrinterConfiguration.ioGroupVector.clear();
        break;

        case PRINTER_SERIAL_Q:
            computerConfiguration.qSerialPrinterConfiguration.ef = init_EfFlag();
            computerConfiguration.qSerialPrinterConfiguration.ioGroupVector.clear();
        break;

        case PRINTER_CENTRONICS:
            computerConfiguration.centronicsPrinterConfiguration.output = init_IoPort();
            computerConfiguration.centronicsPrinterConfiguration.ef = init_EfFlag();
            computerConfiguration.centronicsPrinterConfiguration.ioGroupVector.clear();
        break;
    }
    
    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    ioValue = (int)getNextHexDec(&iogroup) & 0xff;
                    switch (printerType)
                    {
                        case PRINTER_BASIC:
                            computerConfiguration.basicPrinterConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                            computerConfiguration.basicPrinterConfiguration.ioGroupVector[ioGroupNumber++] = ioValue;
                        break;

                        case PRINTER_PARALLEL:
                            computerConfiguration.parallelPrinterConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                            computerConfiguration.parallelPrinterConfiguration.ioGroupVector[ioGroupNumber++] = ioValue;
                        break;

                        case PRINTER_SERIAL:
                            computerConfiguration.serialPrinterConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                            computerConfiguration.serialPrinterConfiguration.ioGroupVector[ioGroupNumber++] = ioValue;
                        break;
     
                        case COMXTHERMAL:
                            computerConfiguration.thermalPrinterConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                            computerConfiguration.thermalPrinterConfiguration.ioGroupVector[ioGroupNumber++] = ioValue;
                        break;

                        case PRINTER_SERIAL_Q:
                            computerConfiguration.qSerialPrinterConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                            computerConfiguration.qSerialPrinterConfiguration.ioGroupVector[ioGroupNumber++] = ioValue;
                        break;

                        case PRINTER_CENTRONICS:
                            computerConfiguration.centronicsPrinterConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                            computerConfiguration.centronicsPrinterConfiguration.ioGroupVector[ioGroupNumber++] = ioValue;
                        break;
                    }
                }
            break;

            case TAG_OUT:
                switch (printerType)
                {
                    case PRINTER_BASIC:
                        computerConfiguration.basicPrinterConfiguration.reversePolarityOutput = 0;
                        computerConfiguration.basicPrinterConfiguration.output = parseXml_IoPort(*child, BASIC_PRINTER_OUT);
                        if (child->GetAttribute("pol", wxEmptyString) == "rev")
                            computerConfiguration.basicPrinterConfiguration.reversePolarityOutput = 0xff;
                    break;

                    case PRINTER_PARALLEL:
                        computerConfiguration.parallelPrinterConfiguration.output = parseXml_IoPort(*child, PARALLEL_PRINTER_OUT);
                    break;

                    case PRINTER_SERIAL:
                        computerConfiguration.serialPrinterConfiguration.output = parseXml_IoPort(*child, SERIAL_PRINTER_OUT);
                    break;
 
                    case COMXTHERMAL:
                        computerConfiguration.thermalPrinterConfiguration.output = parseXml_IoPort(*child, THERMAL_PRINTER_OUT);
                    break;

                    case PRINTER_CENTRONICS:
                        computerConfiguration.centronicsPrinterConfiguration.output = parseXml_IoPort(*child, CENTRONICS_PRINTER_OUT);
                    break;
                }
            break;
                
            case TAG_IN:
                ioValue = (int)parseXml_Number(*child);
                switch (printerType)
                {
                    case PRINTER_PARALLEL:
                        computerConfiguration.parallelPrinterConfiguration.input = parseXml_IoPort(*child, PARALLEL_PRINTER_IN);
                    break;

                    case PRINTER_SERIAL:
                        computerConfiguration.serialPrinterConfiguration.input = parseXml_IoPort(*child, SERIAL_PRINTER_IN);
                    break;
 
                    case COMXTHERMAL:
                        computerConfiguration.thermalPrinterConfiguration.input = parseXml_IoPort(*child, THERMAL_PRINTER_IN);
                    break;
                }
            break;
                
            case TAG_EF:
                switch (printerType)
                {
                    case PRINTER_BASIC:
                        computerConfiguration.basicPrinterConfiguration.ef = parseXml_EfFlag(*child, BASIC_PRINTER_EF);
                    break;

                    case COMXTHERMAL:
                        computerConfiguration.thermalPrinterConfiguration.ef = parseXml_EfFlag(*child, THERMAL_PRINTER_EF);
                    break;

                    case PRINTER_SERIAL_Q:
                        computerConfiguration.qSerialPrinterConfiguration.ef = parseXml_EfFlag(*child, BASIC_Q_PRINTER_EF);
                    break;

                    case PRINTER_CENTRONICS:
                        computerConfiguration.centronicsPrinterConfiguration.ef = parseXml_EfFlag(*child, CENTRONICS_PRINTER_EF);
                    break;
                }
            break;

            case TAG_FILENAME:
                computerConfiguration.printerFileConfiguration.fileName = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                computerConfiguration.printerFileConfiguration.directory = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.printerFileConfiguration.directory.Right(1) != pathSeparator_)
                    computerConfiguration.printerFileConfiguration.directory += pathSeparator_;
            break;

            case TAG_BITS:
                computerConfiguration.serialPrinterConfiguration.bits = (int)parseXml_Number(*child);
                if (computerConfiguration.serialPrinterConfiguration.bits < 5)
                    computerConfiguration.serialPrinterConfiguration.bits = 5;
                if (computerConfiguration.serialPrinterConfiguration.bits > 8)
                    computerConfiguration.serialPrinterConfiguration.bits = 8;
            break;

            case TAG_PARITY:
                computerConfiguration.serialPrinterConfiguration.parity = PRINTER_PARITY_NONE;
                if (child->GetNodeContent() == "odd")
                    computerConfiguration.serialPrinterConfiguration.parity = PRINTER_PARITY_ODD;
                if (child->GetNodeContent() == "even")
                    computerConfiguration.serialPrinterConfiguration.parity = PRINTER_PARITY_EVEN;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_PecomNet(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "iogroup",
        "ef",
        "dirname",
        "lockfile",
        "printlog",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IOGROUP,
        TAG_EF,
        TAG_DIRNAME,
        TAG_LOCKFILE,
        TAG_PRINTLOG,
        TAG_COMMENT,
        TAG_UNDEFINED
    };

    int tagTypeInt, ioValue;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.pecomNetConfiguration.defined = true;
    computerConfiguration.pecomNetConfiguration.ioGroupVector.clear();
    computerConfiguration.pecomNetConfiguration.ef = init_EfFlag();
    computerConfiguration.pecomNetConfiguration.dirname = "PecomFiles";
    computerConfiguration.pecomNetConfiguration.lockfile = ".pecom_locks.json";
    computerConfiguration.pecomNetConfiguration.printlog = "";

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    ioValue = (int)getNextHexDec(&iogroup) & 0xff;
                    computerConfiguration.pecomNetConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.pecomNetConfiguration.ioGroupVector[ioGroupNumber++] = ioValue;
                }
            break;

            case TAG_EF:
                computerConfiguration.pecomNetConfiguration.ef = parseXml_EfFlag(*child, PECOM_NET_EF);
            break;

            case TAG_DIRNAME:
                if (wxIsAbsolutePath(child->GetNodeContent()))
                    computerConfiguration.pecomNetConfiguration.dirname = child->GetNodeContent();
                else
                {
                    wxString pecomNetDir = dataDir_ + child->GetNodeContent();
                    if (pecomNetDir.Right(1) != pathSeparator_)
                        pecomNetDir += pathSeparator_;
                    computerConfiguration.pecomNetConfiguration.dirname = pecomNetDir;
                }
            break;

            case TAG_LOCKFILE:
                computerConfiguration.pecomNetConfiguration.lockfile = child->GetNodeContent();
            break;

            case TAG_PRINTLOG:
                computerConfiguration.pecomNetConfiguration.printlog = child->GetNodeContent();
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_SwCassette(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "ef",
        "out",
        "stopdelay",
        "endtapedelay",
        "filename",
        "dirname",
        "iogroup",
        "keyclear",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_EF,
        TAG_OUT,
        TAG_STOPDELAY,
        TAG_ENDTAPEDELAY,
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_IOGROUP,
        TAG_KEYCLEAR,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt, cassetteNumber;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.swTapeConfiguration.ioGroupVector.clear();
    computerConfiguration.swTapeConfiguration.output = init_IoPort();
    computerConfiguration.swTapeConfiguration.outputQ = init_IoPort();
    computerConfiguration.swTapeConfiguration.ef = init_EfFlag();
    computerConfiguration.swTapeConfiguration.efRun = init_EfFlag();

    computerConfiguration.swTapeConfiguration.stopDelay = 0;
    computerConfiguration.swTapeConfiguration.endDelay = 0;
    computerConfiguration.swTapeConfiguration.keyClear = false;
    computerConfiguration.swTapeConfiguration.flipq = false;
    cassetteNumber = 0;

    wxXmlNode *child = node.GetChildren();

    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_EF:
                if (!child->HasAttribute("type"))
                    computerConfiguration.swTapeConfiguration.ef = parseXml_EfFlag(*child, TAPE_EF);
                else
                {
                    if (child->GetAttribute("type", wxEmptyString) == "in")
                        computerConfiguration.swTapeConfiguration.ef = parseXml_EfFlag(*child, TAPE_EF);
                    if (child->GetAttribute("type", wxEmptyString) == "run")
                        computerConfiguration.swTapeConfiguration.efRun = parseXml_EfFlag(*child, TAPE_RUNNING_EF);
                }
            break;

            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "q")
                    computerConfiguration.swTapeConfiguration.outputQ = parseXml_IoPort(*child, TAPE_Q_OUT);
                if (child->GetAttribute("type", wxEmptyString) == "micro")
                    computerConfiguration.swTapeConfiguration.output = parseXml_IoPort(*child, TAPE_MICRO_OUT);
                else
                    computerConfiguration.swTapeConfiguration.output = parseXml_IoPort(*child, TAPE_ON_OFF_OUT);
            break;

            case TAG_STOPDELAY:
                computerConfiguration.swTapeConfiguration.stopDelay = (int)parseXml_Number(*child);
                if (child->GetAttribute("flipq", wxEmptyString) == "yes")
                    computerConfiguration.swTapeConfiguration.flipq = true;
            break;

            case TAG_ENDTAPEDELAY:
                computerConfiguration.swTapeConfiguration.endDelay = (int)parseXml_Number(*child);
            break;

            case TAG_FILENAME:
                if (child->GetAttribute("cassette", wxEmptyString) == "0")
                    cassetteNumber = 0;
                if (child->GetAttribute("cassette", wxEmptyString) == "1")
                    cassetteNumber = 1;
                computerConfiguration.wavConfiguration[cassetteNumber].fileName = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                if (child->GetAttribute("cassette", wxEmptyString) == "0")
                    cassetteNumber = 0;
                if (child->GetAttribute("cassette", wxEmptyString) == "1")
                    cassetteNumber = 1;
                computerConfiguration.wavConfiguration[cassetteNumber].directory = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.wavConfiguration[cassetteNumber].directory.Right(1) != pathSeparator_)
                    computerConfiguration.wavConfiguration[cassetteNumber].directory += pathSeparator_;
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.swTapeConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.swTapeConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_KEYCLEAR:
                computerConfiguration.swTapeConfiguration.keyClear = true;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_HwCassette(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "ef",
        "in",
        "out",
        "freq",
        "threshold",
        "stoptone",
        "bootstart",
        "startbit",
        "databits",
        "stopbit",
        "stopdelay",
        "filename",
        "dirname",
        "iogroup",
        "channel",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_EF,
        TAG_IN,
        TAG_OUT,
        TAG_FREQ,
        TAG_THRESHOLD,
        TAG_STOPTONE,
        TAG_BOOTSTART,
        TAG_STARTBIT,
        TAG_DATABITS,
        TAG_STOPBIT,
        TAG_STOPDELAY,
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_IOGROUP,
        TAG_CHANNEL,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt, cassetteNumber;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.hwTapeConfiguration.ioGroupVector.clear();
    computerConfiguration.hwTapeConfiguration.output = init_IoPort();
    computerConfiguration.hwTapeConfiguration.outputMode = init_IoPort();
    computerConfiguration.hwTapeConfiguration.outputSound = init_IoPort();
    computerConfiguration.hwTapeConfiguration.input = init_IoPort();
    computerConfiguration.hwTapeConfiguration.ef = init_EfFlag();
    computerConfiguration.hwTapeConfiguration.efRun = init_EfFlag();
    computerConfiguration.hwTapeConfiguration.efError = init_EfFlag();
    computerConfiguration.hwTapeConfiguration.efBufferEmpty = init_EfFlag();

    computerConfiguration.hwTapeConfiguration.stopTone = false;
    computerConfiguration.hwTapeConfiguration.startOnReset = false;
    computerConfiguration.hwTapeConfiguration.startBit = 1;
    computerConfiguration.hwTapeConfiguration.dataBits = 8;
    computerConfiguration.hwTapeConfiguration.stopBit = 0;
    computerConfiguration.hwTapeConfiguration.stopBitIgnore = false;
    computerConfiguration.hwTapeConfiguration.stopDelay = 0;
    computerConfiguration.hwTapeConfiguration.frequency0 = 4000;
    computerConfiguration.hwTapeConfiguration.frequency1 = 2000;
    computerConfiguration.hwTapeConfiguration.frequencyBorder = 3000;
    computerConfiguration.hwTapeConfiguration.threshold8Bit = 10;
    computerConfiguration.hwTapeConfiguration.threshold16Bit = 120;
    computerConfiguration.hwTapeConfiguration.threshold24Bit = 1000;
    computerConfiguration.hwTapeConfiguration.audioChannelLeft = true;
    computerConfiguration.hwTapeConfiguration.dataChannelLeft = true;
    cassetteNumber = 0;

    wxXmlNode *child = node.GetChildren();

    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_EF:
                if (!child->HasAttribute("type"))
                {
                    if (computerConfiguration.hwTapeConfiguration.format == TAPE_FORMAT_CV)
                        computerConfiguration.hwTapeConfiguration.ef = parseXml_EfFlag(*child, TAPE_CV_DATA_READY_EF);
                    else
                        computerConfiguration.hwTapeConfiguration.ef = parseXml_EfFlag(*child, KEY_TAPE_FRED_EF);
                }
                else
                {
                    if (child->GetAttribute("type", wxEmptyString) == "out")
                        computerConfiguration.hwTapeConfiguration.efBufferEmpty = parseXml_EfFlag(*child, TAPE_CV_BUFFER_EMPTY_EF);
                    if (child->GetAttribute("type", wxEmptyString) == "in")
                    {
                        if (computerConfiguration.hwTapeConfiguration.format == TAPE_FORMAT_CV)
                            computerConfiguration.hwTapeConfiguration.ef = parseXml_EfFlag(*child, TAPE_CV_DATA_READY_EF);
                        else
                            computerConfiguration.hwTapeConfiguration.ef = parseXml_EfFlag(*child, KEY_TAPE_FRED_EF);
                    }
                    if (child->GetAttribute("type", wxEmptyString) == "run")
                        computerConfiguration.hwTapeConfiguration.efRun = parseXml_EfFlag(*child, TAPE_CONTROL_FRED_EF);
                    if (child->GetAttribute("type", wxEmptyString) == "error")
                        computerConfiguration.hwTapeConfiguration.efError = parseXml_EfFlag(*child, TAPE_ERROR_FRED_EF);
                }
            break;

            case TAG_IN:
                if (computerConfiguration.hwTapeConfiguration.defined)
                {
                    if (computerConfiguration.hwTapeConfiguration.format == TAPE_FORMAT_CV)
                        computerConfiguration.hwTapeConfiguration.input = parseXml_IoPort(*child, TAPE_CV_READ_DATA_IN);
                    else
                        computerConfiguration.hwTapeConfiguration.input = parseXml_IoPort(*child, KEY_TAPE_FRED_READ_DATA_IN);
                }
            break;

            case TAG_OUT:
                if (child->HasAttribute("type"))
                {
                    if (child->GetAttribute("type", wxEmptyString) == "mode")
                        computerConfiguration.hwTapeConfiguration.outputMode = parseXml_IoPort(*child, TAPE_MODE_FRED_OUT);
                    if (child->GetAttribute("type", wxEmptyString) == "sound")
                    {
                        computerConfiguration.hwTapeConfiguration.outputSound = parseXml_IoPort(*child, TAPE_SOUND_FRED_OUT);
                        computerConfiguration.soundConfiguration.type = SOUND_Q_SW;
                    }
                }
                else
                {
                    if (computerConfiguration.hwTapeConfiguration.format == TAPE_FORMAT_CV)
                        computerConfiguration.hwTapeConfiguration.output = parseXml_IoPort(*child, TAPE_CV_WRITE_DATA_OUT);
                }
            break;

            case TAG_FREQ:
                if (child->GetAttribute("type", wxEmptyString) == "0")
                    computerConfiguration.hwTapeConfiguration.frequency0 = (int)parseXml_Number(*child);
                if (child->GetAttribute("type", wxEmptyString) == "1")
                    computerConfiguration.hwTapeConfiguration.frequency1 = (int)parseXml_Number(*child);
                computerConfiguration.hwTapeConfiguration.frequencyBorder = (computerConfiguration.hwTapeConfiguration.frequency1 + computerConfiguration.hwTapeConfiguration.frequency0) / 2;
            break;

            case TAG_THRESHOLD:
                if (child->GetAttribute("type", wxEmptyString) == "8bit")
                    computerConfiguration.hwTapeConfiguration.threshold8Bit = (char)parseXml_Number(*child);
                if (child->GetAttribute("type", wxEmptyString) == "16bit")
                    computerConfiguration.hwTapeConfiguration.threshold16Bit  = (wxInt16)parseXml_Number(*child);
                if (child->GetAttribute("type", wxEmptyString) == "24bit")
                    computerConfiguration.hwTapeConfiguration.threshold24Bit  = (wxInt32)parseXml_Number(*child);
            break;

            case TAG_STARTBIT:
                computerConfiguration.hwTapeConfiguration.startBit = (int)parseXml_Number(*child);
            break;

            case TAG_DATABITS:
                computerConfiguration.hwTapeConfiguration.dataBits = (int)parseXml_Number(*child);
            break;

            case TAG_STOPBIT:
                computerConfiguration.hwTapeConfiguration.stopBit = (int)parseXml_Number(*child);
                if (child->GetAttribute("type", wxEmptyString) == "ignore")
                    computerConfiguration.hwTapeConfiguration.stopBitIgnore = true;
            break;

            case TAG_STOPDELAY:
                computerConfiguration.hwTapeConfiguration.stopDelay = (int)parseXml_Number(*child);
            break;

            case TAG_STOPTONE:
                computerConfiguration.hwTapeConfiguration.stopTone = true;
            break;
            
            case TAG_BOOTSTART:
                computerConfiguration.hwTapeConfiguration.startOnReset = true;
            break;
            
            case TAG_FILENAME:
                if (child->GetAttribute("cassette", wxEmptyString) == "1")
                    cassetteNumber = 1;
                computerConfiguration.wavConfiguration[cassetteNumber].fileName = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                if (child->GetAttribute("cassette", wxEmptyString) == "1")
                    cassetteNumber = 1;
                computerConfiguration.wavConfiguration[cassetteNumber].directory = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.wavConfiguration[cassetteNumber].directory.Right(1) != pathSeparator_)
                    computerConfiguration.wavConfiguration[cassetteNumber].directory += pathSeparator_;
            break;

            case TAG_CHANNEL:
                if (child->GetAttribute("type", wxEmptyString) == "audio")
                {
                    if (child->GetNodeContent() == "right")
                        computerConfiguration.hwTapeConfiguration.audioChannelLeft = false;
                }
                if (child->GetAttribute("type", wxEmptyString) == "data")
                {
                    if (child->GetNodeContent() == "right")
                        computerConfiguration.hwTapeConfiguration.dataChannelLeft = false;
                }
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.hwTapeConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.hwTapeConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Xmodem(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "filename",
        "dirname",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_FILENAME:
                computerConfiguration.videoTerminalConfiguration.xmodemFileName = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                computerConfiguration.videoTerminalConfiguration.xmodemDirectory = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.videoTerminalConfiguration.xmodemDirectory.Right(1) != pathSeparator_)
                    computerConfiguration.videoTerminalConfiguration.xmodemDirectory += pathSeparator_;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_KeyFile(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "filename",
        "dirname",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_FILENAME:
                computerConfiguration.keyFileConfiguration.fileName = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                computerConfiguration.keyFileConfiguration.directory = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.keyFileConfiguration.directory.Right(1) != pathSeparator_)
                    computerConfiguration.keyFileConfiguration.directory += pathSeparator_;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

// Splash text on the wx 2.8 ANSI W2K build: wx 2.8's XML parser leaves UTF-8
// content as raw bytes for a UTF-8 document, while Unicode builds store code
// points. Handle both forms, plus XML already decoded to the ANSI code page.
static void splashAsciiQuotes(wxString &text)
{
    static const struct
    {
        const char *utf8;
        const char *ascii;
    } quotes[] =
    {
        { "\xE2\x80\x98", "'" },   // left single quote
        { "\xE2\x80\x99", "'" },   // right single quote
        { "\xE2\x80\x9C", "\"" },  // left double quote
        { "\xE2\x80\x9D", "\"" },  // right double quote
    };

    for (size_t i = 0; i < sizeof(quotes) / sizeof(quotes[0]); i++)
    {
        // Raw UTF-8 bytes as returned by wxXmlNode::GetNodeContent().
        text.Replace(wxString::From8BitData(quotes[i].utf8), quotes[i].ascii);

        // Text already converted from UTF-8 to the current (ANSI) code page.
        wxString decoded = wxString::FromUTF8(quotes[i].utf8);
        if (!decoded.empty())
            text.Replace(decoded, quotes[i].ascii);
    }
}

void XmlParser::parseXml_Splash(wxXmlNode &node)
{
    computerConfiguration.useSplashScreen_ = true;

    wxString tagList[]=
    {
        "dialog",
        "text",
        "mac",
        "windows",
        "linux",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_DIALOG,
        TAG_TEXT,
        TAG_MAC,
        TAG_WINDOWS,
        TAG_LINUX,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    wxXmlNode *child = node.GetChildren();
    
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_DIALOG:
                // Deprecated: named splash dialogs were replaced by the text
                // elements below. Kept in the tag list so old configurations
                // load without an unknown tag warning; content is ignored.
            break;
                
            case TAG_TEXT:
                computerConfiguration.splashConfiguration.text = child->GetNodeContent();
                computerConfiguration.splashConfiguration.text.Replace("\r", "\n");
                computerConfiguration.splashConfiguration.text.Replace("&","&&");
                splashAsciiQuotes(computerConfiguration.splashConfiguration.text);
            break;
                
            case TAG_MAC:
#ifdef __WXMAC__
                computerConfiguration.splashConfiguration.text = child->GetNodeContent();
                computerConfiguration.splashConfiguration.text.Replace("\r", "\n");
                computerConfiguration.splashConfiguration.text.Replace("&","&&");
                splashAsciiQuotes(computerConfiguration.splashConfiguration.text);
#endif
            break;

            case TAG_WINDOWS:
#ifdef __WXMSW__
                computerConfiguration.splashConfiguration.text = child->GetNodeContent();
                computerConfiguration.splashConfiguration.text.Replace("\r", "\n");
                computerConfiguration.splashConfiguration.text.Replace("&","&&");
                splashAsciiQuotes(computerConfiguration.splashConfiguration.text);
#endif
            break;

            case TAG_LINUX:
#ifdef __linux__
                computerConfiguration.splashConfiguration.text = child->GetNodeContent();
                computerConfiguration.splashConfiguration.text.Replace("\r", "\n");
                computerConfiguration.splashConfiguration.text.Replace("&","&&");
                splashAsciiQuotes(computerConfiguration.splashConfiguration.text);
#endif
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }

    // Legacy configurations with only a (now ignored) <dialog> element have no
    // text; do not create an empty splash window for them.
    if (computerConfiguration.splashConfiguration.text.empty())
        computerConfiguration.useSplashScreen_ = false;
}

void XmlParser::parseXml_VideoDump(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "filename",
        "dirname",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_FILENAME:
                computerConfiguration.screenDumpFileConfiguration.fileName = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                computerConfiguration.screenDumpFileConfiguration.directory = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.screenDumpFileConfiguration.directory.Right(1) != pathSeparator_)
                    computerConfiguration.screenDumpFileConfiguration.directory += pathSeparator_;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_MemAccess(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "dirname",
        "location",
        "start",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_DIRNAME,
        TAG_LOCATION,
        TAG_START,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_DIRNAME:
                computerConfiguration.memAccessConfiguration.directory = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.memAccessConfiguration.directory.Right(1) != pathSeparator_)
                    computerConfiguration.memAccessConfiguration.directory += pathSeparator_;
            break;

            case TAG_LOCATION:
                if (child->GetNodeContent() == "off")
                    computerConfiguration.memAccessConfiguration.useLocation = false;
                if (child->GetNodeContent() == "on")
                    computerConfiguration.memAccessConfiguration.useLocation = true;
            break;

            case TAG_START:
                computerConfiguration.memAccessConfiguration.saveStart = (int)parseXml_Number(*child);
                computerConfiguration.memAccessConfiguration.saveStartString.Printf("%04X", computerConfiguration.memAccessConfiguration.saveStart);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Gui(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "memaccess",
        "ledtimer",
        "auto",
        "turbo",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_MEMACCESS,
        TAG_LED_TIMER,
        TAG_AUTO,
        TAG_TURBO,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_MEMACCESS:
                parseXml_MemAccess (*child);
            break;

            case TAG_LED_TIMER:
                computerConfiguration.ledTime_ = child->GetNodeContent();
            break;

            case TAG_AUTO:
                if (child->GetNodeContent() == "off")
                    computerConfiguration.autoCassetteLoad_ = false;
                else
                    computerConfiguration.autoCassetteLoad_ = true;
            break;

            case TAG_TURBO:
                if (child->GetNodeContent() == "off")
                    computerConfiguration.turbo_ = false;
                else
                    computerConfiguration.turbo_ = true;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Diag(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "checksum",
        "factory",
        "cassette",
        "in",
        "out",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_CHECKSUM,
        TAG_FACTORY,
        TAG_CASSETTE,
        TAG_IN,
        TAG_OUT,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.diagnosticBoardConfiguration.ioGroupVector.clear();
    computerConfiguration.diagnosticBoardConfiguration.defined = true;
    computerConfiguration.diagnosticBoardConfiguration.checksum = 1;
    computerConfiguration.diagnosticBoardConfiguration.factory = 1;
    computerConfiguration.diagnosticBoardConfiguration.cassetteCables = 0;
    computerConfiguration.diagnosticBoardConfiguration.output = init_IoPort();
    computerConfiguration.diagnosticBoardConfiguration.input1 = init_IoPort();
    computerConfiguration.diagnosticBoardConfiguration.input2 = init_IoPort();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_CHECKSUM:
                if (child->GetNodeContent() == "off")
                    computerConfiguration.diagnosticBoardConfiguration.checksum = 0;
            break;

            case TAG_FACTORY:
                if (child->GetNodeContent() == "no")
                    computerConfiguration.diagnosticBoardConfiguration.factory = 0;
            break;

            case TAG_CASSETTE:
                if (child->GetNodeContent() == "disconnected")
                    computerConfiguration.diagnosticBoardConfiguration.cassetteCables = 1;
            break;

            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "1")
                    computerConfiguration.diagnosticBoardConfiguration.input1 = parseXml_IoPort(*child, COMX_DIAGNOSTIC_BOARD_IN1);
                if (child->GetAttribute("type", wxEmptyString) == "2")
                    computerConfiguration.diagnosticBoardConfiguration.input2 = parseXml_IoPort(*child, COMX_DIAGNOSTIC_BOARD_IN2);
            break;

            case TAG_OUT:
                computerConfiguration.diagnosticBoardConfiguration.output = parseXml_IoPort(*child, COMX_DIAGNOSTIC_BOARD_OUT);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.diagnosticBoardConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.diagnosticBoardConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Debugger(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "scrt",
        "sep",
        "assembler",
        "read_value",
        "pseudo",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_SCRT,
        TAG_SEP,
        TAG_ASSEMBLER,
        TAG_READ_VALUE,
        TAG_PSEUDO,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    SepConfiguration sep;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_SCRT:
                computerConfiguration.debuggerConfiguration.mode = (child->GetAttribute("mode", wxEmptyString) == "on");
                    parseXml_Scrt (*child);
            break;

            case TAG_ASSEMBLER:
                parseXml_Assembler (*child);
            break;

            case TAG_SEP:
                if (child->HasAttribute("reg"))
                {
            		sep.pcByte.mask = (Byte)parseXml_Number(*child, "byte_pc_mask");
            		sep.pcByte.value = (Byte)parseXml_Number(*child, "byte_pc_value");
                    sep.preByte.mask = (Byte)parseXml_Number(*child, "byte_pre_mask");
                    sep.preByte.value = (Byte)parseXml_Number(*child, "byte_pre_value");
                    sep.sepRegister = (Byte)parseXml_Number(*child, "reg");
                    sep.sepAddress = (Word)parseXml_Number(*child, "address");
                    sep.bytes = 1;
                    if (child->HasAttribute("bytes"))
                        sep.bytes = (Byte)parseXml_Number(*child, "bytes");
                    if (sep.bytes > 5)
                        sep.bytes = 5;
                	parseXml_Sep (*child, &sep);
                    computerConfiguration.sepConfiguration.push_back(sep);
                }
            break;

            case TAG_READ_VALUE:
            {
                Byte val = (Byte)getHexDec(child->GetAttribute("value", wxEmptyString));
                wxString addressList = child->GetNodeContent();
                while (addressList != "")
                {
                    ReadValueOverride readValueOverride;
                    readValueOverride.address = (Word)getNextHexDec(&addressList);
                    readValueOverride.value = val;
                    computerConfiguration.debuggerConfiguration.readValueOverride.push_back(readValueOverride);
                }
            }
            break;

            case TAG_PSEUDO:
                computerConfiguration.debuggerConfiguration.pseudoVariant = child->GetNodeContent();
                computerConfiguration.debuggerConfiguration.pseudoVariant.Trim(false);
                computerConfiguration.debuggerConfiguration.pseudoVariant.Trim(true);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Scrt(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "call",
        "return",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_CALL,
        TAG_RETURN,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_CALL:
            {
                ScrtAddressConfiguration addressInfo;
                addressInfo.registerValue = computerConfiguration.debuggerConfiguration.callRegister;
                if (child->HasAttribute("reg"))
                    addressInfo.registerValue = (Byte)parseXml_Number(*child, "reg");
                addressInfo.address = (Word)parseXml_Number(*child);
                addressInfo.initial = (child->GetAttribute("init", wxEmptyString) == "yes");
                computerConfiguration.debuggerConfiguration.callAddresses.push_back(addressInfo);
                if (currentMachine()->isPrimary())
                {
                    p_Main->setJumpCorrection(0xd4, 2);
                    p_Main->setNumberOfBytes(0xd4, 3);
                }
            }
            break;

            case TAG_RETURN:
            {
                ScrtAddressConfiguration addressInfo;
                addressInfo.registerValue = computerConfiguration.debuggerConfiguration.returnRegister;
                if (child->HasAttribute("reg"))
                    addressInfo.registerValue = (Byte)parseXml_Number(*child, "reg");
                addressInfo.address = (Word)parseXml_Number(*child);
                addressInfo.initial = (child->GetAttribute("init", wxEmptyString) == "yes");
                computerConfiguration.debuggerConfiguration.returnAddresses.push_back(addressInfo);
            }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }

    if (!computerConfiguration.debuggerConfiguration.callAddresses.empty())
    {
        std::vector<ScrtAddressConfiguration>::iterator activeAddress = computerConfiguration.debuggerConfiguration.callAddresses.begin();
        for (std::vector<ScrtAddressConfiguration>::iterator addressInfo = computerConfiguration.debuggerConfiguration.callAddresses.begin(); addressInfo != computerConfiguration.debuggerConfiguration.callAddresses.end(); ++addressInfo)
        {
            if (addressInfo->initial)
            {
                activeAddress = addressInfo;
                break;
            }
        }
        computerConfiguration.debuggerConfiguration.callRegister = activeAddress->registerValue;
        computerConfiguration.debuggerConfiguration.callAddress = activeAddress->address;
    }

    if (!computerConfiguration.debuggerConfiguration.returnAddresses.empty())
    {
        std::vector<ScrtAddressConfiguration>::iterator activeAddress = computerConfiguration.debuggerConfiguration.returnAddresses.begin();
        for (std::vector<ScrtAddressConfiguration>::iterator addressInfo = computerConfiguration.debuggerConfiguration.returnAddresses.begin(); addressInfo != computerConfiguration.debuggerConfiguration.returnAddresses.end(); ++addressInfo)
        {
            if (addressInfo->initial)
            {
                activeAddress = addressInfo;
                break;
            }
        }
        computerConfiguration.debuggerConfiguration.returnRegister = activeAddress->registerValue;
        computerConfiguration.debuggerConfiguration.returnAddress = activeAddress->address;
    }
}

void XmlParser::parseXml_Assembler(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "filename",
        "dirname",
        "code_start",
        "code_end",
        "end",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_CODE_START,
        TAG_CODE_END,
        TAG_END,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    wxXmlNode *child = node.GetChildren();
    
    AssemblerConfiguration assemblerInfo;
    
    assemblerInfo.directoryName = computerConfiguration.mainDir_;
    assemblerInfo.directoryName_defined = false;
    assemblerInfo.fileName = "";
    assemblerInfo.fileName_defined = false;
    assemblerInfo.code_start = -1;
    assemblerInfo.code_end = -1;
    assemblerInfo.end = -1;
    
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_FILENAME:
                assemblerInfo.fileName_defined = true;
                assemblerInfo.fileName = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                assemblerInfo.directoryName_defined = true;
                assemblerInfo.directoryName = dataDir_ + child->GetNodeContent();
                if (assemblerInfo.directoryName.Right(1) != pathSeparator_)
                    assemblerInfo.directoryName += pathSeparator_;
            break;

            case TAG_CODE_START:
                assemblerInfo.code_start = (int)parseXml_Number(*child);
            break;

            case TAG_CODE_END:
                assemblerInfo.code_end = (int)parseXml_Number(*child);
                if (assemblerInfo.end == -1)
                    assemblerInfo.end = assemblerInfo.code_end;
            break;

            case TAG_END:
                assemblerInfo.end = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        child = child->GetNext();
    }
    computerConfiguration.assemblerConfiguration.push_back(assemblerInfo);
}

void XmlParser::parseXml_Sep(wxXmlNode &node, SepConfiguration *sep)
{
    sep->details.clear();

    wxString tagList[]=
    {
        "string",
        "string_exec",
        "reg",
        "reg_high",
        "reg_low",
        "d",
        "df",
        "ef1",
        "ef2",
        "ef3",
        "ef4",
        "byte_show",
        "byte_save",
        "byte_load",
        "byte_value",
        "byte_pc",
        "word_show",
        "word_show_exec",
        "word_save",
        "word_load",
        "word_value",
        "word_pc",
        "word_get_address_data",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_STRING,
        TAG_STRING_EXEC,
        TAG_REG,
        TAG_REG_HIGH,
		TAG_REG_LOW,
		TAG_D,
        TAG_DF,
        TAG_EF1,
        TAG_EF2,
        TAG_EF3,
        TAG_EF4,
		TAG_BYTE_SHOW,
        TAG_BYTE_SAVE,
        TAG_BYTE_LOAD,
        TAG_BYTE_VALUE,
		TAG_BYTE_PC,
        TAG_WORD_SHOW,
        TAG_WORD_SHOW_EXEC,
        TAG_WORD_SAVE,
        TAG_WORD_LOAD,
        TAG_WORD_VALUE,
        TAG_WORD_PC,
        TAG_WORD_GET_ADDRESS_DATA,
        TAG_COMMENT,
        TAG_UNDEFINED
    };

    int tagTypeInt;

    TraceInstructionSepDetails sepDetails;      

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
       	
        sepDetails.sepType = tagTypeInt;
        sepDetails.stringValue = "";
 		sepDetails.registerValue = 0;
 		sepDetails.offset = 0;

        switch (tagTypeInt)
        {
            case TAG_STRING:
            case TAG_STRING_EXEC:
                sepDetails.stringValue = child->GetNodeContent();
                sep->details.push_back(sepDetails);
            break;
             
            case TAG_REG:
 				sepDetails.registerValue = (Byte)parseXml_Number(*child);
                sep->details.push_back(sepDetails);
            break;
            
            case TAG_REG_HIGH:
            case TAG_REG_LOW:
 				sepDetails.registerValue = (Byte)parseXml_Number(*child);
                sep->details.push_back(sepDetails);
            break;
                        
            case TAG_D:
            case TAG_DF:
            case TAG_EF1:
            case TAG_EF2:
            case TAG_EF3:
            case TAG_EF4:
                sep->details.push_back(sepDetails);
            break;
                                    
            case TAG_BYTE_VALUE:
            case TAG_BYTE_SHOW:
            case TAG_WORD_SHOW:
            case TAG_WORD_SHOW_EXEC:
            case TAG_WORD_SAVE:
            case TAG_WORD_LOAD:
            case TAG_WORD_GET_ADDRESS_DATA:
				sepDetails.offset = (Byte)parseXml_Number(*child);
                sep->details.push_back(sepDetails);
            break;

            case TAG_BYTE_PC:
                sepDetails.offset = (Byte)parseXml_Number(*child);
                sep->details.push_back(sepDetails);
      //          p_Main->setNumberOfBytes(0xd0+sep->sepRegister, p_Main->getNumberOfBytes(0xd0+sep->sepRegister)+1);
            break;
                                
            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_BatchWav(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "command",
        "dirname",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_SAVE,
        TAG_DIRNAME,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    computerConfiguration.useBatchWav_ = true;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_SAVE:
                computerConfiguration.saveCommand_ = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                computerConfiguration.batchConfiguration.directory = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.batchConfiguration.directory.Right(1) != pathSeparator_)
                    computerConfiguration.batchConfiguration.directory += pathSeparator_;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_QSound(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "hw",
        "sw",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_HW,
        TAG_SW,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    computerConfiguration.soundConfiguration.beepFrequency = 250;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_HW:
                computerConfiguration.soundConfiguration.type = SOUND_EXT_BEEPER;
                computerConfiguration.soundConfiguration.beepFrequency = (int)parseXml_Number(*child);
            break;

            case TAG_SW:
                computerConfiguration.soundConfiguration.type = SOUND_Q_SW;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_StudioSound(wxXmlNode &node)
{
    computerConfiguration.soundConfiguration.type = SOUND_STUDIO;

    wxString tagList[]=
    {
        "frequency",
        "decay",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FREQ,
        TAG_DECAY,
        TAG_SW,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;

    computerConfiguration.soundConfiguration.beepFrequency = 650;
    computerConfiguration.soundConfiguration.targetBeepFrequency = 320;
    computerConfiguration.soundConfiguration.decay = 420000;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_FREQ:
                if (child->GetAttribute("type", wxEmptyString) == "start")
                    computerConfiguration.soundConfiguration.beepFrequency = (int)parseXml_Number(*child);
                if (child->GetAttribute("type", wxEmptyString) == "end")
                    computerConfiguration.soundConfiguration.targetBeepFrequency = (int)parseXml_Number(*child);
            break;

            case TAG_DECAY:
                computerConfiguration.soundConfiguration.decay = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_OutBitSound(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "out",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.bitSoundConfiguration.ioGroupVector.clear();
    computerConfiguration.bitSoundConfiguration.output = init_IoPort();
    
    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                computerConfiguration.bitSoundConfiguration.defined = true;
                
                computerConfiguration.bitSoundConfiguration.output = parseXml_IoPort(*child, BIT_SOUND_OUT, 1);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.bitSoundConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.bitSoundConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_InputSound(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "port",
        "pulse",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_PORT,
        TAG_PULSE,
        TAG_COMMENT,
        TAG_UNDEFINED
    };

    int tagTypeInt;

    computerConfiguration.inputSoundConfiguration.port = -1;
    computerConfiguration.inputSoundConfiguration.pulse = 8;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_PORT:
                computerConfiguration.inputSoundConfiguration.port = (int)parseXml_Number(*child);
            break;

            case TAG_PULSE:
                computerConfiguration.inputSoundConfiguration.pulse = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unknown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }

        child = child->GetNext();
    }

    computerConfiguration.inputSoundConfiguration.defined = (computerConfiguration.inputSoundConfiguration.port >= 0);
}

void XmlParser::parseXml_CoinSound(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "out",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.cdp1863Configuration.ioGroupVector.clear();
    computerConfiguration.cdp1863Configuration.toneLatch = init_IoPort();
    computerConfiguration.cdp1863Configuration.toneSwitch1 = init_IoPort();
    computerConfiguration.cdp1863Configuration.toneSwitch2 = init_IoPort();
    computerConfiguration.cdp1863Configuration.toneFactor = 32;
    computerConfiguration.cdp1863Configuration.toneReversed = false;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                computerConfiguration.soundConfiguration.type = SOUND_1863_1864;

                if (child->GetAttribute("type", wxEmptyString) == "switch")
                {
                    if (computerConfiguration.cdp1863Configuration.toneSwitch1.portNumber[0] != -1)
                    {
                        computerConfiguration.soundConfiguration.type = SOUND_1863_NOQ;
                        computerConfiguration.cdp1863Configuration.toneSwitch2 = parseXml_IoPort(*child, COIN_TONE_SWITCH_OUT2);
                    }
                    else
                    {
                        computerConfiguration.soundConfiguration.type = SOUND_1863_NOQ;
                        computerConfiguration.cdp1863Configuration.toneSwitch1 = parseXml_IoPort(*child, COIN_TONE_SWITCH_OUT1);
                    }
                }
                else
                    computerConfiguration.cdp1863Configuration.toneLatch = parseXml_IoPort(*child, COIN_TONE_LATCH_OUT);

                if (child->HasAttribute("factor"))
                    computerConfiguration.cdp1863Configuration.toneFactor = (int)parseXml_Number(*child, "factor");

                if (child->GetAttribute("pol", wxEmptyString) == "rev")
                    computerConfiguration.cdp1863Configuration.toneReversed = true;

            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.cdp1863Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.cdp1863Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Cdp1863Sound(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "out",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.cdp1863Configuration.ioGroupVector.clear();
    computerConfiguration.cdp1863Configuration.toneLatch = init_IoPort();
    computerConfiguration.cdp1863Configuration.toneSwitch1 = init_IoPort();
    computerConfiguration.cdp1863Configuration.toneSwitch2 = init_IoPort();
    computerConfiguration.cdp1863Configuration.toneFactor = 32;
    computerConfiguration.cdp1863Configuration.toneReversed = false;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                computerConfiguration.soundConfiguration.type = SOUND_1863_1864;

                if (child->GetAttribute("type", wxEmptyString) == "switch")
                {
                    if (computerConfiguration.cdp1863Configuration.toneSwitch1.portNumber[0] != -1)
                    {
                        computerConfiguration.soundConfiguration.type = SOUND_1863_NOQ;
                        computerConfiguration.cdp1863Configuration.toneSwitch2 = parseXml_IoPort(*child, CDP1863_TONE_SWITCH_OUT2);
                    }
                    else
                    {
                        computerConfiguration.soundConfiguration.type = SOUND_1863_NOQ;
                        computerConfiguration.cdp1863Configuration.toneSwitch1 = parseXml_IoPort(*child, CDP1863_TONE_SWITCH_OUT1);
                    }
                }
                else
                    computerConfiguration.cdp1863Configuration.toneLatch = parseXml_IoPort(*child, CDP1863_TONE_LATCH_OUT);

                if (child->HasAttribute("factor"))
                    computerConfiguration.cdp1863Configuration.toneFactor = (int)parseXml_Number(*child, "factor");

                if (child->GetAttribute("pol", wxEmptyString) == "rev")
                    computerConfiguration.cdp1863Configuration.toneReversed = true;

            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.cdp1863Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.cdp1863Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_AY_3_8912Sound(wxXmlNode &node)
{
    computerConfiguration.ay_3_8912Configuration.defined = true;
    computerConfiguration.soundConfiguration.type = SOUND_AY_3_8912;
    wxString tagList[]=
    {
        "out",
        "io",
        "channel",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IO,
        TAG_CHANNEL,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.ay_3_8912Configuration.ioGroupVector.clear();
    computerConfiguration.ay_3_8912Configuration.registerAddressAy1 = init_IoPort();
    computerConfiguration.ay_3_8912Configuration.registerAddressAy2 = init_IoPort();
    computerConfiguration.ay_3_8912Configuration.dataAddress = init_IoPort();
    computerConfiguration.ay_3_8912Configuration.channel_a_1 = 0;
    computerConfiguration.ay_3_8912Configuration.channel_a_2 = -1;
    computerConfiguration.ay_3_8912Configuration.channel_b_1 = -1;
    computerConfiguration.ay_3_8912Configuration.channel_b_2 = 3;
    computerConfiguration.ay_3_8912Configuration.channel_c_1 = 4;
    computerConfiguration.ay_3_8912Configuration.channel_c_2 = 5;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "register")
                {
                    if (child->HasAttribute("ay"))
                    {
                        if (child->GetAttribute("ay", wxEmptyString) == "1")
                            computerConfiguration.ay_3_8912Configuration.registerAddressAy1 = parseXml_IoPort(*child, AY_3_8912_REGISTER_ADDRESS_1);
                        if (child->GetAttribute("ay", wxEmptyString) == "2")
                            computerConfiguration.ay_3_8912Configuration.registerAddressAy2 = parseXml_IoPort(*child, AY_3_8912_REGISTER_ADDRESS_2);
                    }
                    else
                        computerConfiguration.ay_3_8912Configuration.registerAddressAy1 = parseXml_IoPort(*child, AY_3_8912_REGISTER_ADDRESS_1);
                }
            break;

            case TAG_IO:
                if (child->GetAttribute("type", wxEmptyString) == "data")
                    computerConfiguration.ay_3_8912Configuration.dataAddress = parseXml_IoPort(*child, AY_3_8912_DATA);
            break;
          
            case TAG_CHANNEL:
                if (child->GetAttribute("type", wxEmptyString) == "a")
                {
                    getChannels("a", child->GetNodeContent(), &computerConfiguration.ay_3_8912Configuration.channel_a_1, &computerConfiguration.ay_3_8912Configuration.channel_a_2);
                }
                if (child->GetAttribute("type", wxEmptyString) == "b")
                {
                    getChannels("b", child->GetNodeContent(), &computerConfiguration.ay_3_8912Configuration.channel_b_1, &computerConfiguration.ay_3_8912Configuration.channel_b_2);
                }
                if (child->GetAttribute("type", wxEmptyString) == "c")
                {
                    getChannels("c", child->GetNodeContent(), &computerConfiguration.ay_3_8912Configuration.channel_c_1, &computerConfiguration.ay_3_8912Configuration.channel_c_2);
                }
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.ay_3_8912Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.ay_3_8912Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::getChannels(wxString channel, wxString side, int *one, int *two)
{
    *one = 0;
    *two = 1;
    if (channel == "b")
    {
        *one = *one + 2;
        *two = *two + 2;
    }
    if (channel == "c")
    {
        *one = *one + 4;
        *two = *two + 4;
    }
    if (side == "left")
        *two = -1;
    if (side == "right")
        *one = -1;
}

void XmlParser::parseXml_Dip(wxXmlNode &node)
{
    DipConfiguration dip;

    wxString tagList[]=
    {
        "in",
        "value",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IN,
        TAG_VALUE,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    dip.ioGroupVector.clear();
    dip.input = init_IoPort();
    dip.input.portNumber[0] = 2;
    dip.value = 0xf;
    
    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_IN:
                dip.input = parseXml_IoPort(*child, DIP_IN);
            break;

            case TAG_VALUE:
                dip.value = (int)parseXml_Number(*child);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    dip.ioGroupVector.resize(ioGroupNumber+1);
                    dip.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    
    computerConfiguration.dipConfiguration.push_back(dip);
}

void XmlParser::parseXml_IoGroup(wxXmlNode &node)
{
    computerConfiguration.ioGroupConfiguration.defined = true;

    wxString tagList[]=
    {
        "out",
        "in",
        "io",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_IO,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    
    computerConfiguration.ioGroupConfiguration.output = init_IoPort();
    computerConfiguration.ioGroupConfiguration.disable = init_IoPort();
    computerConfiguration.ioGroupConfiguration.input = init_IoPort();
    computerConfiguration.ioGroupConfiguration.output.portNumber[0] = 1;
    computerConfiguration.ioGroupConfiguration.output.mask = 0x1f;
    computerConfiguration.ioGroupConfiguration.input.mask = 0x1f;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "disable")
                {
                    computerConfiguration.ioGroupConfiguration.disable = parseXml_IoPort(*child, IO_PORT_DISABLE);
                    computerConfiguration.ioGroupConfiguration.disableBitMask = parseXml_Number(*child, "bitmask");
                }
                else
                    computerConfiguration.ioGroupConfiguration.output = parseXml_IoPort(*child);
            break;

            case TAG_IN:
                computerConfiguration.ioGroupConfiguration.input = parseXml_IoPort(*child);
            break;

            case TAG_IO:
                computerConfiguration.ioGroupConfiguration.output = parseXml_IoPort(*child);
                computerConfiguration.ioGroupConfiguration.input = computerConfiguration.ioGroupConfiguration.output;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Flipflop(wxXmlNode &node)
{
    computerConfiguration.flipflopConfiguration.defined = true;

    wxString tagList[]=
    {
        "out",
        "ef",
        "function",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_EF,
        TAG_FUNCTION,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    for (int number=0; number<4; number++)
        computerConfiguration.flipflopConfiguration.function[number] = FLIPFLOP_NONE;

    int tagTypeInt, number = 0;
    
    computerConfiguration.flipflopConfiguration.output = init_IoPort();
    computerConfiguration.flipflopConfiguration.ef = init_EfFlag();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                computerConfiguration.flipflopConfiguration.output = parseXml_IoPort(*child, FLIPFLOP_OUT);
            break;

            case TAG_EF:
                computerConfiguration.flipflopConfiguration.ef = parseXml_EfFlag(*child, FLIPFLOP_EF);
            break;

            case TAG_FUNCTION:
                if (child->HasAttribute("number"))
                    number = (int)parseXml_Number(*child, "number")&3;
                if (child->GetNodeContent() == "iogroup")
                    computerConfiguration.flipflopConfiguration.function[number] = FLIPFLOP_IOGROUP;
                if (child->GetNodeContent() == "vis_mode")
                    computerConfiguration.flipflopConfiguration.function[number] = FLIPFLOP_VIS_MODE;
                if (child->GetNodeContent() == "rs232_cts")
                    computerConfiguration.flipflopConfiguration.function[number] = FLIPFLOP_RS232_CTS;
                if (child->GetNodeContent() == "vis_pcb")
                    computerConfiguration.flipflopConfiguration.function[number] = FLIPFLOP_VIS_PCB;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Panel(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "in",
        "out",
        "ef",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IN,
        TAG_OUT,
        TAG_EF,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    
    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;
        
        switch (tagTypeInt)
        {
            case TAG_OUT:
                computerConfiguration.hexDisplayConfiguration.output = parseXml_IoPort(*child, HEX_DISPLAY_OUT);
            break;
                
            case TAG_EF:
                computerConfiguration.basicPrinterConfiguration.ef = parseXml_EfFlag(*child, BASIC_PRINTER_EF);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}
 
void XmlParser::parseXml_Memory(wxXmlNode &node)
{
    Word memMask;
    
    wxString tagList[]=
    {
        "rom",
        "diagrom",
        "ram",
        "nvram",
        "ems",
        "mapper",
        "giant",
        "copy",
        "rampart",
        "slot",
        "mcr",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_ROM,
        TAG_DIAG,
        TAG_RAM,
        TAG_NVRAM,
        TAG_EMS,
        TAG_MAPPER,
        TAG_GIANT,
        TAG_COPY,
        TAG_RAMPART,
        TAG_SLOT,
        TAG_MCR,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    size_t configNumber;
    size_t emsConfigNumber = 0;
    size_t copyConfigNumber = 0;
    size_t ramPartConfigNumber = 0;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_ROM:
                configNumber = getMemConfig(child->GetAttribute("type", wxEmptyString));
                setCartType(configNumber, child->GetAttribute("cart", wxEmptyString));
                parseXml_RomRam (*child, (int)(ROM + 256*configNumber), configNumber);
                setMemMask(configNumber, parseXml_Number(*child, "mask"));
            break;

            case TAG_DIAG:
                computerConfiguration.diagnosticBoardConfiguration.active = child->GetAttribute("type", wxEmptyString) == "on";
                computerConfiguration.memoryConfiguration.resize(memConfigNumber_+1);
                parseXml_RomRam (*child, (int)(DIAGROM + 256*memConfigNumber_), memConfigNumber_);
                computerConfiguration.memoryConfiguration[memConfigNumber_].useMemMask = false;
                memConfigNumber_++;
            break;

            case TAG_RAM:
                configNumber = getMemConfig(child->GetAttribute("type", wxEmptyString));
                setCartType(configNumber, child->GetAttribute("cart", wxEmptyString));
                parseXml_RomRam (*child, (int)(RAM + 256*configNumber), configNumber);
                setMemMask(configNumber, parseXml_Number(*child, "mask"));
            break;

            case TAG_NVRAM:
                computerConfiguration.nvRamConfiguration.disable = false;
                computerConfiguration.nvRamConfiguration.defined = true;
                if (child->GetAttribute("default", wxEmptyString) == "off")
                    computerConfiguration.nvRamConfiguration.disable = true;
                
                configNumber = getMemConfig(child->GetAttribute("type", wxEmptyString));
                setCartType(configNumber, child->GetAttribute("cart", wxEmptyString));
                parseXml_RomRam (*child, (int)(NVRAM + 256*configNumber), configNumber);
                setMemMask(configNumber, parseXml_Number(*child, "mask"));
            break;

            case TAG_EMS:
                computerConfiguration.emsMemoryConfiguration.resize(emsConfigNumber+1);
                computerConfiguration.emsMemoryConfiguration[emsConfigNumber].emsType = RAM;

                if (child->GetAttribute("type", wxEmptyString) == "ROM")
                    computerConfiguration.emsMemoryConfiguration[emsConfigNumber].emsType = ROM;
                
                if (child->GetAttribute("type", wxEmptyString) == "multicart")
                {
                    computerConfiguration.emsMemoryConfiguration[emsConfigNumber].emsType = ROM;
                    computerConfiguration.multicartEmsNumber_ = (int)emsConfigNumber;
                }

                parseXml_Ems (*child, (int)(EMSMEMORY + 256*emsConfigNumber), emsConfigNumber);
				emsConfigNumber++;
            break;

            case TAG_MAPPER:
                computerConfiguration.memoryConfiguration.resize(memConfigNumber_+1);
                computerConfiguration.memoryMapperConfiguration.defined = true;
                computerConfiguration.memoryMapperConfiguration.nvram = (child->GetAttribute("type", wxEmptyString) == "nvram");
                
                memMask = parseXml_Number(*child, "mask");
                if (memMask == 0)
                    memMask = 0xffff;
                memMask |= 0xff;

                computerConfiguration.memoryMapperConfiguration.maskBits = 16;
                computerConfiguration.memoryMapperConfiguration.mask = 0xFFFF;
                while ((memMask & 0x8000) == 0)
                {
                    computerConfiguration.memoryMapperConfiguration.maskBits--;
                    computerConfiguration.memoryMapperConfiguration.mask = computerConfiguration.memoryMapperConfiguration.mask >> 1;
                    memMask = memMask << 1;
                }

                parseXml_portExt (*child, PAGER, memConfigNumber_);
                memConfigNumber_++;
            break;

            case TAG_GIANT:
                computerConfiguration.giantBoardConfiguration.defined = true;
                computerConfiguration.giantBoardConfiguration.base = (int)parseXml_Number(*child);
            break;

            case TAG_COPY:
                computerConfiguration.memoryCopyConfiguration.resize(++copyConfigNumber);
                computerConfiguration.memoryCopyConfiguration[copyConfigNumber-1].start = parseXml_Number(*child, "start");
                computerConfiguration.memoryCopyConfiguration[copyConfigNumber-1].end = parseXml_Number(*child, "end");
                computerConfiguration.memoryCopyConfiguration[copyConfigNumber-1].slot = (int)parseXml_Number(*child, "slot");
                computerConfiguration.memoryCopyConfiguration[copyConfigNumber-1].copy = (int)parseXml_Number(*child);
            break;

            case TAG_RAMPART:
                computerConfiguration.memoryRamPartConfiguration.resize(++ramPartConfigNumber);
                computerConfiguration.memoryRamPartConfiguration[ramPartConfigNumber-1].start = parseXml_Number(*child, "start");
                computerConfiguration.memoryRamPartConfiguration[ramPartConfigNumber-1].end = parseXml_Number(*child, "end");
            break;

            case TAG_SLOT:
                computerConfiguration.vis1870Configuration.expansionConfiguration_defined = true;
                parseXml_Slot (*child, (int)parseXml_Number(*child, "max"));
            break;

            case TAG_MCR:
                parseXml_Mcr (*child, (int)parseXml_Number(*child, "max"));
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::setMemMask(size_t configNumber, long mask)
{
    computerConfiguration.memoryConfiguration[configNumber].memMask = mask;
    if (computerConfiguration.memoryConfiguration[configNumber].memMask != 0)
    {
        computerConfiguration.memoryConfiguration[configNumber].useMemMask = true;
        computerConfiguration.memoryConfiguration[configNumber].memMask |= 0x7f;
    }
    else
        computerConfiguration.memoryConfiguration[configNumber].useMemMask = false;
}

size_t XmlParser::getMemConfig(wxString type)
{
    size_t configNumber;

    if (type == "gui")
    {
        if ((computerConfiguration.memoryConfiguration[0].type & 0xff) == UNDEFINED)
            configNumber = 0;
        else
            if ((computerConfiguration.memoryConfiguration[1].type & 0xff) == UNDEFINED)
                configNumber = 1;
            else
            {
                configNumber = memConfigNumber_++;
                computerConfiguration.memoryConfiguration.resize(configNumber+1);
            }
    }
    else
    {
        configNumber = memConfigNumber_++;
        computerConfiguration.memoryConfiguration.resize(configNumber+1);
    }
    
    return configNumber;
}

void XmlParser::setCartType(size_t configNumber, wxString type)
{
    if (type == "st2")
        computerConfiguration.memoryConfiguration[configNumber].cartType = CART_ST2;

    if (type == "ch8")
        computerConfiguration.memoryConfiguration[configNumber].cartType = CART_CH8;
}

void XmlParser::parseXml_RomRam(wxXmlNode &node, int type, size_t configNumber)
{
    wxString tagList[]=
    {
        "start",
        "end",
        "filename",
        "dump",
        "dirname",
        "pulldown",
        "mp",
        "map",
        "load_offset",
        "mcr",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_START,
        TAG_END,
        TAG_FILENAME,
        TAG_DUMP,
        TAG_DIRNAME,
        TAG_PULLDOWN,
        TAG_MP,
        TAG_MAP,
        TAG_LOAD_OFFSET,
        TAG_MCR,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString addressMap, pulldownString;
    Word address, mask, endMask;

    computerConfiguration.memoryConfiguration[configNumber].start = 0;
    computerConfiguration.memoryConfiguration[configNumber].end = 0;
    computerConfiguration.memoryConfiguration[configNumber].memMask = 0;
    if (configNumber != 0 && configNumber != 1) // this doesn't work for xml configuration where no dropdown or directory is specified....??
        computerConfiguration.memoryConfiguration[configNumber].dirname = computerConfiguration.mainDir_ ;
    computerConfiguration.memoryConfiguration[configNumber].filename = "";
    computerConfiguration.memoryConfiguration[configNumber].filename2 = "";
    computerConfiguration.memoryConfiguration[configNumber].type = type;
    computerConfiguration.memoryConfiguration[configNumber].loadOffSet.addressStart = 0;
    computerConfiguration.memoryConfiguration[configNumber].loadOffSet.offSet = 0;
    computerConfiguration.memoryConfiguration[configNumber].mcr = false;
    computerConfiguration.memoryConfiguration[configNumber].verifyFileExist = false;
    computerConfiguration.memoryConfiguration[configNumber].checkFwList = false;

    if ((type & 0xff) == NVRAM)
        computerConfiguration.memoryConfiguration[configNumber].dumpFilename = "ramdump.bin";

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_START:
                computerConfiguration.memoryConfiguration[configNumber].start = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_END:
                computerConfiguration.memoryConfiguration[configNumber].end = parseXml_Number(*child) & 0xffff;
                if (computerConfiguration.memoryConfiguration[configNumber].mcr)
                {
                    endMask = 0xFFFF;
                    mask = computerConfiguration.memoryConfiguration[configNumber].end;
                    while ((mask & 0x8000) == 0)
                    {
                        endMask = endMask >> 1;
                        mask = mask << 1;
                    }
                    computerConfiguration.memoryConfiguration[configNumber].end = endMask;
                }
            break;

            case TAG_FILENAME:
                if (computerConfiguration.memoryConfiguration[configNumber].filename != "")
                    computerConfiguration.memoryConfiguration[configNumber].filename2 = child->GetNodeContent();
                else
                    computerConfiguration.memoryConfiguration[configNumber].filename = child->GetNodeContent();

                computerConfiguration.memoryConfiguration[configNumber].verifyFileExist = (child->GetAttribute("verify", wxEmptyString) == "true");
                computerConfiguration.memoryConfiguration[configNumber].checkFwList = (child->GetAttribute("payphone_fw", wxEmptyString) == "true");
            break;

            case TAG_DUMP:
                computerConfiguration.memoryConfiguration[configNumber].dumpFilename = child->GetNodeContent();
            break;

           case TAG_DIRNAME:
                computerConfiguration.memoryConfiguration[configNumber].dirname =  dataDir_ + child->GetNodeContent();
                if (computerConfiguration.memoryConfiguration[configNumber].dirname.Right(1) != pathSeparator_)
                {
                    computerConfiguration.memoryConfiguration[configNumber].dirname += pathSeparator_;
                }
            break;

            case TAG_PULLDOWN:
                pulldownString = dataDir_ + child->GetNodeContent();
                if (pulldownString.Right(1) != pathSeparator_)
                    pulldownString += pathSeparator_;
                computerConfiguration.memoryConfiguration[configNumber].pulldownDir.Add(pulldownString);
                computerConfiguration.memoryConfiguration[configNumber].dirname = pulldownString;
                
                pulldownString = "";
                if (child->HasAttribute("mask"))
                    pulldownString = child->GetAttribute("mask", wxEmptyString);
                computerConfiguration.memoryConfiguration[configNumber].pulldownMask.Add(pulldownString);

                pulldownString = "";
                if (child->HasAttribute("exclude"))
                    pulldownString = child->GetAttribute("exclude", wxEmptyString);
                if (child->HasAttribute("exclude1"))
                    pulldownString = child->GetAttribute("exclude1", wxEmptyString);
                computerConfiguration.memoryConfiguration[configNumber].pulldownExclude.Add(pulldownString);

                pulldownString = "";
                if (child->HasAttribute("exclude2"))
                    pulldownString = child->GetAttribute("exclude2", wxEmptyString);
                computerConfiguration.memoryConfiguration[configNumber].pulldownExclude2.Add(pulldownString);
            break;

            case TAG_MP:
                if (child->GetNodeContent() == "switch")
                    computerConfiguration.nvRamMpConfiguration.followMpSwitch = true;
                else
                    if (node.GetName() == "nvram")
                        parseXml_nvRamMp(*child);
            break;

            case TAG_MAP:
                addressMap = child->GetNodeContent();
                while (addressMap != "")
                {
                    address = getNextHexDec(&addressMap);
                    if (address != 0)
                        computerConfiguration.memoryConfiguration[configNumber].mappingList.push_back(address);
                }
            break;
              
            case TAG_MCR:
                computerConfiguration.memoryConfiguration[configNumber].mcr = true;
                if (computerConfiguration.memoryConfiguration[configNumber].end != 0)
                {
                    endMask = 0xFFFF;
                    mask = computerConfiguration.memoryConfiguration[configNumber].end;
                    while ((mask & 0x8000) == 0)
                    {
                        endMask = endMask >> 1;
                        mask = mask << 1;
                    }
                    computerConfiguration.memoryConfiguration[configNumber].end = endMask;
                }
            break;
              
            case TAG_LOAD_OFFSET:
                computerConfiguration.memoryConfiguration[configNumber].loadOffSet.addressStart = parseXml_Number(*child, "address") & 0xffff;
                computerConfiguration.memoryConfiguration[configNumber].loadOffSet.offSet = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Ems(wxXmlNode &node, int type, size_t configNumber)
{
    long start, end;
    
    wxString tagList[]=
    {
        "range",
        "start",
        "end",
        "mask",
        "filename",
        "dirname",
        "out",
        "iogroup",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_RANGE,
        TAG_START,
        TAG_END,
        TAG_MASK,
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_OUT,
        TAG_IOGROUP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.emsMemoryConfiguration[configNumber].ioGroupVector.clear();
    computerConfiguration.emsMemoryConfiguration[configNumber].outputStart = 0;
    computerConfiguration.emsMemoryConfiguration[configNumber].outputEnd = 0;
    computerConfiguration.emsMemoryConfiguration[configNumber].filename = "";
    computerConfiguration.emsMemoryConfiguration[configNumber].dirname = computerConfiguration.mainDir_ ;
    computerConfiguration.emsMemoryConfiguration[configNumber].type = type;
    computerConfiguration.emsMemoryConfiguration[configNumber].output = init_IoPort();
    computerConfiguration.emsMemoryConfiguration[configNumber].addressMask = 0xffff;
    computerConfiguration.emsMemoryConfiguration[configNumber].granularity = 0;

    size_t rangeNumber = 0;
    Word mask;
    bool startEndReserved = false;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_RANGE:
                computerConfiguration.emsMemoryConfiguration[configNumber].range.resize(rangeNumber+1);
                
                if (!parseXml_Range(*child, &start, &end))
                    computerConfiguration.emsMemoryConfiguration[configNumber].range[rangeNumber].end = (Word) start & 0xffff;
                else
                    computerConfiguration.emsMemoryConfiguration[configNumber].range[rangeNumber].end = (Word) end & 0xffff;
                computerConfiguration.emsMemoryConfiguration[configNumber].range[rangeNumber].start = (Word) start & 0xffff;

                if (child->HasAttribute("addressmask"))
                    computerConfiguration.emsMemoryConfiguration[configNumber].addressMask = (Word)parseXml_Number(*child, "addressmask");

                if (child->HasAttribute("granularity"))
                    computerConfiguration.emsMemoryConfiguration[configNumber].granularity = (int)parseXml_Number(*child, "granularity");

                rangeNumber++;
            break;

            case TAG_START:
                if (!startEndReserved)
                    computerConfiguration.emsMemoryConfiguration[configNumber].range.resize(rangeNumber+1);
                startEndReserved = !startEndReserved;
                
                computerConfiguration.emsMemoryConfiguration[configNumber].range[rangeNumber].start = (int)parseXml_Number(*child) & 0xffff;
            break;

            case TAG_END:
                if (!startEndReserved)
                    computerConfiguration.emsMemoryConfiguration[configNumber].range.resize(rangeNumber+1);
                startEndReserved = !startEndReserved;
                
                computerConfiguration.emsMemoryConfiguration[configNumber].range[rangeNumber].end = (int)parseXml_Number(*child) & 0xffff;
            break;

            case TAG_FILENAME:
                computerConfiguration.emsMemoryConfiguration[configNumber].filename = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                computerConfiguration.emsMemoryConfiguration[configNumber].dirname  = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.emsMemoryConfiguration[configNumber].dirname.Right(1) != pathSeparator_)
                {
                    computerConfiguration.emsMemoryConfiguration[configNumber].dirname += pathSeparator_;
                }
            break;

            case TAG_OUT:
                if (!parseXml_Range(*child, &start, &end))
                    computerConfiguration.emsMemoryConfiguration[configNumber].output = parseXml_IoPort(*child);
                else
                {
                    if (child->HasAttribute("mask"))
                        computerConfiguration.emsMemoryConfiguration[configNumber].output.mask = parseXml_Number(*child, "mask");
                    computerConfiguration.emsMemoryConfiguration[configNumber].outputStart = (Word) start;
                    computerConfiguration.emsMemoryConfiguration[configNumber].outputEnd = (Word) end;
                }
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.emsMemoryConfiguration[configNumber].ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.emsMemoryConfiguration[configNumber].ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
    
    computerConfiguration.emsMemoryConfiguration[configNumber].page = 0;
    computerConfiguration.emsMemoryConfiguration[configNumber].maskBits = 16;
    computerConfiguration.emsMemoryConfiguration[configNumber].mask = 0xFFFF;
    
    end = 0;
    start = 0;
    
    if (computerConfiguration.emsMemoryConfiguration[configNumber].range.size() != 0)
        start = computerConfiguration.emsMemoryConfiguration[configNumber].range[0].start;
    for (std::vector<WordRange>::iterator range = computerConfiguration.emsMemoryConfiguration[configNumber].range.begin (); range != computerConfiguration.emsMemoryConfiguration[configNumber].range.end (); ++range)
    {
        if (range->end > end)
            end = range->end;
        if (range->start < start)
            start = range->start;
    }
    computerConfiguration.emsMemoryConfiguration[configNumber].startAddress = start;

    mask = end - start;

    while ((mask & 0x8000) == 0)
    {
        computerConfiguration.emsMemoryConfiguration[configNumber].maskBits--;
        computerConfiguration.emsMemoryConfiguration[configNumber].mask = computerConfiguration.emsMemoryConfiguration[configNumber].mask >> 1;
        mask = mask << 1;
    }
}

void XmlParser::parseXml_Slot(wxXmlNode &node, int maxSlots)
{
    if (maxSlots <= 0)
        maxSlots = 1;

    size_t bitNumber = maxSlots;
    computerConfiguration.slotConfiguration.slotOutputMask = 1;
    while (--bitNumber > 0)
        computerConfiguration.slotConfiguration.slotOutputMask = 1 + (computerConfiguration.slotConfiguration.slotOutputMask << 1);

    wxString tagList[]=
    {
        "start",
        "end",
        "out",
        "slotshift",
        "bankshift",
        "rom",
        "ram",
        "iogroup",
        "bank",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_START,
        TAG_END,
        TAG_OUT,
        TAG_SLOTSHIFT,
        TAG_BANKSHIFT,
        TAG_ROM,
        TAG_RAM,
        TAG_IOGROUP,
        TAG_BANK,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    Word mask;
    
    computerConfiguration.slotConfiguration.maxSlotNumber_ = maxSlots;
    computerConfiguration.slotConfiguration.slotInfo.resize(maxSlots);
    computerConfiguration.slotConfiguration.useIoGroup = false;
    computerConfiguration.slotConfiguration.slotOutputNumber = false;
    computerConfiguration.slotConfiguration.bankOutputNumber = true;
    computerConfiguration.slotConfiguration.bankOutputMask = 0;

    for (int slot=0; slot<maxSlots; slot++)
    {
        computerConfiguration.slotConfiguration.slotInfo[slot].type = UNDEFINED;
        computerConfiguration.slotConfiguration.slotInfo[slot].maxBankNumber_ = 1;
        computerConfiguration.slotConfiguration.slotInfo[slot].filename = "";
        computerConfiguration.slotConfiguration.slotInfo[slot].dirname = computerConfiguration.mainDir_ ;
        for (int ramPart = 0; ramPart<4; ramPart++)
        {
            computerConfiguration.slotConfiguration.slotInfo[slot].ramStart[ramPart] = 0;
            computerConfiguration.slotConfiguration.slotInfo[slot].ramEnd[ramPart] = 0;
        }
    }

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_START:
                computerConfiguration.slotConfiguration.start = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_END:
                computerConfiguration.slotConfiguration.end = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_OUT:
                computerConfiguration.slotConfiguration.output = parseXml_Number(*child);
            break;

            case TAG_SLOTSHIFT:
                computerConfiguration.slotConfiguration.slotOutputShift = (int)parseXml_Number(*child);
                computerConfiguration.slotConfiguration.slotOutputNumber = (child->GetAttribute("type", wxEmptyString) == "number");
                if (computerConfiguration.slotConfiguration.slotOutputNumber)
                {
                    if (maxSlots > 255)
                        maxSlots = 255;
                    
                    mask = maxSlots - 1;
                   
                    computerConfiguration.slotConfiguration.slotOutputMask = 0xFF;
                    while ((mask & 0x80) == 0)
                    {
                        computerConfiguration.slotConfiguration.slotOutputMask = computerConfiguration.slotConfiguration.slotOutputMask >> 1;
                        mask = mask << 1;
                    }
                }
                else
                {
                    if (maxSlots > 8)
                    {
                        maxSlots = 8;
                    
                        computerConfiguration.slotConfiguration.maxSlotNumber_ = maxSlots;
                        computerConfiguration.slotConfiguration.slotInfo.resize(maxSlots);
                    }
                }
            break;

            case TAG_BANKSHIFT:
                computerConfiguration.slotConfiguration.bankOutputShift = (int)parseXml_Number(*child);
                computerConfiguration.slotConfiguration.bankOutputNumber = (child->GetAttribute("type", wxEmptyString) == "number");
                computerConfiguration.slotConfiguration.bankOutputMask = (int)parseXml_Number(*child, "mask");
            break;

            case TAG_ROM:
                parseXml_SlotRomRam(*child, (int)parseXml_Number(*child, "slot"), ROM);
            break;

            case TAG_RAM:
                parseXml_SlotRomRam(*child, (int)parseXml_Number(*child, "slot"), RAM);
            break;

            case TAG_IOGROUP:
                computerConfiguration.slotConfiguration.useIoGroup = true;
            break;

            case TAG_BANK:
                parseXml_Bank(*child, (int)parseXml_Number(*child, "slot"), (int)parseXml_Number(*child, "max"));
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Bank(wxXmlNode &node, int slot, int maxBanks)
{
    computerConfiguration.slotConfiguration.banksInUse_ = true;

    if (maxBanks <= 0)
        maxBanks = 1;

    if (computerConfiguration.slotConfiguration.bankOutputNumber)
    {
        if (maxBanks > 255)
            maxBanks = 255;

        Word mask = maxBanks - 1;
        
        computerConfiguration.slotConfiguration.slotInfo[slot].bankOutputMaskInSlot = 0xFF;
        while ((mask & 0x80) == 0)
        {
            computerConfiguration.slotConfiguration.slotInfo[slot].bankOutputMaskInSlot = computerConfiguration.slotConfiguration.slotInfo[slot].bankOutputMaskInSlot >> 1;
            mask = mask << 1;
        }
    }
    else
    {
        if (maxBanks > 8)
            maxBanks = 8;

        size_t bitNumber = maxBanks;
        computerConfiguration.slotConfiguration.slotInfo[slot].bankOutputMaskInSlot = 1;
        while (--bitNumber > 0)
            computerConfiguration.slotConfiguration.slotInfo[slot].bankOutputMaskInSlot = 1 + (computerConfiguration.slotConfiguration.slotInfo[slot].bankOutputMaskInSlot << 1);
    }

    wxString tagList[]=
    {
        "out",
        "rom",
        "ram",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_ROM,
        TAG_RAM,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    
    computerConfiguration.slotConfiguration.slotInfo[slot].maxBankNumber_ = maxBanks;
    computerConfiguration.slotConfiguration.slotInfo[slot].bankInfo.resize(maxBanks);

    for (int bank=0; bank<maxBanks; bank++)
        computerConfiguration.slotConfiguration.slotInfo[slot].bankInfo[bank].type = UNDEFINED;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_ROM:
                parseXml_BankRomRam(*child, slot, (int)parseXml_Number(*child, "bank") , ROM);
            break;

            case TAG_RAM:
                parseXml_BankRomRam(*child, slot, (int)parseXml_Number(*child, "bank"), RAM);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_SlotRomRam(wxXmlNode &node, int slot, int type)
{
    if (slot >= computerConfiguration.slotConfiguration.maxSlotNumber_)
        return;
    
    computerConfiguration.slotConfiguration.slotInfo[slot].type = type;
    
    wxString tagList[]=
    {
        "filename",
        "dirname",
        "ramstart",
        "ramend",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_START,
        TAG_END,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    int ramPart;
    
    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_FILENAME:
                computerConfiguration.slotConfiguration.slotInfo[slot].filename = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                computerConfiguration.slotConfiguration.slotInfo[slot].dirname  = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.slotConfiguration.slotInfo[slot].dirname.Right(1) != pathSeparator_)
                {
                    computerConfiguration.slotConfiguration.slotInfo[slot].dirname += pathSeparator_;
                }
            break;

            case TAG_START:
                ramPart = 0;
                if (child->HasAttribute("number"))
                    ramPart = (int)parseXml_Number(*child, "number")&3;
                computerConfiguration.slotConfiguration.slotInfo[slot].ramStart[ramPart] = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_END:
                ramPart = 0;
                if (child->HasAttribute("number"))
                    ramPart = (int)parseXml_Number(*child, "number")&3;
                computerConfiguration.slotConfiguration.slotInfo[slot].ramEnd[ramPart] = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_BankRomRam(wxXmlNode &node, int slot, int bank, int type)
{
    if (slot >= computerConfiguration.slotConfiguration.maxSlotNumber_)
        return;

    if (bank >= computerConfiguration.slotConfiguration.slotInfo[slot].maxBankNumber_)
        return;

    computerConfiguration.slotConfiguration.slotInfo[slot].bankInfo[bank].type = type;
    
    wxString tagList[]=
    {
        "filename",
        "dirname",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_FILENAME,
        TAG_DIRNAME,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    
    computerConfiguration.slotConfiguration.slotInfo[slot].bankInfo[bank].filename = "";
    computerConfiguration.slotConfiguration.slotInfo[slot].bankInfo[bank].dirname = computerConfiguration.mainDir_ ;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_FILENAME:
                computerConfiguration.slotConfiguration.slotInfo[slot].bankInfo[bank].filename = child->GetNodeContent();
            break;

            case TAG_DIRNAME:
                computerConfiguration.slotConfiguration.slotInfo[slot].bankInfo[bank].dirname  = dataDir_ + child->GetNodeContent();
                if (computerConfiguration.slotConfiguration.slotInfo[slot].bankInfo[bank].dirname.Right(1) != pathSeparator_)
                {
                    computerConfiguration.slotConfiguration.slotInfo[slot].bankInfo[bank].dirname += pathSeparator_;
                }
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Mcr(wxXmlNode &node, int maxMaps)
{
    if (maxMaps <= 0)
        maxMaps = 1;

    size_t bitNumber = maxMaps;
    computerConfiguration.mcrConfiguration.output.mask = 1;
    while (--bitNumber > 0)
        computerConfiguration.mcrConfiguration.output.mask = 1 + (computerConfiguration.mcrConfiguration.output.mask << 1);

    wxString tagList[]=
    {
        "start",
        "end",
        "out",
        "in",
        "map",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_START,
        TAG_END,
        TAG_OUT,
        TAG_IN,
        TAG_MAP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    
    computerConfiguration.mcrConfiguration.maxMapNumber_ = maxMaps;
    computerConfiguration.mcrConfiguration.mapInfo.resize(maxMaps);
    
    for (int i=0; i<maxMaps; i++)
        computerConfiguration.mcrConfiguration.mapInfo[i].defined = false;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_START:
                computerConfiguration.mcrConfiguration.start = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_END:
                computerConfiguration.mcrConfiguration.end = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "mcr")
                    computerConfiguration.mcrConfiguration.output = parseXml_IoPort(*child);
            break;

            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "bbat")
                    computerConfiguration.mcrConfiguration.bbat = parseXml_IoPort(*child);
            break;

            case TAG_MAP:
                parseXml_Map(*child, (int)parseXml_Number(*child, "map_num"));
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_Map(wxXmlNode &node, int mapNum)
{
    if (mapNum >= computerConfiguration.mcrConfiguration.maxMapNumber_)
        return;
        
    computerConfiguration.mcrConfiguration.mapInfo[mapNum].defined = true;

    wxString tagList[]=
    {
        "rom",
        "ram",
        "nvram",
        "io",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_ROM,
        TAG_RAM,
        TAG_NVRAM,
        TAG_IO,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
        
    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_ROM:
                parseXml_MapRomRam(*child, mapNum, (int)parseXml_Number(*child, "mem_num"), ROM);
            break;

            case TAG_RAM:
                parseXml_MapRomRam(*child, mapNum, (int)parseXml_Number(*child, "mem_num"), RAM);
            break;
                
            case TAG_NVRAM:
                parseXml_MapRomRam(*child, mapNum, (int)parseXml_Number(*child, "mem_num"), NVRAM);
            break;
                
            case TAG_IO:
                parseXml_MapIO(*child, (int)parseXml_Number(*child, "mem_num"));
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_MapRomRam(wxXmlNode &node, int mapNum, int memNum, int type)
{
    wxString tagList[]=
    {
        "start",
        "end",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_START,
        TAG_END,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    long segmentNumber = computerConfiguration.mcrConfiguration.mapInfo[mapNum].mapMemInfo.size();

    computerConfiguration.mcrConfiguration.mapInfo[mapNum].mapMemInfo.resize(segmentNumber+1);
    computerConfiguration.mcrConfiguration.mapInfo[mapNum].mapMemInfo[segmentNumber].type = type;
    computerConfiguration.mcrConfiguration.mapInfo[mapNum].mapMemInfo[segmentNumber].memNumber = memNum;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_START:
                computerConfiguration.mcrConfiguration.mapInfo[mapNum].mapMemInfo[segmentNumber].start = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_END:
                computerConfiguration.mcrConfiguration.mapInfo[mapNum].mapMemInfo[segmentNumber].end = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_MapIO(wxXmlNode &node, int memNum)
{
    wxString tagList[]=
    {
        "start",
        "end",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_START,
        TAG_END,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    computerConfiguration.mcrConfiguration.ioMemNumber = memNum;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_START:
                computerConfiguration.mcrConfiguration.ioStart = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_END:
                computerConfiguration.mcrConfiguration.ioEnd = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_portExt(wxXmlNode &node, int type, size_t configNumber)
{
    wxString tagList[]=
    {
        "out",
        "in",
        "start",
        "end",
        "iogroup",
        "dump",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_OUT,
        TAG_IN,
        TAG_START,
        TAG_END,
        TAG_IOGROUP,
        TAG_DUMP,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.memoryConfiguration[configNumber].start = 0;
    computerConfiguration.memoryConfiguration[configNumber].end = 0;
    computerConfiguration.memoryConfiguration[configNumber].type = type;
    computerConfiguration.memoryMapperConfiguration.ioGroupVector.clear();
    computerConfiguration.memoryMapperConfiguration.addressOutputs.clear();
    computerConfiguration.memoryMapperConfiguration.selectOutput = init_IoPort();
    computerConfiguration.memoryMapperConfiguration.writeOutput = init_IoPort();
    computerConfiguration.memoryMapperConfiguration.input = init_IoPort();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_START:
                computerConfiguration.memoryConfiguration[configNumber].start = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_END:
                computerConfiguration.memoryConfiguration[configNumber].end = parseXml_Number(*child) & 0xffff;
            break;

            case TAG_IN:
                computerConfiguration.memoryMapperConfiguration.input = parseXml_IoPort(*child, PORT_EXTENDER_IN);
            break;

            case TAG_OUT:
                if (child->HasAttribute("slot"))
                {
                    AddressOutput addrOut;
                    addrOut.address = (Word)parseXml_Number(*child) & 0xFFFF;
                    addrOut.slot = (Byte)parseXml_Number(*child, "slot");
                    addrOut.mask = 0xFF;
                    if (child->HasAttribute("mask"))
                        addrOut.mask = (Byte)parseXml_Number(*child, "mask");
                    computerConfiguration.memoryMapperConfiguration.addressOutputs.push_back(addrOut);
                }
                else if (child->GetAttribute("type", wxEmptyString) == "select")
                    computerConfiguration.memoryMapperConfiguration.selectOutput = parseXml_IoPort(*child, PORT_EXTENDER_SELECT_OUT);
                else if (child->GetAttribute("type", wxEmptyString) == "write")
                    computerConfiguration.memoryMapperConfiguration.writeOutput = parseXml_IoPort(*child, PORT_EXTENDER_WRITE_OUT);
            break;

            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.memoryMapperConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.memoryMapperConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_DUMP:
                computerConfiguration.memoryMapperConfiguration.dumpFilename = child->GetNodeContent();
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_RtcCdp1879(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "iogroup",
        "ef",
        "int",
        "base",
        "freeze",
        "control",
        "second",
        "minute",
        "hour",
        "date",
        "month",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IOGROUP,
        TAG_EF,
        TAG_INTERRUPT,
        TAG_BASE,
        TAG_FREEZE,
        TAG_CONTROL,
        TAG_SECOND,
        TAG_MINUTE,
        TAG_HOUR,
        TAG_DATE,
        TAG_MONTH,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.rtcCdp1879Configuration.ioGroupVector.clear();
    computerConfiguration.rtcCdp1879Configuration.defined = true;
    computerConfiguration.rtcCdp1879Configuration.ef = init_EfFlag();
    computerConfiguration.rtcCdp1879Configuration.interrupt = false;
    
    computerConfiguration.rtcCdp1879Configuration.picInterrupt = 0;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.rtcCdp1879Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.rtcCdp1879Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_EF:
                computerConfiguration.rtcCdp1879Configuration.ef = parseXml_EfFlag(*child, RTC_EF);
            break;

            case TAG_INTERRUPT:
                computerConfiguration.rtcCdp1879Configuration.interrupt = true;
                computerConfiguration.rtcCdp1879Configuration.picInterrupt = (int)parseXml_Number(*child);
            break;

            case TAG_BASE:
                computerConfiguration.rtcCdp1879Configuration.base = (int)parseXml_Number(*child);
                computerConfiguration.rtcCdp1879Configuration.freeze = computerConfiguration.rtcCdp1879Configuration.base + 1;
                computerConfiguration.rtcCdp1879Configuration.second = computerConfiguration.rtcCdp1879Configuration.base + 2;
                computerConfiguration.rtcCdp1879Configuration.minute = computerConfiguration.rtcCdp1879Configuration.base + 3;
                computerConfiguration.rtcCdp1879Configuration.hour = computerConfiguration.rtcCdp1879Configuration.base + 4;
                computerConfiguration.rtcCdp1879Configuration.date = computerConfiguration.rtcCdp1879Configuration.base + 5;
                computerConfiguration.rtcCdp1879Configuration.month = computerConfiguration.rtcCdp1879Configuration.base + 6;
                computerConfiguration.rtcCdp1879Configuration.control = computerConfiguration.rtcCdp1879Configuration.base + 7;
            break;

            case TAG_FREEZE:
                computerConfiguration.rtcCdp1879Configuration.freeze = (int)parseXml_Number(*child);
            break;
            
            case TAG_CONTROL:
                computerConfiguration.rtcCdp1879Configuration.control = (int)parseXml_Number(*child);
            break;

            case TAG_SECOND:
                computerConfiguration.rtcCdp1879Configuration.second = (int)parseXml_Number(*child);
            break;

            case TAG_MINUTE:
                computerConfiguration.rtcCdp1879Configuration.minute = (int)parseXml_Number(*child);
            break;

            case TAG_HOUR:
                computerConfiguration.rtcCdp1879Configuration.hour = (int)parseXml_Number(*child);
            break;

            case TAG_DATE:
                computerConfiguration.rtcCdp1879Configuration.date = (int)parseXml_Number(*child);
            break;

            case TAG_MONTH:
                computerConfiguration.rtcCdp1879Configuration.month = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_RtcM48T58(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "iogroup",
        "control",
        "second",
        "minute",
        "hour",
        "day",
        "date",
        "month",
        "year",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IOGROUP,
        TAG_CONTROL,
        TAG_SECOND,
        TAG_MINUTE,
        TAG_HOUR,
        TAG_DAY,
        TAG_DATE,
        TAG_MONTH,
        TAG_YEAR,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.rtcM48t58Configuration.ioGroupVector.clear();
    computerConfiguration.rtcM48t58Configuration.defined = true;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.rtcM48t58Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.rtcM48t58Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_CONTROL:
                computerConfiguration.rtcM48t58Configuration.control = (int)parseXml_Number(*child);
            break;

            case TAG_SECOND:
                computerConfiguration.rtcM48t58Configuration.second = (int)parseXml_Number(*child);
            break;

            case TAG_MINUTE:
                computerConfiguration.rtcM48t58Configuration.minute = (int)parseXml_Number(*child);
            break;

            case TAG_HOUR:
                computerConfiguration.rtcM48t58Configuration.hour = (int)parseXml_Number(*child);
            break;

            case TAG_DAY:
                computerConfiguration.rtcM48t58Configuration.day = (int)parseXml_Number(*child);
            break;

            case TAG_DATE:
                computerConfiguration.rtcM48t58Configuration.date = (int)parseXml_Number(*child);
            break;

            case TAG_MONTH:
                computerConfiguration.rtcM48t58Configuration.month = (int)parseXml_Number(*child);
            break;

            case TAG_YEAR:
                computerConfiguration.rtcM48t58Configuration.year = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_RtcDS12887(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "iogroup",
        "in",
        "out",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IOGROUP,
        TAG_IN,
        TAG_OUT,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;
    
    computerConfiguration.rtcDs12887Configuration.ioGroupVector.clear();
    computerConfiguration.rtcDs12887Configuration.defined = true;
    computerConfiguration.rtcDs12887Configuration.outputSelectPort = init_IoPort();
    computerConfiguration.rtcDs12887Configuration.outputWritePort = init_IoPort();
    computerConfiguration.rtcDs12887Configuration.input = init_IoPort();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.rtcDs12887Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.rtcDs12887Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_IN:
                computerConfiguration.rtcDs12887Configuration.input = parseXml_IoPort(*child, RTC_READ_PORT_IN);
            break;

            case TAG_OUT:
                if (child->GetAttribute("type", wxEmptyString) == "select")
                    computerConfiguration.rtcDs12887Configuration.outputSelectPort = parseXml_IoPort(*child, RTC_SELECT_PORT_OUT);
                if (child->GetAttribute("type", wxEmptyString) == "write")
                    computerConfiguration.rtcDs12887Configuration.outputWritePort = parseXml_IoPort(*child, RTC_WRITE_PORT_OUT);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}


void XmlParser::parseXml_RtcMM58174(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "iogroup",
        "base",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IOGROUP,
        TAG_BASE,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;

    computerConfiguration.rtcMm58174Configuration.ioGroupVector.clear();
    computerConfiguration.rtcMm58174Configuration.defined = true;
    computerConfiguration.rtcMm58174Configuration.base = 0;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.rtcMm58174Configuration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.rtcMm58174Configuration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_BASE:
                computerConfiguration.rtcMm58174Configuration.base = (int)parseXml_Number(*child);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_UsbSuperBoard(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "iogroup",
        "in",
        "out",
        "ef",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IOGROUP,
        TAG_IN,
        TAG_OUT,
        TAG_EF,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;
    
    computerConfiguration.superBoardConfiguration.ioGroupVector.clear();
    computerConfiguration.superBoardConfiguration.defined = true;
    computerConfiguration.superBoardConfiguration.input5 = init_IoPort();
    computerConfiguration.superBoardConfiguration.input6 = init_IoPort();
    computerConfiguration.superBoardConfiguration.output = init_IoPort();
    computerConfiguration.superBoardConfiguration.ef = init_EfFlag();

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.superBoardConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.superBoardConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_IN:
                if (child->GetAttribute("type", wxEmptyString) == "ef")
                    computerConfiguration.superBoardConfiguration.input6 = parseXml_IoPort(*child, SUPERBOARD_RESET_EF_IN);
                if (child->GetAttribute("type", wxEmptyString) == "usb")
                    computerConfiguration.superBoardConfiguration.input5 = parseXml_IoPort(*child, SUPERBOARD_UART_IN);
            break;

            case TAG_OUT:
                computerConfiguration.superBoardConfiguration.output = parseXml_IoPort(*child, SUPERBOARD_UART_OUT);
            break;

            case TAG_EF:
                computerConfiguration.superBoardConfiguration.ef = parseXml_EfFlag(*child, SUPERBOARD_EF);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}

void XmlParser::parseXml_nvRamMp(wxXmlNode &node)
{
    wxString tagList[]=
    {
        "iogroup",
        "in",
        "comment",
        "undefined"
    };

    enum
    {
        TAG_IOGROUP,
        TAG_IN,
        TAG_COMMENT,
        TAG_UNDEFINED
    };
    
    int tagTypeInt;
    wxString iogroup;
    size_t ioGroupNumber = 0;
    
    computerConfiguration.nvRamMpConfiguration.ioGroupVector.clear();
    computerConfiguration.nvRamMpConfiguration.defined = true;

    wxXmlNode *child = node.GetChildren();
    while (child)
    {
        wxString childName = child->GetName();

        tagTypeInt = 0;
        while (tagTypeInt != TAG_UNDEFINED && tagList[tagTypeInt] != childName)
            tagTypeInt++;

        switch (tagTypeInt)
        {
            case TAG_IOGROUP:
                iogroup = child->GetNodeContent();
                while (iogroup != "")
                {
                    computerConfiguration.nvRamMpConfiguration.ioGroupVector.resize(ioGroupNumber+1);
                    computerConfiguration.nvRamMpConfiguration.ioGroupVector[ioGroupNumber++] = (int)getNextHexDec(&iogroup) & 0xff;
                }
            break;

            case TAG_IN:
                computerConfiguration.nvRamMpConfiguration.input = parseXml_IoPort(*child, NVRAM_MEMORY_PROTECT_IN);
            break;

            case TAG_COMMENT:
            break;

            default:
                warningText_ += "Unkown tag: ";
                warningText_ += childName;
                warningText_ += "\n";
            break;
        }
        
        child = child->GetNext();
    }
}
