-----------------------------------------------------------------------
-- Jpx TseEquities ToSTNeT Flex v19.5 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Japan Exchange Group
--   Version: 19.5
--   Publication: Friday, September 25, 2026
--   Model: Jpx.TseEquities.ToSTNeT.Flex.v19.5
--   Specification: 04_FLEX Connection Specification ToSTNeT DS.19.0.pdf
--   Specification: 01_FLEX Connection Specification Common Items DS.19.5.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-----------------------------------------------------------------------

-- Jpx TseEquities ToSTNeT Flex 19.5 Protocol
local omi_jpx_tseequities_tostnet_flex_v19_5 = Proto("Omi.Jpx.TseEquities.ToSTNeT.Flex.v19.5", "Jpx TseEquities ToSTNeT Flex 19.5")

-- Protocol table
local jpx_tseequities_tostnet_flex_v19_5 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Jpx TseEquities ToSTNeT Flex 19.5 Fields
omi_jpx_tseequities_tostnet_flex_v19_5.fields.blank_issue_code = ProtoField.new("Blank Issue Code", "jpx.tseequities.tostnet.flex.v19.5.blankissuecode", ftypes.STRING, nil, nil, nil, "Issue Code of a Control, Index or Statistics Message or of ToSTNeT market information, set to spaces.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.cb_issue_code = ProtoField.new("CB Issue Code", "jpx.tseequities.tostnet.flex.v19.5.cbissuecode", ftypes.STRING, nil, nil, nil, "Issue Code layout used when Issue Classification Large Classification is 02 CB-Related. The figure carries no label of its own in 5.3.3 (7). FLEX Issue Code is set with right-align.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.cb_proper_name_code = ProtoField.new("CB Proper Name Code", "jpx.tseequities.tostnet.flex.v19.5.cbpropernamecode", ftypes.STRING, nil, nil, nil, "Proper Name Code.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.cb_reserved_code = ProtoField.new("CB Reserved Code", "jpx.tseequities.tostnet.flex.v19.5.cbreservedcode", ftypes.STRING, nil, nil, nil, "Reserved Code.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.cb_space = ProtoField.new("CB Space", "jpx.tseequities.tostnet.flex.v19.5.cbspace", ftypes.STRING, nil, nil, nil, "Space.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.control_medium_classification = ProtoField.new("Control Medium Classification", "jpx.tseequities.tostnet.flex.v19.5.controlmediumclassification", ftypes.STRING, nil, nil, nil, "Medium Classification of a Control Message. Indicates details and other information.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.exchange_code = ProtoField.new("Exchange Code", "jpx.tseequities.tostnet.flex.v19.5.exchangecode", ftypes.STRING, nil, nil, nil, "Exchange the information belongs to. This section is a space in Control Message.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.index_medium_classification = ProtoField.new("Index Medium Classification", "jpx.tseequities.tostnet.flex.v19.5.indexmediumclassification", ftypes.STRING, nil, nil, nil, "Medium Classification of a Index Message. Indicates details and other information.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.issue_basic_medium_classification = ProtoField.new("Issue Basic Medium Classification", "jpx.tseequities.tostnet.flex.v19.5.issuebasicmediumclassification", ftypes.STRING, nil, nil, nil, "Medium Classification of a Issue Basic Message. Indicates details and other information.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.issue_classification = ProtoField.new("Issue Classification", "jpx.tseequities.tostnet.flex.v19.5.issueclassification", ftypes.STRING, nil, nil, nil, "Set in issue realtime message and issue basic message. In the case of Control, Index and Statistics Message, space is set.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.issue_classification_large_classification = ProtoField.new("Issue Classification Large Classification", "jpx.tseequities.tostnet.flex.v19.5.issueclassificationlargeclassification", ftypes.STRING, nil, nil, nil, "Large Classification of the Issue Classification Code.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.issue_classification_medium_classification = ProtoField.new("Issue Classification Medium Classification", "jpx.tseequities.tostnet.flex.v19.5.issueclassificationmediumclassification", ftypes.STRING, nil, nil, nil, "Medium Classification of the Issue Classification Code. Under Large Classification 01 Stock-Related: 11 Prime Market (Domestic Stock), 12 Standard Market (Domestic Stock), 13 Prime Market (Foreign Stock), 14 Growth Market (Domestic Stock), 15 Domestic Beneficiary Certificate of Investment Trust, 16 Foreign Beneficiary Certificate of Investment Trust, 17 Preferred Share, 18 Growth Market (Foreign Stock), 19 Investment Certificate, 21 Standard Market (Foreign Stock), 22 TOKYO PRO Market (Domestic Stock), 23 TOKYO PRO Market (Foreign Stock), 99 Test Issue. Under Large Classification 02 CB-Related: 11 CB, 13 SW (It is not used for time being), 14 Exchangeable Bond.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.issue_realtime_medium_classification = ProtoField.new("Issue Realtime Medium Classification", "jpx.tseequities.tostnet.flex.v19.5.issuerealtimemediumclassification", ftypes.STRING, nil, nil, nil, "Medium Classification of a Issue Realtime Message. Indicates details and other information.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.lot_size_unit_flag = ProtoField.new("Lot Size Unit Flag", "jpx.tseequities.tostnet.flex.v19.5.lotsizeunitflag", ftypes.STRING, nil, nil, nil, "Indicates that this is the lot size unit flag.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.market_identification_flag = ProtoField.new("Market Identification Flag", "jpx.tseequities.tostnet.flex.v19.5.marketidentificationflag", ftypes.STRING, nil, nil, nil, "Indicates the flag for identifying ToSTNeT market.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.market_state_flag = ProtoField.new("Market State Flag", "jpx.tseequities.tostnet.flex.v19.5.marketstateflag", ftypes.STRING, nil, nil, nil, "Indicates the state of trading halt for the issue on the ToSTNeT.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.message_length = ProtoField.new("Message Length", "jpx.tseequities.tostnet.flex.v19.5.messagelength", ftypes.UINT24, nil, nil, nil, "Total Length: Control Code (DC1 and DC2) + Service Header Section + User Data Section (including DC3). Right-align the data, suppress space in the leading space.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.message_serial_no = ProtoField.new("Message Serial No", "jpx.tseequities.tostnet.flex.v19.5.messageserialno", ftypes.STRING, nil, nil, nil, "Numbered from 1 on each Multicast Group, with the multicast group number in the first to third byte")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.message_type = ProtoField.new("Message Type", "jpx.tseequities.tostnet.flex.v19.5.messagetype", ftypes.STRING, nil, nil, nil, "Large Classification indicates Message Type, and Medium Classification indicates details and other information")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.message_type_large_classification = ProtoField.new("Message Type Large Classification", "jpx.tseequities.tostnet.flex.v19.5.messagetypelargeclassification", ftypes.STRING, nil, nil, nil, "Large Classification indicates Message Type.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.multicast_group_number = ProtoField.new("Multicast Group Number", "jpx.tseequities.tostnet.flex.v19.5.multicastgroupnumber", ftypes.UINT16, nil, nil, nil, "Multicast group number, set in the first to third byte of the Message Serial No.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.other_issue_code = ProtoField.new("Other Issue Code", "jpx.tseequities.tostnet.flex.v19.5.otherissuecode", ftypes.STRING, nil, nil, nil, "Issue Code for an Issue Classification Large Classification that 5.3.3 (6) does not list.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.other_medium_classification = ProtoField.new("Other Medium Classification", "jpx.tseequities.tostnet.flex.v19.5.othermediumclassification", ftypes.STRING, nil, nil, nil, "Medium Classification of a Message Type whose Large Classification 5.3.3 (3) does not list. The two bytes are on the wire either way, so they are read rather than skipped.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.precise_time = ProtoField.new("Precise Time", "jpx.tseequities.tostnet.flex.v19.5.precisetime", ftypes.STRING, nil, nil, nil, "Indicates the time at which the trade was established.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.price = ProtoField.new("Price", "jpx.tseequities.tostnet.flex.v19.5.price", ftypes.STRING)
omi_jpx_tseequities_tostnet_flex_v19_5.fields.price_code = ProtoField.new("Price Code", "jpx.tseequities.tostnet.flex.v19.5.pricecode", ftypes.STRING, nil, nil, nil, "Indicates the price code for the transaction.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.price_value = ProtoField.new("Price Value", "jpx.tseequities.tostnet.flex.v19.5.pricevalue", ftypes.DOUBLE, nil, nil, nil, "Indicates that this is the trade price.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.reserved_2 = ProtoField.new("Reserved 2", "jpx.tseequities.tostnet.flex.v19.5.reserved2", ftypes.STRING, nil, nil, nil, "This item is reserved.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.separation_between_service_header_and_data_section = ProtoField.new("Separation Between Service Header And Data Section", "jpx.tseequities.tostnet.flex.v19.5.separationbetweenserviceheaderanddatasection", ftypes.UINT8, nil, nil, nil, "Control Code DC2 (0x12), Separation between Service Header and Data Section")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.separation_of_tag = ProtoField.new("Separation Of Tag", "jpx.tseequities.tostnet.flex.v19.5.separationoftag", ftypes.UINT8, nil, nil, nil, "Control Code DC3 (0x13) between tags, or DC1 (0x11) on the tag that ends the message")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.sequence_number = ProtoField.new("Sequence Number", "jpx.tseequities.tostnet.flex.v19.5.sequencenumber", ftypes.UINT32, nil, nil, nil, "Numbered in sequence, beginning with 00000001. Space is set in the case of Backup Information, All-Day Information or Issue Basic Information, and the requested serial number which was used for the UDP message is set in Retransmission.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.session_distinction = ProtoField.new("Session Distinction", "jpx.tseequities.tostnet.flex.v19.5.sessiondistinction", ftypes.STRING, nil, nil, nil, "Indicates the session in which the new information is generated. Set in Issue Real-time Message (FLEX Standard, ToSTNeT) and Index Message; for Issue Basic Message, Statistics Message and Control Message, spaces is set.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.sign = ProtoField.new("Sign", "jpx.tseequities.tostnet.flex.v19.5.sign", ftypes.STRING, nil, nil, nil, "Indicates Sign of Price.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.start_end_flag = ProtoField.new("Start End Flag", "jpx.tseequities.tostnet.flex.v19.5.startendflag", ftypes.STRING, nil, nil, nil, "Indicates the flag for identifying the distinction between start and end.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.start_of_message = ProtoField.new("Start Of Message", "jpx.tseequities.tostnet.flex.v19.5.startofmessage", ftypes.UINT8, nil, nil, nil, "Control Code DC1 (0x11), Start of a message")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.state = ProtoField.new("State", "jpx.tseequities.tostnet.flex.v19.5.state", ftypes.STRING)
omi_jpx_tseequities_tostnet_flex_v19_5.fields.state_flag = ProtoField.new("State Flag", "jpx.tseequities.tostnet.flex.v19.5.stateflag", ftypes.STRING, nil, nil, nil, "Indicates the state of trading halt for the issue on the ToSTNeT.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.statistics_medium_classification = ProtoField.new("Statistics Medium Classification", "jpx.tseequities.tostnet.flex.v19.5.statisticsmediumclassification", ftypes.STRING, nil, nil, nil, "Medium Classification of a Statistics Message. Indicates details and other information.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.stock_issue_code = ProtoField.new("Stock Issue Code", "jpx.tseequities.tostnet.flex.v19.5.stockissuecode", ftypes.STRING, nil, nil, nil, "Issue Code layout a. Stocks, used when Issue Classification Large Classification is 01 Stock-Related. FLEX Issue Code is set with right-align.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.stock_proper_name_code = ProtoField.new("Stock Proper Name Code", "jpx.tseequities.tostnet.flex.v19.5.stockpropernamecode", ftypes.STRING, nil, nil, nil, "Proper Name Code.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.stock_reserved_code = ProtoField.new("Stock Reserved Code", "jpx.tseequities.tostnet.flex.v19.5.stockreservedcode", ftypes.STRING, nil, nil, nil, "Reserved Code. Space is set on the reserved code of a Mother Stock.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.stock_space = ProtoField.new("Stock Space", "jpx.tseequities.tostnet.flex.v19.5.stockspace", ftypes.STRING, nil, nil, nil, "Space.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.tag_id = ProtoField.new("Tag ID", "jpx.tseequities.tostnet.flex.v19.5.tagid", ftypes.STRING, nil, nil, nil, "Tag ID is numbered using 1 to 9 and A to Z. Different tags are used for different information classifications.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.tag_information = ProtoField.new("Tag Information", "jpx.tseequities.tostnet.flex.v19.5.taginformation", ftypes.STRING, nil, nil, nil, "One tag: its two character Tag ID, its data, and the control code that closes it (DC3 between tags, DC1 at the end of the message)")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.test_mode_flag = ProtoField.new("Test Mode Flag", "jpx.tseequities.tostnet.flex.v19.5.testmodeflag", ftypes.STRING, nil, nil, nil, "Indicates the flag for identifying the distinction between real and test operation.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.time = ProtoField.new("Time", "jpx.tseequities.tostnet.flex.v19.5.time", ftypes.STRING, nil, nil, nil, "Indicates time.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.time_symbol = ProtoField.new("Time Symbol", "jpx.tseequities.tostnet.flex.v19.5.timesymbol", ftypes.STRING, nil, nil, nil, "Time Symbol.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.trading_halt = ProtoField.new("Trading Halt", "jpx.tseequities.tostnet.flex.v19.5.tradinghalt", ftypes.STRING)
omi_jpx_tseequities_tostnet_flex_v19_5.fields.trading_volume = ProtoField.new("Trading Volume", "jpx.tseequities.tostnet.flex.v19.5.tradingvolume", ftypes.STRING)
omi_jpx_tseequities_tostnet_flex_v19_5.fields.trading_volume_turnover_unit_flag = ProtoField.new("Trading Volume Turnover Unit Flag", "jpx.tseequities.tostnet.flex.v19.5.tradingvolumeturnoverunitflag", ftypes.STRING, nil, nil, nil, "Indicates the trading volume/turnover unit flag.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.trading_volume_value = ProtoField.new("Trading Volume Value", "jpx.tseequities.tostnet.flex.v19.5.tradingvolumevalue", ftypes.STRING, nil, nil, nil, "Indicatds the trading volume.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.transaction_identification_flag = ProtoField.new("Transaction Identification Flag", "jpx.tseequities.tostnet.flex.v19.5.transactionidentificationflag", ftypes.STRING, nil, nil, nil, "Indicates the identification of the transaction.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.turnover = ProtoField.new("Turnover", "jpx.tseequities.tostnet.flex.v19.5.turnover", ftypes.STRING)
omi_jpx_tseequities_tostnet_flex_v19_5.fields.turnover_value = ProtoField.new("Turnover Value", "jpx.tseequities.tostnet.flex.v19.5.turnovervalue", ftypes.STRING, nil, nil, nil, "Indiactes the turnover.")

-- Jpx TseEquities ToSTNeT Flex 19.5 Framing
omi_jpx_tseequities_tostnet_flex_v19_5.fields.service_header = ProtoField.new("Service Header", "jpx.tseequities.tostnet.flex.v19.5.serviceheader", ftypes.STRING, nil, nil, nil, "Jpx Flex 39 byte service header, common to all message types")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.udp_packet = ProtoField.new("Udp Packet", "jpx.tseequities.tostnet.flex.v19.5.udppacket", ftypes.STRING, nil, nil, nil, "One Flex user message per datagram: DC1, Service Header, DC2, then the tags")

-- Jpx TseEquities ToSTNeT 19.5 Application Messages
omi_jpx_tseequities_tostnet_flex_v19_5.fields.control_message = ProtoField.new("Control Message", "jpx.tseequities.tostnet.flex.v19.5.controlmessage", ftypes.STRING, nil, nil, nil, "In this tag, the test mode flag and the start/end flag that are used in a control message will be set. This tag will be edited into a control message (communication control and health check control) for output.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.tostnet_byissue_information_message = ProtoField.new("ToSTNeT By-Issue Information Message", "jpx.tseequities.tostnet.flex.v19.5.tostnetbyissueinformationmessage", ftypes.STRING, nil, nil, nil, "In this tag, information concerning trade and trading halt for an issue (single-issue transaction, basket transaction, or closing price transaction) on the ToSTNeT is set. This data appears as part of realtime data.")
omi_jpx_tseequities_tostnet_flex_v19_5.fields.tostnet_market_information_message = ProtoField.new("ToSTNeT Market Information Message", "jpx.tseequities.tostnet.flex.v19.5.tostnetmarketinformationmessage", ftypes.STRING, nil, nil, nil, "In this tag, state information on the ToSTNeT will be set. This data appears as part of realtime data.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_jpx_tseequities_tostnet_flex_v19_5.experts.not_a_number = ProtoExpert.new("jpx.tseequities.tostnet.flex.v19.5.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Jpx TseEquities ToSTNeT Flex 19.5 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true

-- Register Jpx TseEquities ToSTNeT Flex 19.5 Show Options
omi_jpx_tseequities_tostnet_flex_v19_5.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_jpx_tseequities_tostnet_flex_v19_5.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_jpx_tseequities_tostnet_flex_v19_5.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")

-- Handle changed preferences
function omi_jpx_tseequities_tostnet_flex_v19_5.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_jpx_tseequities_tostnet_flex_v19_5.prefs.show_application_messages then
    show.application_messages = omi_jpx_tseequities_tostnet_flex_v19_5.prefs.show_application_messages
  end
  if show.headers ~= omi_jpx_tseequities_tostnet_flex_v19_5.prefs.show_headers then
    show.headers = omi_jpx_tseequities_tostnet_flex_v19_5.prefs.show_headers
  end
  if show.structs ~= omi_jpx_tseequities_tostnet_flex_v19_5.prefs.show_structs then
    show.structs = omi_jpx_tseequities_tostnet_flex_v19_5.prefs.show_structs
  end
end


-----------------------------------------------------------------------
-- Declare Tree Item Methods
-----------------------------------------------------------------------

-- Fetched once, so a call skips looking its method up on the item
local tree = {
  add = TreeItem.add,
  add_le = TreeItem.add_le,
  set_len = TreeItem.set_len,
  append_text = TreeItem.append_text,
  set_generated = TreeItem.set_generated,
}


-----------------------------------------------------------------------
-- Protocol Functions
-----------------------------------------------------------------------

-- trim trailing spaces
trim_right_spaces = function(str)
  local finish = str:len()

  while finish > 0 and str:byte(finish) == 0x20 do
    finish = finish - 1
  end

  return str:sub(1, finish)
end

-- trim leading spaces
trim_left_spaces = function(str)
  local start = 1

  while start <= str:len() and str:byte(start) == 0x20 do
    start = start + 1
  end

  return str:sub(start)
end

-- trim leading zeros
trim_left_zeros = function(str)
  local start = 1

  while start < str:len() and str:byte(start) == 0x30 do
    start = start + 1
  end

  return str:sub(start)
end

-- is every character a digit
is_digits = function(str)
  if str:len() == 0 then
    return false
  end

  for index = 1, str:len() do
    local byte = str:byte(index)

    if byte < 0x30 or byte > 0x39 then
      return false
    end
  end

  return true
end

-- the number a digit run of implied decimal places spells
format_implied_decimal_text = function(str, places)
  local digits = trim_left_spaces(str)
  local sign = ""
  local first = digits:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    digits = digits:sub(2)
  end

  if not is_digits(digits) then
    return nil
  end

  digits = trim_left_zeros(digits)

  while digits:len() <= places do
    digits = "0"..digits
  end

  return sign..digits:sub(1, digits:len() - places).."."..digits:sub(-places)
end


-----------------------------------------------------------------------
-- Jpx TseEquities ToSTNeT Flex 19.5 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Blank Issue Code: Issue Code of a Control, Index or Statistics Message or of ToSTNeT market
-- information, set to spaces.

jpx_tseequities_tostnet_flex_v19_5.blank_issue_code = {}

-- Size: Blank Issue Code
jpx_tseequities_tostnet_flex_v19_5.blank_issue_code.size = 12

-- Display: Blank Issue Code
jpx_tseequities_tostnet_flex_v19_5.blank_issue_code.display = function(value)
  return "Blank Issue Code: "..value
end

-- Dissect: Blank Issue Code
jpx_tseequities_tostnet_flex_v19_5.blank_issue_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.blank_issue_code.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.blank_issue_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.blank_issue_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- CB Proper Name Code: Proper Name Code.

jpx_tseequities_tostnet_flex_v19_5.cb_proper_name_code = {}

-- Size: CB Proper Name Code
jpx_tseequities_tostnet_flex_v19_5.cb_proper_name_code.size = 4

-- Display: CB Proper Name Code
jpx_tseequities_tostnet_flex_v19_5.cb_proper_name_code.display = function(value)
  return "CB Proper Name Code: "..value
end

-- Dissect: CB Proper Name Code
jpx_tseequities_tostnet_flex_v19_5.cb_proper_name_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.cb_proper_name_code.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.cb_proper_name_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.cb_proper_name_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- CB Reserved Code: Reserved Code.

jpx_tseequities_tostnet_flex_v19_5.cb_reserved_code = {}

-- Size: CB Reserved Code
jpx_tseequities_tostnet_flex_v19_5.cb_reserved_code.size = 1

-- Parse: CB Reserved Code
jpx_tseequities_tostnet_flex_v19_5.cb_reserved_code.parse = TvbRange.string

-- Display: CB Reserved Code
jpx_tseequities_tostnet_flex_v19_5.cb_reserved_code.display = function(value)
  if value == "4" then
    return "CB Reserved Code: SW (4)"
  end
  if value == "8" then
    return "CB Reserved Code: Exchangeable Bond (8)"
  end
  if value == "9" then
    return "CB Reserved Code: CB (9)"
  end
  if value == " " then
    return "CB Reserved Code: Other Bond (<whitespace>)"
  end

  return "CB Reserved Code: Unknown("..value..")"
end

-- Dissect: CB Reserved Code
jpx_tseequities_tostnet_flex_v19_5.cb_reserved_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.cb_reserved_code.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.cb_reserved_code.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.cb_reserved_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.cb_reserved_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- CB Space: Space.

jpx_tseequities_tostnet_flex_v19_5.cb_space = {}

-- Size: CB Space
jpx_tseequities_tostnet_flex_v19_5.cb_space.size = 3

-- Display: CB Space
jpx_tseequities_tostnet_flex_v19_5.cb_space.display = function(value)
  return "CB Space: "..value
end

-- Dissect: CB Space
jpx_tseequities_tostnet_flex_v19_5.cb_space.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.cb_space.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.cb_space.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.cb_space, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Control Medium Classification: Medium Classification of a Control Message. Indicates details and
-- other information.

jpx_tseequities_tostnet_flex_v19_5.control_medium_classification = {}

-- Size: Control Medium Classification
jpx_tseequities_tostnet_flex_v19_5.control_medium_classification.size = 2

-- Display: Control Medium Classification
jpx_tseequities_tostnet_flex_v19_5.control_medium_classification.labels = {
  ["00"] = "Control Medium Classification: Communication Control (00)",
  ["02"] = "Control Medium Classification: Issue Information Control (02)",
  ["04"] = "Control Medium Classification: Allday Information Control (04)",
  ["05"] = "Control Medium Classification: Health Check Control (05)",
  ["06"] = "Control Medium Classification: Stock Base Price Information Control (06)",
  ["07"] = "Control Medium Classification: CB Base Price Information Control (07)",
  ["08"] = "Control Medium Classification: Multicast Group Number Information Control (08)",
  ["09"] = "Control Medium Classification: Backup Information Control (09)",
  ["90"] = "Control Medium Classification: TCP Transmission Control (90)",
}

jpx_tseequities_tostnet_flex_v19_5.control_medium_classification.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.control_medium_classification.labels[value] or "Control Medium Classification: Unknown("..value..")"
end

-- Dissect: Control Medium Classification
jpx_tseequities_tostnet_flex_v19_5.control_medium_classification.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.control_medium_classification.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.control_medium_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.control_medium_classification, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Code: Exchange the information belongs to. This section is a space in Control Message.

jpx_tseequities_tostnet_flex_v19_5.exchange_code = {}

-- Size: Exchange Code
jpx_tseequities_tostnet_flex_v19_5.exchange_code.size = 1

-- Display: Exchange Code
jpx_tseequities_tostnet_flex_v19_5.exchange_code.display = function(value)
  if value == "1" then
    return "Exchange Code: Tokyo Stock Exchange (1)"
  end
  if value == "3" then
    return "Exchange Code: Nagoya Stock Exchange (3)"
  end
  if value == "6" then
    return "Exchange Code: Fukuoka Stock Exchange (6)"
  end
  if value == "8" then
    return "Exchange Code: Sapporo Securities Exchange (8)"
  end
  if value == "0" then
    return "Exchange Code: Other (0)"
  end
  if value == " " then
    return "Exchange Code: Not Applicable (<whitespace>)"
  end

  return "Exchange Code: Unknown("..value..")"
end

-- Dissect: Exchange Code
jpx_tseequities_tostnet_flex_v19_5.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = jpx_tseequities_tostnet_flex_v19_5.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.exchange_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Medium Classification: Medium Classification of a Index Message. Indicates details and
-- other information.

jpx_tseequities_tostnet_flex_v19_5.index_medium_classification = {}

-- Size: Index Medium Classification
jpx_tseequities_tostnet_flex_v19_5.index_medium_classification.size = 2

-- Display: Index Medium Classification
jpx_tseequities_tostnet_flex_v19_5.index_medium_classification.labels = {
  ["00"] = "Index Medium Classification: Index Message (00)",
}

jpx_tseequities_tostnet_flex_v19_5.index_medium_classification.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.index_medium_classification.labels[value] or "Index Medium Classification: Unknown("..value..")"
end

-- Dissect: Index Medium Classification
jpx_tseequities_tostnet_flex_v19_5.index_medium_classification.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.index_medium_classification.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.index_medium_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.index_medium_classification, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Basic Medium Classification: Medium Classification of a Issue Basic Message. Indicates
-- details and other information.

jpx_tseequities_tostnet_flex_v19_5.issue_basic_medium_classification = {}

-- Size: Issue Basic Medium Classification
jpx_tseequities_tostnet_flex_v19_5.issue_basic_medium_classification.size = 2

-- Display: Issue Basic Medium Classification
jpx_tseequities_tostnet_flex_v19_5.issue_basic_medium_classification.labels = {
  ["00"] = "Issue Basic Medium Classification: Regular (00)",
  ["01"] = "Issue Basic Medium Classification: Special (01)",
}

jpx_tseequities_tostnet_flex_v19_5.issue_basic_medium_classification.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.issue_basic_medium_classification.labels[value] or "Issue Basic Medium Classification: Unknown("..value..")"
end

-- Dissect: Issue Basic Medium Classification
jpx_tseequities_tostnet_flex_v19_5.issue_basic_medium_classification.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.issue_basic_medium_classification.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.issue_basic_medium_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.issue_basic_medium_classification, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Classification Large Classification: Large Classification of the Issue Classification Code.

jpx_tseequities_tostnet_flex_v19_5.issue_classification_large_classification = {}

-- Size: Issue Classification Large Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification_large_classification.size = 2

-- Parse: Issue Classification Large Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification_large_classification.parse = TvbRange.string

-- Display: Issue Classification Large Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification_large_classification.display = function(value)
  if value == "01" then
    return "Issue Classification Large Classification: Stockrelated (01)"
  end
  if value == "02" then
    return "Issue Classification Large Classification: Cbrelated (02)"
  end
  if value == "  " then
    return "Issue Classification Large Classification: Not Applicable (<whitespace>)"
  end

  return "Issue Classification Large Classification: Unknown("..value..")"
end

-- Dissect: Issue Classification Large Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification_large_classification.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.issue_classification_large_classification.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.issue_classification_large_classification.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.issue_classification_large_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.issue_classification_large_classification, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Classification Medium Classification: Medium Classification of the Issue Classification
-- Code. Under Large Classification 01 Stock-Related: 11 Prime Market (Domestic Stock), 12 Standard
-- Market (Domestic Stock), 13 Prime Market (Foreign Stock), 14 Growth Market (Domestic Stock), 15
-- Domestic Beneficiary Certificate of Investment Trust, 16 Foreign Beneficiary Certificate of
-- Investment Trust, 17 Preferred Share, 18 Growth Market (Foreign Stock), 19 Investment
-- Certificate, 21 Standard Market (Foreign Stock), 22 TOKYO PRO Market (Domestic Stock), 23 TOKYO
-- PRO Market (Foreign Stock), 99 Test Issue. Under Large Classification 02 CB-Related: 11 CB, 13 SW
-- (It is not used for time being), 14 Exchangeable Bond.

jpx_tseequities_tostnet_flex_v19_5.issue_classification_medium_classification = {}

-- Size: Issue Classification Medium Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification_medium_classification.size = 2

-- Parse: Issue Classification Medium Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification_medium_classification.parse = TvbRange.string

-- Display: Issue Classification Medium Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification_medium_classification.display = function(value)
  -- Check if field has value
  if value:match("^%s*(.-)%s*$") == "  " then
    return "Issue Classification Medium Classification: Not Applicable"
  end

  return "Issue Classification Medium Classification: "..value
end

-- Dissect: Issue Classification Medium Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification_medium_classification.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.issue_classification_medium_classification.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.issue_classification_medium_classification.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.issue_classification_medium_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.issue_classification_medium_classification, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Realtime Medium Classification: Medium Classification of a Issue Realtime Message.
-- Indicates details and other information.

jpx_tseequities_tostnet_flex_v19_5.issue_realtime_medium_classification = {}

-- Size: Issue Realtime Medium Classification
jpx_tseequities_tostnet_flex_v19_5.issue_realtime_medium_classification.size = 2

-- Display: Issue Realtime Medium Classification
jpx_tseequities_tostnet_flex_v19_5.issue_realtime_medium_classification.labels = {
  ["00"] = "Issue Realtime Medium Classification: New (00)",
  ["01"] = "Issue Realtime Medium Classification: Backup (01)",
  ["02"] = "Issue Realtime Medium Classification: Allday (02)",
}

jpx_tseequities_tostnet_flex_v19_5.issue_realtime_medium_classification.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.issue_realtime_medium_classification.labels[value] or "Issue Realtime Medium Classification: Unknown("..value..")"
end

-- Dissect: Issue Realtime Medium Classification
jpx_tseequities_tostnet_flex_v19_5.issue_realtime_medium_classification.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.issue_realtime_medium_classification.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.issue_realtime_medium_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.issue_realtime_medium_classification, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size Unit Flag: Indicates that this is the lot size unit flag.

jpx_tseequities_tostnet_flex_v19_5.lot_size_unit_flag = {}

-- Size: Lot Size Unit Flag
jpx_tseequities_tostnet_flex_v19_5.lot_size_unit_flag.size = 1

-- Parse: Lot Size Unit Flag
jpx_tseequities_tostnet_flex_v19_5.lot_size_unit_flag.parse = TvbRange.string

-- Display: Lot Size Unit Flag
jpx_tseequities_tostnet_flex_v19_5.lot_size_unit_flag.display = function(value)
  if value == "0" then
    return "Lot Size Unit Flag: To The Fourth Decimal Place (0)"
  end
  if value == "1" then
    return "Lot Size Unit Flag: To The Third Decimal Place (1)"
  end
  if value == "2" then
    return "Lot Size Unit Flag: To The Second Decimal Place (2)"
  end
  if value == "3" then
    return "Lot Size Unit Flag: To The First Decimal Place (3)"
  end
  if value == "4" then
    return "Lot Size Unit Flag: No Decimal Places (4)"
  end
  if value == " " then
    return "Lot Size Unit Flag: No Numerical Value (<whitespace>)"
  end

  return "Lot Size Unit Flag: Unknown("..value..")"
end

-- Dissect: Lot Size Unit Flag
jpx_tseequities_tostnet_flex_v19_5.lot_size_unit_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.lot_size_unit_flag.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.lot_size_unit_flag.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.lot_size_unit_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.lot_size_unit_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Identification Flag: Indicates the flag for identifying ToSTNeT market.

jpx_tseequities_tostnet_flex_v19_5.market_identification_flag = {}

-- Size: Market Identification Flag
jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.size = 1

-- Parse: Market Identification Flag
jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.parse = TvbRange.string

-- Display: Market Identification Flag
jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.labels = {
  ["1"] = "Market Identification Flag: Single Issue Transaction (1)",
  ["2"] = "Market Identification Flag: Basket Transaction (2)",
  ["3"] = "Market Identification Flag: Closing Price Transaction (3)",
}

jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.labels[value] or "Market Identification Flag: Unknown("..value..")"
end

-- Dissect: Market Identification Flag
jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.market_identification_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market State Flag: Indicates the state of trading halt for the issue on the ToSTNeT.

jpx_tseequities_tostnet_flex_v19_5.market_state_flag = {}

-- Size: Market State Flag
jpx_tseequities_tostnet_flex_v19_5.market_state_flag.size = 2

-- Display: Market State Flag
jpx_tseequities_tostnet_flex_v19_5.market_state_flag.labels = {
  ["D0"] = "Market State Flag: Market Suspension (D0)",
  ["D1"] = "Market State Flag: Release From Market Suspension (D1)",
}

jpx_tseequities_tostnet_flex_v19_5.market_state_flag.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.market_state_flag.labels[value] or "Market State Flag: Unknown("..value..")"
end

-- Dissect: Market State Flag
jpx_tseequities_tostnet_flex_v19_5.market_state_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.market_state_flag.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.market_state_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.market_state_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Total Length: Control Code (DC1 and DC2) + Service Header Section + User Data
-- Section (including DC3). Right-align the data, suppress space in the leading space.

jpx_tseequities_tostnet_flex_v19_5.message_length = {}

-- Size: Message Length
jpx_tseequities_tostnet_flex_v19_5.message_length.size = 6

-- Display: Message Length
jpx_tseequities_tostnet_flex_v19_5.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
jpx_tseequities_tostnet_flex_v19_5.message_length.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.message_length.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.message_length, range, value, "Message Length: Not Applicable")
    item:add_proto_expert_info(omi_jpx_tseequities_tostnet_flex_v19_5.experts.not_a_number, "Message Length is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = jpx_tseequities_tostnet_flex_v19_5.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type Large Classification: Large Classification indicates Message Type.

jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification = {}

-- Size: Message Type Large Classification
jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.size = 1

-- Parse: Message Type Large Classification
jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.parse = TvbRange.string

-- Display: Message Type Large Classification
jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.labels = {
  ["1"] = "Message Type Large Classification: Issue Realtime Message (1)",
  ["2"] = "Message Type Large Classification: Statistics Message (2)",
  ["3"] = "Message Type Large Classification: Index Message (3)",
  ["4"] = "Message Type Large Classification: Issue Basic Message (4)",
  ["9"] = "Message Type Large Classification: Control Message (9)",
}

jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.labels[value] or "Message Type Large Classification: Unknown("..value..")"
end

-- Dissect: Message Type Large Classification
jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.message_type_large_classification, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Multicast Group Number: Multicast group number, set in the first to third byte of the Message
-- Serial No.

jpx_tseequities_tostnet_flex_v19_5.multicast_group_number = {}

-- Size: Multicast Group Number
jpx_tseequities_tostnet_flex_v19_5.multicast_group_number.size = 3

-- Display: Multicast Group Number
jpx_tseequities_tostnet_flex_v19_5.multicast_group_number.display = function(value)
  return "Multicast Group Number: "..value
end

-- Dissect: Multicast Group Number
jpx_tseequities_tostnet_flex_v19_5.multicast_group_number.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.multicast_group_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.multicast_group_number, range, value, "Multicast Group Number: Not Applicable")
    item:add_proto_expert_info(omi_jpx_tseequities_tostnet_flex_v19_5.experts.not_a_number, "Multicast Group Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = jpx_tseequities_tostnet_flex_v19_5.multicast_group_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.multicast_group_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Other Issue Code: Issue Code for an Issue Classification Large Classification that 5.3.3 (6) does
-- not list.

jpx_tseequities_tostnet_flex_v19_5.other_issue_code = {}

-- Size: Other Issue Code
jpx_tseequities_tostnet_flex_v19_5.other_issue_code.size = 12

-- Display: Other Issue Code
jpx_tseequities_tostnet_flex_v19_5.other_issue_code.display = function(value)
  return "Other Issue Code: "..value
end

-- Dissect: Other Issue Code
jpx_tseequities_tostnet_flex_v19_5.other_issue_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.other_issue_code.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.other_issue_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.other_issue_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Other Medium Classification: Medium Classification of a Message Type whose Large Classification
-- 5.3.3 (3) does not list. The two bytes are on the wire either way, so they are read rather than
-- skipped.

jpx_tseequities_tostnet_flex_v19_5.other_medium_classification = {}

-- Size: Other Medium Classification
jpx_tseequities_tostnet_flex_v19_5.other_medium_classification.size = 2

-- Display: Other Medium Classification
jpx_tseequities_tostnet_flex_v19_5.other_medium_classification.display = function(value)
  return "Other Medium Classification: "..value
end

-- Dissect: Other Medium Classification
jpx_tseequities_tostnet_flex_v19_5.other_medium_classification.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.other_medium_classification.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.other_medium_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.other_medium_classification, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Precise Time: Indicates the time at which the trade was established.

jpx_tseequities_tostnet_flex_v19_5.precise_time = {}

-- Size: Precise Time
jpx_tseequities_tostnet_flex_v19_5.precise_time.size = 12

-- Display: Precise Time
jpx_tseequities_tostnet_flex_v19_5.precise_time.display = function(value)
  if #value < 8 then
    return "Precise Time: "..value
  end

  return "Precise Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6).."."..value:sub(7, 8)
end

-- Dissect: Precise Time
jpx_tseequities_tostnet_flex_v19_5.precise_time.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.precise_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.precise_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Precise Time: No Value"
  end

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.precise_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Code: Indicates the price code for the transaction.

jpx_tseequities_tostnet_flex_v19_5.price_code = {}

-- Size: Price Code
jpx_tseequities_tostnet_flex_v19_5.price_code.size = 2

-- Display: Price Code
jpx_tseequities_tostnet_flex_v19_5.price_code.display = function(value)
  if value == "01" then
    return "Price Code: Previous Day Closing Price (01)"
  end
  if value == "05" then
    return "Price Code: Previous Day Vwap (05)"
  end
  if value == "11" then
    return "Price Code: Morning Session Closing Price (11)"
  end
  if value == "15" then
    return "Price Code: Morning Session Vwap (15)"
  end
  if value == "31" then
    return "Price Code: Todays Closing Price (31)"
  end
  if value == "25" then
    return "Price Code: Afternoon Session Vwap (25)"
  end
  if value == "35" then
    return "Price Code: All Day Vwap (35)"
  end
  if value == "" then
    return "Price Code: No Price Code (<whitespace>)"
  end

  return "Price Code: Unknown("..value..")"
end

-- Dissect: Price Code
jpx_tseequities_tostnet_flex_v19_5.price_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.price_code.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.price_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.price_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Value: Indicates that this is the trade price.

jpx_tseequities_tostnet_flex_v19_5.price_value = {}

-- Size: Price Value
jpx_tseequities_tostnet_flex_v19_5.price_value.size = 14

-- Display: Price Value
jpx_tseequities_tostnet_flex_v19_5.price_value.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, jpx_tseequities_tostnet_flex_v19_5.price_value.size):string(), 4)

  if text == nil then
    return "Price Value: "..tostring(value)
  end

  return "Price Value: "..text
end

-- Dissect: Price Value
jpx_tseequities_tostnet_flex_v19_5.price_value.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.price_value.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.price_value, range, value, "Price Value: Not Applicable")
    item:add_proto_expert_info(omi_jpx_tseequities_tostnet_flex_v19_5.experts.not_a_number, "Price Value is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = jpx_tseequities_tostnet_flex_v19_5.price_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.price_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: This item is reserved.

jpx_tseequities_tostnet_flex_v19_5.reserved_2 = {}

-- Size: Reserved 2
jpx_tseequities_tostnet_flex_v19_5.reserved_2.size = 2

-- Display: Reserved 2
jpx_tseequities_tostnet_flex_v19_5.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
jpx_tseequities_tostnet_flex_v19_5.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.reserved_2.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.reserved_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Separation Between Service Header And Data Section: Control Code DC2 (0x12), Separation between
-- Service Header and Data Section

jpx_tseequities_tostnet_flex_v19_5.separation_between_service_header_and_data_section = {}

-- Size: Separation Between Service Header And Data Section
jpx_tseequities_tostnet_flex_v19_5.separation_between_service_header_and_data_section.size = 1

-- Parse: Separation Between Service Header And Data Section
jpx_tseequities_tostnet_flex_v19_5.separation_between_service_header_and_data_section.parse = TvbRange.uint

-- Display: Separation Between Service Header And Data Section
jpx_tseequities_tostnet_flex_v19_5.separation_between_service_header_and_data_section.display = function(value)
  return "Separation Between Service Header And Data Section: "..value
end

-- Dissect: Separation Between Service Header And Data Section
jpx_tseequities_tostnet_flex_v19_5.separation_between_service_header_and_data_section.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.separation_between_service_header_and_data_section.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.separation_between_service_header_and_data_section.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.separation_between_service_header_and_data_section.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.separation_between_service_header_and_data_section, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Separation Of Tag: Control Code DC3 (0x13) between tags, or DC1 (0x11) on the tag that ends the
-- message

jpx_tseequities_tostnet_flex_v19_5.separation_of_tag = {}

-- Size: Separation Of Tag
jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.size = 1

-- Parse: Separation Of Tag
jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.parse = TvbRange.uint

-- Display: Separation Of Tag
jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.labels = {
  [19] = "Separation Of Tag: Separation Between Tag (19)",
  [17] = "Separation Of Tag: End Of Message (17)",
}

jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.labels[value] or "Separation Of Tag: Unknown("..value..")"
end

-- Dissect: Separation Of Tag
jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.separation_of_tag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Numbered in sequence, beginning with 00000001. Space is set in the case of
-- Backup Information, All-Day Information or Issue Basic Information, and the requested serial
-- number which was used for the UDP message is set in Retransmission.

jpx_tseequities_tostnet_flex_v19_5.sequence_number = {}

-- Size: Sequence Number
jpx_tseequities_tostnet_flex_v19_5.sequence_number.size = 8

-- Display: Sequence Number
jpx_tseequities_tostnet_flex_v19_5.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
jpx_tseequities_tostnet_flex_v19_5.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.sequence_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when every byte is a space
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.sequence_number, range, value, "Sequence Number: Not Applicable")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.sequence_number, range, value, "Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_jpx_tseequities_tostnet_flex_v19_5.experts.not_a_number, "Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = jpx_tseequities_tostnet_flex_v19_5.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Distinction: Indicates the session in which the new information is generated. Set in
-- Issue Real-time Message (FLEX Standard, ToSTNeT) and Index Message; for Issue Basic Message,
-- Statistics Message and Control Message, spaces is set.

jpx_tseequities_tostnet_flex_v19_5.session_distinction = {}

-- Size: Session Distinction
jpx_tseequities_tostnet_flex_v19_5.session_distinction.size = 2

-- Parse: Session Distinction
jpx_tseequities_tostnet_flex_v19_5.session_distinction.parse = TvbRange.string

-- Display: Session Distinction
jpx_tseequities_tostnet_flex_v19_5.session_distinction.display = function(value)
  if value == "01" then
    return "Session Distinction: Morning Session (01)"
  end
  if value == "02" then
    return "Session Distinction: Afternoon Session (02)"
  end
  if value == "00" then
    return "Session Distinction: Out Of Service (00)"
  end
  if value == "  " then
    return "Session Distinction: Not Applicable (<whitespace>)"
  end

  return "Session Distinction: Unknown("..value..")"
end

-- Dissect: Session Distinction
jpx_tseequities_tostnet_flex_v19_5.session_distinction.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.session_distinction.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.session_distinction.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.session_distinction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.session_distinction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sign: Indicates Sign of Price.

jpx_tseequities_tostnet_flex_v19_5.sign = {}

-- Size: Sign
jpx_tseequities_tostnet_flex_v19_5.sign.size = 1

-- Parse: Sign
jpx_tseequities_tostnet_flex_v19_5.sign.parse = TvbRange.string

-- Display: Sign
jpx_tseequities_tostnet_flex_v19_5.sign.display = function(value)
  if value == "+" then
    return "Sign: Positive (+)"
  end
  if value == " " then
    return "Sign: No Sign (<whitespace>)"
  end

  return "Sign: Unknown("..value..")"
end

-- Dissect: Sign
jpx_tseequities_tostnet_flex_v19_5.sign.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.sign.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.sign.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.sign.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.sign, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start End Flag: Indicates the flag for identifying the distinction between start and end.

jpx_tseequities_tostnet_flex_v19_5.start_end_flag = {}

-- Size: Start End Flag
jpx_tseequities_tostnet_flex_v19_5.start_end_flag.size = 1

-- Parse: Start End Flag
jpx_tseequities_tostnet_flex_v19_5.start_end_flag.parse = TvbRange.string

-- Display: Start End Flag
jpx_tseequities_tostnet_flex_v19_5.start_end_flag.display = function(value)
  if value == "1" then
    return "Start End Flag: Start (1)"
  end
  if value == "2" then
    return "Start End Flag: End (2)"
  end
  if value == " " then
    return "Start End Flag: Not Applicable (<whitespace>)"
  end

  return "Start End Flag: Unknown("..value..")"
end

-- Dissect: Start End Flag
jpx_tseequities_tostnet_flex_v19_5.start_end_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.start_end_flag.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.start_end_flag.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.start_end_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.start_end_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Of Message: Control Code DC1 (0x11), Start of a message

jpx_tseequities_tostnet_flex_v19_5.start_of_message = {}

-- Size: Start Of Message
jpx_tseequities_tostnet_flex_v19_5.start_of_message.size = 1

-- Parse: Start Of Message
jpx_tseequities_tostnet_flex_v19_5.start_of_message.parse = TvbRange.uint

-- Display: Start Of Message
jpx_tseequities_tostnet_flex_v19_5.start_of_message.display = function(value)
  return "Start Of Message: "..value
end

-- Dissect: Start Of Message
jpx_tseequities_tostnet_flex_v19_5.start_of_message.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.start_of_message.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.start_of_message.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.start_of_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.start_of_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- State Flag: Indicates the state of trading halt for the issue on the ToSTNeT.

jpx_tseequities_tostnet_flex_v19_5.state_flag = {}

-- Size: State Flag
jpx_tseequities_tostnet_flex_v19_5.state_flag.size = 2

-- Display: State Flag
jpx_tseequities_tostnet_flex_v19_5.state_flag.display = function(value)
  if value == "A0" then
    return "State Flag: Trading Halt (A0)"
  end
  if value == "A1" then
    return "State Flag: Release From Trading Halt (A1)"
  end
  if value == "" then
    return "State Flag: Other Than The Above (<whitespace>)"
  end

  return "State Flag: Unknown("..value..")"
end

-- Dissect: State Flag
jpx_tseequities_tostnet_flex_v19_5.state_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.state_flag.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.state_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.state_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Statistics Medium Classification: Medium Classification of a Statistics Message. Indicates
-- details and other information.

jpx_tseequities_tostnet_flex_v19_5.statistics_medium_classification = {}

-- Size: Statistics Medium Classification
jpx_tseequities_tostnet_flex_v19_5.statistics_medium_classification.size = 2

-- Display: Statistics Medium Classification
jpx_tseequities_tostnet_flex_v19_5.statistics_medium_classification.labels = {
  ["00"] = "Statistics Medium Classification: Statistics Message (00)",
}

jpx_tseequities_tostnet_flex_v19_5.statistics_medium_classification.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.statistics_medium_classification.labels[value] or "Statistics Medium Classification: Unknown("..value..")"
end

-- Dissect: Statistics Medium Classification
jpx_tseequities_tostnet_flex_v19_5.statistics_medium_classification.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.statistics_medium_classification.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.statistics_medium_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.statistics_medium_classification, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stock Proper Name Code: Proper Name Code.

jpx_tseequities_tostnet_flex_v19_5.stock_proper_name_code = {}

-- Size: Stock Proper Name Code
jpx_tseequities_tostnet_flex_v19_5.stock_proper_name_code.size = 4

-- Display: Stock Proper Name Code
jpx_tseequities_tostnet_flex_v19_5.stock_proper_name_code.display = function(value)
  return "Stock Proper Name Code: "..value
end

-- Dissect: Stock Proper Name Code
jpx_tseequities_tostnet_flex_v19_5.stock_proper_name_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.stock_proper_name_code.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.stock_proper_name_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.stock_proper_name_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stock Reserved Code: Reserved Code. Space is set on the reserved code of a Mother Stock.

jpx_tseequities_tostnet_flex_v19_5.stock_reserved_code = {}

-- Size: Stock Reserved Code
jpx_tseequities_tostnet_flex_v19_5.stock_reserved_code.size = 1

-- Parse: Stock Reserved Code
jpx_tseequities_tostnet_flex_v19_5.stock_reserved_code.parse = TvbRange.string

-- Display: Stock Reserved Code
jpx_tseequities_tostnet_flex_v19_5.stock_reserved_code.display = function(value)
  return "Stock Reserved Code: "..value
end

-- Dissect: Stock Reserved Code
jpx_tseequities_tostnet_flex_v19_5.stock_reserved_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.stock_reserved_code.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.stock_reserved_code.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.stock_reserved_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.stock_reserved_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stock Space: Space.

jpx_tseequities_tostnet_flex_v19_5.stock_space = {}

-- Size: Stock Space
jpx_tseequities_tostnet_flex_v19_5.stock_space.size = 7

-- Display: Stock Space
jpx_tseequities_tostnet_flex_v19_5.stock_space.display = function(value)
  return "Stock Space: "..value
end

-- Dissect: Stock Space
jpx_tseequities_tostnet_flex_v19_5.stock_space.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.stock_space.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.stock_space.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.stock_space, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tag ID: Tag ID is numbered using 1 to 9 and A to Z. Different tags are used for different
-- information classifications.

jpx_tseequities_tostnet_flex_v19_5.tag_id = {}

-- Size: Tag ID
jpx_tseequities_tostnet_flex_v19_5.tag_id.size = 2

-- Display: Tag ID
jpx_tseequities_tostnet_flex_v19_5.tag_id.labels = {
  ["TI"] = "Tag ID: ToSTNeT By-Issue Information Message (TI)",
  ["TM"] = "Tag ID: ToSTNeT Market Information Message (TM)",
  ["LC"] = "Tag ID: Control Message (LC)",
}

jpx_tseequities_tostnet_flex_v19_5.tag_id.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.tag_id.labels[value] or "Tag ID: Unknown("..value..")"
end

-- Dissect: Tag ID
jpx_tseequities_tostnet_flex_v19_5.tag_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.tag_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.tag_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.tag_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Test Mode Flag: Indicates the flag for identifying the distinction between real and test
-- operation.

jpx_tseequities_tostnet_flex_v19_5.test_mode_flag = {}

-- Size: Test Mode Flag
jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.size = 1

-- Parse: Test Mode Flag
jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.parse = TvbRange.string

-- Display: Test Mode Flag
jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.labels = {
  ["1"] = "Test Mode Flag: Real Operation (1)",
  ["2"] = "Test Mode Flag: Test Operation (2)",
}

jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.display = function(value)
  return jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.labels[value] or "Test Mode Flag: Unknown("..value..")"
end

-- Dissect: Test Mode Flag
jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.test_mode_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time: Indicates time.

jpx_tseequities_tostnet_flex_v19_5.time = {}

-- Size: Time
jpx_tseequities_tostnet_flex_v19_5.time.size = 6

-- Display: Time
jpx_tseequities_tostnet_flex_v19_5.time.display = function(value)
  if #value < 4 then
    return "Time: "..value
  end

  local hour = value:sub(1, 2)
  local minute = value:sub(3, 4)

  if minute:match("^%s*$") then
    return "Time: "..hour
  end

  return "Time: "..hour..":"..minute
end

-- Dissect: Time
jpx_tseequities_tostnet_flex_v19_5.time.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Time: No Value"
  end

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Symbol: Time Symbol.

jpx_tseequities_tostnet_flex_v19_5.time_symbol = {}

-- Size: Time Symbol
jpx_tseequities_tostnet_flex_v19_5.time_symbol.size = 4

-- Display: Time Symbol
jpx_tseequities_tostnet_flex_v19_5.time_symbol.display = function(value)
  return "Time Symbol: "..value
end

-- Dissect: Time Symbol
jpx_tseequities_tostnet_flex_v19_5.time_symbol.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.time_symbol.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.time_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.time_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Volume Turnover Unit Flag: Indicates the trading volume/turnover unit flag.

jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag = {}

-- Size: Trading Volume Turnover Unit Flag
jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.size = 1

-- Parse: Trading Volume Turnover Unit Flag
jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.parse = TvbRange.string

-- Display: Trading Volume Turnover Unit Flag
jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.display = function(value)
  if value == "0" then
    return "Trading Volume Turnover Unit Flag: One (0)"
  end
  if value == "1" then
    return "Trading Volume Turnover Unit Flag: Ten (1)"
  end
  if value == "2" then
    return "Trading Volume Turnover Unit Flag: Hundred (2)"
  end
  if value == "3" then
    return "Trading Volume Turnover Unit Flag: Thousand (3)"
  end
  if value == "4" then
    return "Trading Volume Turnover Unit Flag: Ten Thousand (4)"
  end
  if value == "5" then
    return "Trading Volume Turnover Unit Flag: Hundred Thousand (5)"
  end
  if value == "6" then
    return "Trading Volume Turnover Unit Flag: Million (6)"
  end
  if value == "7" then
    return "Trading Volume Turnover Unit Flag: Ten Million (7)"
  end
  if value == "8" then
    return "Trading Volume Turnover Unit Flag: Hundred Million (8)"
  end
  if value == "9" then
    return "Trading Volume Turnover Unit Flag: Billion (9)"
  end
  if value == " " then
    return "Trading Volume Turnover Unit Flag: No Numerical Value (<whitespace>)"
  end

  return "Trading Volume Turnover Unit Flag: Unknown("..value..")"
end

-- Dissect: Trading Volume Turnover Unit Flag
jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.trading_volume_turnover_unit_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Volume Value: Indicatds the trading volume.

jpx_tseequities_tostnet_flex_v19_5.trading_volume_value = {}

-- Size: Trading Volume Value
jpx_tseequities_tostnet_flex_v19_5.trading_volume_value.size = 14

-- Display: Trading Volume Value
jpx_tseequities_tostnet_flex_v19_5.trading_volume_value.display = function(value)
  return "Trading Volume Value: "..value
end

-- Dissect: Trading Volume Value
jpx_tseequities_tostnet_flex_v19_5.trading_volume_value.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.trading_volume_value.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.trading_volume_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.trading_volume_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Identification Flag: Indicates the identification of the transaction.

jpx_tseequities_tostnet_flex_v19_5.transaction_identification_flag = {}

-- Size: Transaction Identification Flag
jpx_tseequities_tostnet_flex_v19_5.transaction_identification_flag.size = 1

-- Parse: Transaction Identification Flag
jpx_tseequities_tostnet_flex_v19_5.transaction_identification_flag.parse = TvbRange.string

-- Display: Transaction Identification Flag
jpx_tseequities_tostnet_flex_v19_5.transaction_identification_flag.display = function(value)
  if value == "1" then
    return "Transaction Identification Flag: Day Transaction (1)"
  end
  if value == "2" then
    return "Transaction Identification Flag: Ordinary Transaction T 2 Vwap Transaction (2)"
  end
  if value == "3" then
    return "Transaction Identification Flag: Day Transaction Vwap Transaction (3)"
  end
  if value == " " then
    return "Transaction Identification Flag: Ordinary Transaction T 2 (<whitespace>)"
  end
  if value == "A" then
    return "Transaction Identification Flag: Ordinary Transaction T 1 (A)"
  end
  if value == "B" then
    return "Transaction Identification Flag: Ordinary Transaction T 1 Vwap Transaction (B)"
  end
  if value == "C" then
    return "Transaction Identification Flag: Ordinary Transaction T 3 (C)"
  end
  if value == "D" then
    return "Transaction Identification Flag: Ordinary Transaction T 3 Vwap Transaction (D)"
  end
  if value == "E" then
    return "Transaction Identification Flag: Ordinary Transaction T 4 (E)"
  end
  if value == "F" then
    return "Transaction Identification Flag: Ordinary Transaction T 4 Vwap Transaction (F)"
  end
  if value == "G" then
    return "Transaction Identification Flag: Ordinary Transaction T 5 (G)"
  end
  if value == "H" then
    return "Transaction Identification Flag: Ordinary Transaction T 5 Vwap Transaction (H)"
  end
  if value == "I" then
    return "Transaction Identification Flag: Ordinary Transaction T 6 (I)"
  end
  if value == "J" then
    return "Transaction Identification Flag: Ordinary Transaction T 6 Vwap Transaction (J)"
  end
  if value == "K" then
    return "Transaction Identification Flag: Ordinary Transaction T 7 (K)"
  end
  if value == "L" then
    return "Transaction Identification Flag: Ordinary Transaction T 7 Vwap Transaction (L)"
  end
  if value == "M" then
    return "Transaction Identification Flag: Ordinary Transaction T 8 (M)"
  end
  if value == "N" then
    return "Transaction Identification Flag: Ordinary Transaction T 8 Vwap Transaction (N)"
  end
  if value == "O" then
    return "Transaction Identification Flag: Ordinary Transaction T 9 (O)"
  end
  if value == "P" then
    return "Transaction Identification Flag: Ordinary Transaction T 9 Vwap Transaction (P)"
  end

  return "Transaction Identification Flag: Unknown("..value..")"
end

-- Dissect: Transaction Identification Flag
jpx_tseequities_tostnet_flex_v19_5.transaction_identification_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.transaction_identification_flag.size
  local range = buffer(offset, length)
  local value = jpx_tseequities_tostnet_flex_v19_5.transaction_identification_flag.parse(range)
  local display = jpx_tseequities_tostnet_flex_v19_5.transaction_identification_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.transaction_identification_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Turnover Value: Indiactes the turnover.

jpx_tseequities_tostnet_flex_v19_5.turnover_value = {}

-- Size: Turnover Value
jpx_tseequities_tostnet_flex_v19_5.turnover_value.size = 14

-- Display: Turnover Value
jpx_tseequities_tostnet_flex_v19_5.turnover_value.display = function(value)
  return "Turnover Value: "..value
end

-- Dissect: Turnover Value
jpx_tseequities_tostnet_flex_v19_5.turnover_value.dissect = function(buffer, offset, packet, parent)
  local length = jpx_tseequities_tostnet_flex_v19_5.turnover_value.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_tseequities_tostnet_flex_v19_5.turnover_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.turnover_value, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Jpx TseEquities ToSTNeT Flex 19.5
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Control Message: In this tag, the test mode flag and the start/end flag that are used in a
-- control message will be set. This tag will be edited into a control message (communication
-- control and health check control) for output.

jpx_tseequities_tostnet_flex_v19_5.control_message = {}

-- Size: Control Message
jpx_tseequities_tostnet_flex_v19_5.control_message.size =
  jpx_tseequities_tostnet_flex_v19_5.reserved_2.size + 
  jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.size + 
  jpx_tseequities_tostnet_flex_v19_5.start_end_flag.size + 
  jpx_tseequities_tostnet_flex_v19_5.time.size

-- Display: Control Message
jpx_tseequities_tostnet_flex_v19_5.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
jpx_tseequities_tostnet_flex_v19_5.control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 2: C
  index, reserved_2 = jpx_tseequities_tostnet_flex_v19_5.reserved_2.dissect(buffer, index, packet, parent)

  -- Test Mode Flag: C
  index, test_mode_flag = jpx_tseequities_tostnet_flex_v19_5.test_mode_flag.dissect(buffer, index, packet, parent)

  -- Start End Flag: C
  index, start_end_flag = jpx_tseequities_tostnet_flex_v19_5.start_end_flag.dissect(buffer, index, packet, parent)

  -- Time: C
  index, time = jpx_tseequities_tostnet_flex_v19_5.time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Control Message
jpx_tseequities_tostnet_flex_v19_5.control_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.control_message, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.control_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- State

jpx_tseequities_tostnet_flex_v19_5.state = {}

-- Size: State
jpx_tseequities_tostnet_flex_v19_5.state.size =
  jpx_tseequities_tostnet_flex_v19_5.market_state_flag.size + 
  jpx_tseequities_tostnet_flex_v19_5.time.size

-- Display: State
jpx_tseequities_tostnet_flex_v19_5.state.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: State
jpx_tseequities_tostnet_flex_v19_5.state.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market State Flag: C
  index, market_state_flag = jpx_tseequities_tostnet_flex_v19_5.market_state_flag.dissect(buffer, index, packet, parent)

  -- Time: C
  index, time = jpx_tseequities_tostnet_flex_v19_5.time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: State
jpx_tseequities_tostnet_flex_v19_5.state.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.state, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.state.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.state.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.state.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- ToSTNeT Market Information Message: In this tag, state information on the ToSTNeT will be set.
-- This data appears as part of realtime data.

jpx_tseequities_tostnet_flex_v19_5.tostnet_market_information_message = {}

-- Size: ToSTNeT Market Information Message
jpx_tseequities_tostnet_flex_v19_5.tostnet_market_information_message.size =
  jpx_tseequities_tostnet_flex_v19_5.reserved_2.size + 
  jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.size + 
  jpx_tseequities_tostnet_flex_v19_5.state.size

-- Display: ToSTNeT Market Information Message
jpx_tseequities_tostnet_flex_v19_5.tostnet_market_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: ToSTNeT Market Information Message
jpx_tseequities_tostnet_flex_v19_5.tostnet_market_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 2: C
  index, reserved_2 = jpx_tseequities_tostnet_flex_v19_5.reserved_2.dissect(buffer, index, packet, parent)

  -- Market Identification Flag: C
  index, market_identification_flag = jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.dissect(buffer, index, packet, parent)

  -- State: Struct of 2 fields
  index, state = jpx_tseequities_tostnet_flex_v19_5.state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: ToSTNeT Market Information Message
jpx_tseequities_tostnet_flex_v19_5.tostnet_market_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.tostnet_market_information_message, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.tostnet_market_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.tostnet_market_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.tostnet_market_information_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Turnover

jpx_tseequities_tostnet_flex_v19_5.turnover = {}

-- Size: Turnover
jpx_tseequities_tostnet_flex_v19_5.turnover.size =
  jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.size + 
  jpx_tseequities_tostnet_flex_v19_5.turnover_value.size

-- Display: Turnover
jpx_tseequities_tostnet_flex_v19_5.turnover.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Turnover
jpx_tseequities_tostnet_flex_v19_5.turnover.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Volume Turnover Unit Flag: C
  index, trading_volume_turnover_unit_flag = jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.dissect(buffer, index, packet, parent)

  -- Turnover Value: C
  index, turnover_value = jpx_tseequities_tostnet_flex_v19_5.turnover_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Turnover
jpx_tseequities_tostnet_flex_v19_5.turnover.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.turnover, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.turnover.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.turnover.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.turnover.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading Volume

jpx_tseequities_tostnet_flex_v19_5.trading_volume = {}

-- Size: Trading Volume
jpx_tseequities_tostnet_flex_v19_5.trading_volume.size =
  jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.size + 
  jpx_tseequities_tostnet_flex_v19_5.trading_volume_value.size

-- Display: Trading Volume
jpx_tseequities_tostnet_flex_v19_5.trading_volume.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Volume
jpx_tseequities_tostnet_flex_v19_5.trading_volume.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Volume Turnover Unit Flag: C
  index, trading_volume_turnover_unit_flag = jpx_tseequities_tostnet_flex_v19_5.trading_volume_turnover_unit_flag.dissect(buffer, index, packet, parent)

  -- Trading Volume Value: C
  index, trading_volume_value = jpx_tseequities_tostnet_flex_v19_5.trading_volume_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Volume
jpx_tseequities_tostnet_flex_v19_5.trading_volume.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.trading_volume, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.trading_volume.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.trading_volume.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.trading_volume.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Price

jpx_tseequities_tostnet_flex_v19_5.price = {}

-- Size: Price
jpx_tseequities_tostnet_flex_v19_5.price.size =
  jpx_tseequities_tostnet_flex_v19_5.price_code.size + 
  jpx_tseequities_tostnet_flex_v19_5.lot_size_unit_flag.size + 
  jpx_tseequities_tostnet_flex_v19_5.price_value.size + 
  jpx_tseequities_tostnet_flex_v19_5.sign.size + 
  jpx_tseequities_tostnet_flex_v19_5.precise_time.size

-- Display: Price
jpx_tseequities_tostnet_flex_v19_5.price.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price
jpx_tseequities_tostnet_flex_v19_5.price.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Code: C
  index, price_code = jpx_tseequities_tostnet_flex_v19_5.price_code.dissect(buffer, index, packet, parent)

  -- Lot Size Unit Flag: C
  index, lot_size_unit_flag = jpx_tseequities_tostnet_flex_v19_5.lot_size_unit_flag.dissect(buffer, index, packet, parent)

  -- Price Value: C
  index, price_value = jpx_tseequities_tostnet_flex_v19_5.price_value.dissect(buffer, index, packet, parent)

  -- Sign: C
  index, sign = jpx_tseequities_tostnet_flex_v19_5.sign.dissect(buffer, index, packet, parent)

  -- Precise Time: C
  index, precise_time = jpx_tseequities_tostnet_flex_v19_5.precise_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price
jpx_tseequities_tostnet_flex_v19_5.price.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.price, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.price.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.price.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.price.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading Halt

jpx_tseequities_tostnet_flex_v19_5.trading_halt = {}

-- Size: Trading Halt
jpx_tseequities_tostnet_flex_v19_5.trading_halt.size =
  jpx_tseequities_tostnet_flex_v19_5.state_flag.size + 
  jpx_tseequities_tostnet_flex_v19_5.time.size

-- Display: Trading Halt
jpx_tseequities_tostnet_flex_v19_5.trading_halt.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Halt
jpx_tseequities_tostnet_flex_v19_5.trading_halt.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- State Flag: C
  index, state_flag = jpx_tseequities_tostnet_flex_v19_5.state_flag.dissect(buffer, index, packet, parent)

  -- Time: C
  index, time = jpx_tseequities_tostnet_flex_v19_5.time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Halt
jpx_tseequities_tostnet_flex_v19_5.trading_halt.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.trading_halt, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.trading_halt.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.trading_halt.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.trading_halt.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- ToSTNeT By-Issue Information Message: In this tag, information concerning trade and trading halt
-- for an issue (single-issue transaction, basket transaction, or closing price transaction) on the
-- ToSTNeT is set. This data appears as part of realtime data.

jpx_tseequities_tostnet_flex_v19_5.tostnet_byissue_information_message = {}

-- Size: ToSTNeT By-Issue Information Message
jpx_tseequities_tostnet_flex_v19_5.tostnet_byissue_information_message.size =
  jpx_tseequities_tostnet_flex_v19_5.reserved_2.size + 
  jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.size + 
  jpx_tseequities_tostnet_flex_v19_5.trading_halt.size + 
  jpx_tseequities_tostnet_flex_v19_5.transaction_identification_flag.size + 
  jpx_tseequities_tostnet_flex_v19_5.price.size + 
  jpx_tseequities_tostnet_flex_v19_5.trading_volume.size + 
  jpx_tseequities_tostnet_flex_v19_5.turnover.size

-- Display: ToSTNeT By-Issue Information Message
jpx_tseequities_tostnet_flex_v19_5.tostnet_byissue_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: ToSTNeT By-Issue Information Message
jpx_tseequities_tostnet_flex_v19_5.tostnet_byissue_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 2: C
  index, reserved_2 = jpx_tseequities_tostnet_flex_v19_5.reserved_2.dissect(buffer, index, packet, parent)

  -- Market Identification Flag: C
  index, market_identification_flag = jpx_tseequities_tostnet_flex_v19_5.market_identification_flag.dissect(buffer, index, packet, parent)

  -- Trading Halt: Struct of 2 fields
  index, trading_halt = jpx_tseequities_tostnet_flex_v19_5.trading_halt.dissect(buffer, index, packet, parent)

  -- Transaction Identification Flag: C
  index, transaction_identification_flag = jpx_tseequities_tostnet_flex_v19_5.transaction_identification_flag.dissect(buffer, index, packet, parent)

  -- Price: Struct of 5 fields
  index, price = jpx_tseequities_tostnet_flex_v19_5.price.dissect(buffer, index, packet, parent)

  -- Trading Volume: Struct of 2 fields
  index, trading_volume = jpx_tseequities_tostnet_flex_v19_5.trading_volume.dissect(buffer, index, packet, parent)

  -- Turnover: Struct of 2 fields
  index, turnover = jpx_tseequities_tostnet_flex_v19_5.turnover.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: ToSTNeT By-Issue Information Message
jpx_tseequities_tostnet_flex_v19_5.tostnet_byissue_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.tostnet_byissue_information_message, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.tostnet_byissue_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.tostnet_byissue_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.tostnet_byissue_information_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

jpx_tseequities_tostnet_flex_v19_5.payload = {}

-- Dispatch: Payload
jpx_tseequities_tostnet_flex_v19_5.payload.dispatch = {
  ["TI"] = jpx_tseequities_tostnet_flex_v19_5.tostnet_byissue_information_message.dissect,
  ["TM"] = jpx_tseequities_tostnet_flex_v19_5.tostnet_market_information_message.dissect,
  ["LC"] = jpx_tseequities_tostnet_flex_v19_5.control_message.dissect,
}

-- Dissect: Payload
jpx_tseequities_tostnet_flex_v19_5.payload.dissect = function(buffer, offset, packet, parent, tag_id)
  local dissect = jpx_tseequities_tostnet_flex_v19_5.payload.dispatch[tag_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Tag Information: One tag: its two character Tag ID, its data, and the control code that closes it
-- (DC3 between tags, DC1 at the end of the message)

jpx_tseequities_tostnet_flex_v19_5.tag_information = {}

-- Calculate size of: Tag Information
jpx_tseequities_tostnet_flex_v19_5.tag_information.size = function(buffer, offset)
  local index = 0

  index = index + jpx_tseequities_tostnet_flex_v19_5.tag_id.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 2, 2):string()
  index = index + jpx_tseequities_tostnet_flex_v19_5.payload.size(buffer, payload_offset, payload_type)

  index = index + jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.size

  return index
end

-- Display: Tag Information
jpx_tseequities_tostnet_flex_v19_5.tag_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tag Information
jpx_tseequities_tostnet_flex_v19_5.tag_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tag ID: 2 Byte Ascii String Enum with 3 values
  index, tag_id = jpx_tseequities_tostnet_flex_v19_5.tag_id.dissect(buffer, index, packet, parent)

  -- Payload: Runtime Type with 3 branches
  index = jpx_tseequities_tostnet_flex_v19_5.payload.dissect(buffer, index, packet, parent, tag_id)

  -- Separation Of Tag: 1 Byte Unsigned Fixed Width Integer Enum with 2 values
  index, separation_of_tag = jpx_tseequities_tostnet_flex_v19_5.separation_of_tag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tag Information
jpx_tseequities_tostnet_flex_v19_5.tag_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.tag_information, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.tag_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.tag_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.tag_information.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- CB Issue Code: Issue Code layout used when Issue Classification Large Classification is 02
-- CB-Related. The figure carries no label of its own in 5.3.3 (7). FLEX Issue Code is set with
-- right-align.

jpx_tseequities_tostnet_flex_v19_5.cb_issue_code = {}

-- Size: CB Issue Code
jpx_tseequities_tostnet_flex_v19_5.cb_issue_code.size =
  jpx_tseequities_tostnet_flex_v19_5.cb_space.size + 
  jpx_tseequities_tostnet_flex_v19_5.cb_reserved_code.size + 
  jpx_tseequities_tostnet_flex_v19_5.time_symbol.size + 
  jpx_tseequities_tostnet_flex_v19_5.cb_proper_name_code.size

-- Display: CB Issue Code
jpx_tseequities_tostnet_flex_v19_5.cb_issue_code.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: CB Issue Code
jpx_tseequities_tostnet_flex_v19_5.cb_issue_code.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- CB Space: 3 Byte Ascii String
  index, cb_space = jpx_tseequities_tostnet_flex_v19_5.cb_space.dissect(buffer, index, packet, parent)

  -- CB Reserved Code: 1 Byte Ascii String Enum with 4 values
  index, cb_reserved_code = jpx_tseequities_tostnet_flex_v19_5.cb_reserved_code.dissect(buffer, index, packet, parent)

  -- Time Symbol: 4 Byte Ascii String
  index, time_symbol = jpx_tseequities_tostnet_flex_v19_5.time_symbol.dissect(buffer, index, packet, parent)

  -- CB Proper Name Code: 4 Byte Ascii String
  index, cb_proper_name_code = jpx_tseequities_tostnet_flex_v19_5.cb_proper_name_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: CB Issue Code
jpx_tseequities_tostnet_flex_v19_5.cb_issue_code.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.cb_issue_code, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.cb_issue_code.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.cb_issue_code.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.cb_issue_code.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stock Issue Code: Issue Code layout a. Stocks, used when Issue Classification Large
-- Classification is 01 Stock-Related. FLEX Issue Code is set with right-align.

jpx_tseequities_tostnet_flex_v19_5.stock_issue_code = {}

-- Size: Stock Issue Code
jpx_tseequities_tostnet_flex_v19_5.stock_issue_code.size =
  jpx_tseequities_tostnet_flex_v19_5.stock_space.size + 
  jpx_tseequities_tostnet_flex_v19_5.stock_proper_name_code.size + 
  jpx_tseequities_tostnet_flex_v19_5.stock_reserved_code.size

-- Display: Stock Issue Code
jpx_tseequities_tostnet_flex_v19_5.stock_issue_code.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Issue Code
jpx_tseequities_tostnet_flex_v19_5.stock_issue_code.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Space: 7 Byte Ascii String
  index, stock_space = jpx_tseequities_tostnet_flex_v19_5.stock_space.dissect(buffer, index, packet, parent)

  -- Stock Proper Name Code: 4 Byte Ascii String
  index, stock_proper_name_code = jpx_tseequities_tostnet_flex_v19_5.stock_proper_name_code.dissect(buffer, index, packet, parent)

  -- Stock Reserved Code: 1 Byte Ascii String
  index, stock_reserved_code = jpx_tseequities_tostnet_flex_v19_5.stock_reserved_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Issue Code
jpx_tseequities_tostnet_flex_v19_5.stock_issue_code.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.stock_issue_code, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.stock_issue_code.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.stock_issue_code.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.stock_issue_code.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Issue Code: Branch

jpx_tseequities_tostnet_flex_v19_5.issue_code = {}

-- Size: Issue Code
jpx_tseequities_tostnet_flex_v19_5.issue_code.size = 12

-- Dispatch: Issue Code
jpx_tseequities_tostnet_flex_v19_5.issue_code.dispatch = {
  ["01"] = jpx_tseequities_tostnet_flex_v19_5.stock_issue_code.dissect,
  ["02"] = jpx_tseequities_tostnet_flex_v19_5.cb_issue_code.dissect,
  ["  "] = jpx_tseequities_tostnet_flex_v19_5.blank_issue_code.dissect,
}

-- Dissect: Issue Code
jpx_tseequities_tostnet_flex_v19_5.issue_code.dissect = function(buffer, offset, packet, parent, issue_classification_large_classification)
  local dissect = jpx_tseequities_tostnet_flex_v19_5.issue_code.dispatch[issue_classification_large_classification]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Other Issue Code
  return jpx_tseequities_tostnet_flex_v19_5.other_issue_code.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Issue Classification: Set in issue realtime message and issue basic message. In the case of
-- Control, Index and Statistics Message, space is set.

jpx_tseequities_tostnet_flex_v19_5.issue_classification = {}

-- Size: Issue Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification.size =
  jpx_tseequities_tostnet_flex_v19_5.issue_classification_large_classification.size + 
  jpx_tseequities_tostnet_flex_v19_5.issue_classification_medium_classification.size

-- Display: Issue Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Issue Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Issue Classification Large Classification: 2 Byte Ascii String Enum with 3 values
  index, issue_classification_large_classification = jpx_tseequities_tostnet_flex_v19_5.issue_classification_large_classification.dissect(buffer, index, packet, parent)

  -- Issue Classification Medium Classification: 2 Byte Ascii String Nullable
  index, issue_classification_medium_classification = jpx_tseequities_tostnet_flex_v19_5.issue_classification_medium_classification.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Issue Classification
jpx_tseequities_tostnet_flex_v19_5.issue_classification.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.issue_classification, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.issue_classification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.issue_classification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.issue_classification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Type Medium Classification: Branch

jpx_tseequities_tostnet_flex_v19_5.message_type_medium_classification = {}

-- Size: Message Type Medium Classification
jpx_tseequities_tostnet_flex_v19_5.message_type_medium_classification.size = 2

-- Dispatch: Message Type Medium Classification
jpx_tseequities_tostnet_flex_v19_5.message_type_medium_classification.dispatch = {
  ["1"] = jpx_tseequities_tostnet_flex_v19_5.issue_realtime_medium_classification.dissect,
  ["2"] = jpx_tseequities_tostnet_flex_v19_5.statistics_medium_classification.dissect,
  ["3"] = jpx_tseequities_tostnet_flex_v19_5.index_medium_classification.dissect,
  ["4"] = jpx_tseequities_tostnet_flex_v19_5.issue_basic_medium_classification.dissect,
  ["9"] = jpx_tseequities_tostnet_flex_v19_5.control_medium_classification.dissect,
}

-- Dissect: Message Type Medium Classification
jpx_tseequities_tostnet_flex_v19_5.message_type_medium_classification.dissect = function(buffer, offset, packet, parent, message_type_large_classification)
  local dissect = jpx_tseequities_tostnet_flex_v19_5.message_type_medium_classification.dispatch[message_type_large_classification]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Other Medium Classification
  return jpx_tseequities_tostnet_flex_v19_5.other_medium_classification.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Message Type: Large Classification indicates Message Type, and Medium Classification indicates
-- details and other information

jpx_tseequities_tostnet_flex_v19_5.message_type = {}

-- Size: Message Type
jpx_tseequities_tostnet_flex_v19_5.message_type.size =
  jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.size + 
  jpx_tseequities_tostnet_flex_v19_5.message_type_medium_classification.size

-- Display: Message Type
jpx_tseequities_tostnet_flex_v19_5.message_type.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Type
jpx_tseequities_tostnet_flex_v19_5.message_type.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type Large Classification: 1 Byte Ascii String Enum with 5 values
  index, message_type_large_classification = jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.dissect(buffer, index, packet, parent)

  -- Message Type Medium Classification: Runtime Type with 6 branches
  index = jpx_tseequities_tostnet_flex_v19_5.message_type_medium_classification.dissect(buffer, index, packet, parent, message_type_large_classification)

  return index
end

-- Dissect: Message Type
jpx_tseequities_tostnet_flex_v19_5.message_type.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.message_type, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.message_type.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.message_type.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.message_type.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Serial No: Numbered from 1 on each Multicast Group, with the multicast group number in
-- the first to third byte

jpx_tseequities_tostnet_flex_v19_5.message_serial_no = {}

-- Size: Message Serial No
jpx_tseequities_tostnet_flex_v19_5.message_serial_no.size =
  jpx_tseequities_tostnet_flex_v19_5.multicast_group_number.size + 
  jpx_tseequities_tostnet_flex_v19_5.sequence_number.size

-- Display: Message Serial No
jpx_tseequities_tostnet_flex_v19_5.message_serial_no.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Serial No
jpx_tseequities_tostnet_flex_v19_5.message_serial_no.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Multicast Group Number: 3 Byte Unsigned Ascii String
  index, multicast_group_number = jpx_tseequities_tostnet_flex_v19_5.multicast_group_number.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Ascii String Nullable
  index, sequence_number = jpx_tseequities_tostnet_flex_v19_5.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Serial No
jpx_tseequities_tostnet_flex_v19_5.message_serial_no.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.message_serial_no, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.message_serial_no.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.message_serial_no.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.message_serial_no.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Service Header: Jpx Flex 39 byte service header, common to all message types

jpx_tseequities_tostnet_flex_v19_5.service_header = {}

-- Size: Service Header
jpx_tseequities_tostnet_flex_v19_5.service_header.size =
  jpx_tseequities_tostnet_flex_v19_5.message_length.size + 
  jpx_tseequities_tostnet_flex_v19_5.message_serial_no.size + 
  jpx_tseequities_tostnet_flex_v19_5.message_type.size + 
  jpx_tseequities_tostnet_flex_v19_5.exchange_code.size + 
  jpx_tseequities_tostnet_flex_v19_5.session_distinction.size + 
  jpx_tseequities_tostnet_flex_v19_5.issue_classification.size + 
  jpx_tseequities_tostnet_flex_v19_5.issue_code.size

-- Display: Service Header
jpx_tseequities_tostnet_flex_v19_5.service_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Service Header
jpx_tseequities_tostnet_flex_v19_5.service_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 6 Byte Unsigned Ascii String
  index, message_length = jpx_tseequities_tostnet_flex_v19_5.message_length.dissect(buffer, index, packet, parent)

  -- Message Serial No: Struct of 2 fields
  index, message_serial_no = jpx_tseequities_tostnet_flex_v19_5.message_serial_no.dissect(buffer, index, packet, parent)

  -- Message Type: Struct of 2 fields
  index, message_type = jpx_tseequities_tostnet_flex_v19_5.message_type.dissect(buffer, index, packet, parent)

  -- Exchange Code: 1 Byte Ascii String Enum with 6 values
  index, exchange_code = jpx_tseequities_tostnet_flex_v19_5.exchange_code.dissect(buffer, index, packet, parent)

  -- Session Distinction: 2 Byte Ascii String Enum with 4 values
  index, session_distinction = jpx_tseequities_tostnet_flex_v19_5.session_distinction.dissect(buffer, index, packet, parent)

  -- Issue Classification: Struct of 2 fields
  index, issue_classification = jpx_tseequities_tostnet_flex_v19_5.issue_classification.dissect(buffer, index, packet, parent)

  -- Dependency element: Issue Classification Large Classification
  local issue_classification_large_classification = buffer(index - 4, 2):string()

  -- Issue Code: Runtime Type with 4 branches
  index = jpx_tseequities_tostnet_flex_v19_5.issue_code.dissect(buffer, index, packet, parent, issue_classification_large_classification)

  return index
end

-- Dissect: Service Header
jpx_tseequities_tostnet_flex_v19_5.service_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5.fields.service_header, buffer(offset, 0))
    local index = jpx_tseequities_tostnet_flex_v19_5.service_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_tseequities_tostnet_flex_v19_5.service_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_tseequities_tostnet_flex_v19_5.service_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Udp Packet: One Flex user message per datagram: DC1, Service Header, DC2, then the tags

jpx_tseequities_tostnet_flex_v19_5.udp_packet = {}

-- Verify required size of Udp packet
jpx_tseequities_tostnet_flex_v19_5.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= jpx_tseequities_tostnet_flex_v19_5.start_of_message.size + jpx_tseequities_tostnet_flex_v19_5.message_length.size + jpx_tseequities_tostnet_flex_v19_5.message_serial_no.size + jpx_tseequities_tostnet_flex_v19_5.message_type_large_classification.size
end

-- Dissect Udp Packet
jpx_tseequities_tostnet_flex_v19_5.udp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Start Of Message: 1 Byte Unsigned Fixed Width Integer
  index, start_of_message = jpx_tseequities_tostnet_flex_v19_5.start_of_message.dissect(buffer, index, packet, parent)

  -- Service Header: Struct of 7 fields
  index, service_header = jpx_tseequities_tostnet_flex_v19_5.service_header.dissect(buffer, index, packet, parent)

  -- Separation Between Service Header And Data Section: 1 Byte Unsigned Fixed Width Integer
  index, separation_between_service_header_and_data_section = jpx_tseequities_tostnet_flex_v19_5.separation_between_service_header_and_data_section.dissect(buffer, index, packet, parent)

  -- Dependency for Tag Information
  local end_of_payload = buffer:len()

  -- Tag Information: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, tag_information = jpx_tseequities_tostnet_flex_v19_5.tag_information.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_jpx_tseequities_tostnet_flex_v19_5.init()
end

-- Dissector for Jpx TseEquities ToSTNeT Flex 19.5
function omi_jpx_tseequities_tostnet_flex_v19_5.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_jpx_tseequities_tostnet_flex_v19_5.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_jpx_tseequities_tostnet_flex_v19_5, buffer(), omi_jpx_tseequities_tostnet_flex_v19_5.description, "("..buffer:len().." Bytes)")
  return jpx_tseequities_tostnet_flex_v19_5.udp_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Jpx TseEquities ToSTNeT Flex 19.5 (Udp)
local function omi_jpx_tseequities_tostnet_flex_v19_5_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jpx_tseequities_tostnet_flex_v19_5.udp_packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jpx_tseequities_tostnet_flex_v19_5
  omi_jpx_tseequities_tostnet_flex_v19_5.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Jpx TseEquities ToSTNeT Flex 19.5
omi_jpx_tseequities_tostnet_flex_v19_5:register_heuristic("udp", omi_jpx_tseequities_tostnet_flex_v19_5_udp_heuristic)

-- Register Jpx TseEquities ToSTNeT Flex 19.5 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_jpx_tseequities_tostnet_flex_v19_5)
