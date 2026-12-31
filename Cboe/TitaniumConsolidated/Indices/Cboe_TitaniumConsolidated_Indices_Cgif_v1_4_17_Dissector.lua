-----------------------------------------------------------------------
-- Cboe TitaniumConsolidated Indices Cgif v1.4.17 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.4.17
--   Publication: Friday, December 18, 2026
--   Model: Cboe.TitaniumConsolidated.Indices.Cgif.v1.4.17
--   Specification: technical-specifications-cboe-titanium-cboe-global-indices-feed-specification.pdf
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

-- Cboe TitaniumConsolidated Indices Cgif 1.4.17 Protocol
local omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17 = Proto("Omi.Cboe.TitaniumConsolidated.Indices.Cgif.v1.4.17", "Cboe TitaniumConsolidated Indices Cgif 1.4.17")

-- Protocol table
local cboe_titaniumconsolidated_indices_cgif_v1_4_17 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe TitaniumConsolidated Indices Cgif 1.4.17 Fields
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.agent_classification = ProtoField.new("Agent Classification", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.agentclassification", ftypes.STRING, nil, nil, nil, "Originating source of the index. blank = Not Specified, CO = Cboe, CC = Cboe Custom, MS = Morningstar, TP = Third-party, MC = Morningstar Customer.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.byte_length = ProtoField.new("Byte Length", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.bytelength", ftypes.INT8)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.channel = ProtoField.new("Channel", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.channel", ftypes.STRING, nil, nil, nil, "Channel name. MAIN = Cboe Global Indices Feed Main, CGI = Strategy/Benchmark/Custom Indices, MSCI = MSCI, INAV = Intraday Net Asset Values, FTSE = FTSE Russell, MSTAR = Morningstar, CCCY = Crypto Currency.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.channel_length = ProtoField.new("Channel Length", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.channellength", ftypes.UINT8, nil, nil, nil, "Length in bytes of the Channel that follows.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.channels = ProtoField.new("Channels", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.channels", ftypes.STRING, nil, nil, nil, "One entry in a repeating Channels group. Repeats NoChannels times within the containing message.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.current_record_number = ProtoField.new("Current Record Number", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.currentrecordnumber", ftypes.UINT32, nil, nil, nil, "Clients should begin capturing data beginning at 1.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.date = ProtoField.new("Date", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.date", ftypes.STRING)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.date_chars = ProtoField.new("Date Chars", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.datechars", ftypes.STRING)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.description = ProtoField.new("Description", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.description", ftypes.STRING, nil, nil, nil, "Description of the index. Variable length.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.description_length = ProtoField.new("Description Length", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.descriptionlength", ftypes.UINT8, nil, nil, nil, "Length in bytes of the Description that follows.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.effective_business_date = ProtoField.new("Effective Business Date", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.effectivebusinessdate", ftypes.STRING, nil, nil, nil, "EffectiveBusinessDate")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.effective_business_date_chars = ProtoField.new("Effective Business Date Chars", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.effectivebusinessdatechars", ftypes.STRING, nil, nil, nil, "EffectiveBusinessDate Chars")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.exponent = ProtoField.new("Exponent", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.exponent", ftypes.INT8)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.first_msg_seq_num = ProtoField.new("First Msg Seq Num", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.firstmsgseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number on the first message in this packet.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_status = ProtoField.new("Index Status", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.indexstatus", ftypes.STRING, nil, nil, nil, "Status of the index value. N = Normal, I = Indicative.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.length = ProtoField.new("Length", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.length", ftypes.UINT16, nil, nil, nil, "Length of the packet including this length field and the version. 2 byte length.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.mantissa = ProtoField.new("Mantissa", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.mantissa", ftypes.INT32)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.md_entries = ProtoField.new("Md Entries", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.mdentries", ftypes.STRING, nil, nil, nil, "One entry in a repeating MDEntries group. Repeats NoMDEntries times within the containing message.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.md_entry_px = ProtoField.new("Md Entry Px", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.mdentrypx", ftypes.STRING, nil, nil, nil, "MDEntryPx")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.md_entry_type = ProtoField.new("Md Entry Type", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.mdentrytype", ftypes.STRING, nil, nil, nil, "Market Data Entry Type. 0 = Bid, 1 = Ask, 3 = Index Value, 5 = Close Value, 6 = Settlement / EDSP Price.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message_length = ProtoField.new("Message Length", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.messagelength", ftypes.UINT16, nil, nil, nil, "The length of this message including the 2 bytes for this length field.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message_type = ProtoField.new("Message Type", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.messagetype", ftypes.STRING, nil, nil, nil, "FIX-compliant market data message type. May be shared across templates.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.msgseqnum", ftypes.UINT32, nil, nil, nil, "Consecutively increasing sequence number on each message.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.no_channels = ProtoField.new("No Channels", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.nochannels", ftypes.UINT8, nil, nil, nil, "Number of Channels in this message.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.no_md_entries = ProtoField.new("No Md Entries", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.nomdentries", ftypes.UINT8, nil, nil, nil, "Number of MDEntries in this message. Will not exceed 255.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.number_of_messages = ProtoField.new("Number Of Messages", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.numberofmessages", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.sending_time_utc = ProtoField.new("Sending Time", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time the packet was sent. Millisecond timestamp from midnight January 1, 1970 UTC.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.sending_time = ProtoField.new("Sending Time", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time the packet was sent. Millisecond timestamp from midnight January 1, 1970 UTC.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.status = ProtoField.new("Status", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.status", ftypes.UINT8, nil, nil, nil, "Status of index. 1 = Active (loaded and a business day), 2 = Inactive (loaded and not a business day), 3 = Deleted (no longer distributed; removed from the feed after 30 days).")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.summary_type = ProtoField.new("Summary Type", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.summarytype", ftypes.STRING, nil, nil, nil, "Type of summary message.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.symbol = ProtoField.new("Symbol", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.symbol", ftypes.STRING)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.symbol_chars = ProtoField.new("Symbol Chars", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.symbolchars", ftypes.STRING)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.symbol_length = ProtoField.new("Symbol Length", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.symbollength", ftypes.INT8, nil, nil, nil, "Byte Length")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.template_id = ProtoField.new("Template ID", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.templateid", ftypes.UINT8, nil, nil, nil, "Template identifier used for decoding the message structure.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.total_number_of_records = ProtoField.new("Total Number Of Records", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.totalnumberofrecords", ftypes.UINT32, nil, nil, nil, "Total number of updates within loop.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.trading_session_id = ProtoField.new("Trading Session Id", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.tradingsessionid", ftypes.STRING, nil, nil, nil, "Trading session in which the value was produced. R = Regular, E = Extended.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.transact_time_utc = ProtoField.new("Transact Time", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time that data was calculated or produced from client. Applies only to this message within the packet.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.transact_time = ProtoField.new("Transact Time", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time that data was calculated or produced from client. Applies only to this message within the packet.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.version = ProtoField.new("Version", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.version", ftypes.UINT8, nil, nil, nil, "Version associated with the contents and format of this header. Currently 1.")

-- Cboe TitaniumConsolidated Indices Cgif 1.4.17 Framing
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message = ProtoField.new("Message", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.message", ftypes.STRING, nil, nil, nil, "Cgif Message containing message header and payload")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message_header = ProtoField.new("Message Header", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.messageheader", ftypes.STRING, nil, nil, nil, "Cgif Message Header common to all messages. Per spec section \"Message Header\": Length + Template ID + MessageType + MsgSeqNum, 8 bytes total. Template ID drives payload dispatch; MessageType is per-spec FIX-compliant market data type (may be shared across templates); MsgSeqNum is the per-channel monotonic sequence number.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.packet = ProtoField.new("Packet", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.packet", ftypes.STRING, nil, nil, nil, "Cgif Udp Packet")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.packet_header = ProtoField.new("Packet Header", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.packetheader", ftypes.STRING, nil, nil, nil, "Cgif packet header appearing once at the beginning of each packet")

-- Cboe TitaniumConsolidated Indices 1.4.17 Application Messages
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.contributor_value_message = ProtoField.new("Contributor Value Message", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.contributorvaluemessage", ftypes.STRING, nil, nil, nil, "Contributor Value message containing values associated with a given symbol or index, transmitted when received by Cboe.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Heartbeat / line integrity message transmitted every 5 seconds. Contains only the standard message header (MessageType \"0\").")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_definition_message = ProtoField.new("Index Definition Message", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.indexdefinitionmessage", ftypes.STRING, nil, nil, nil, "Index Definition message published for every index within each cycle. Contains index information including current status, channel name, current trading date, data source, and description. Published on the Cboe Global Indices Definition Feed (CGIDF).")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_summary_message = ProtoField.new("Index Summary Message", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.indexsummarymessage", ftypes.STRING, nil, nil, nil, "Index Summary message containing values associated with start or end of day. Includes an effective business date for reference.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_value_message = ProtoField.new("Index Value Message", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.indexvaluemessage", ftypes.STRING, nil, nil, nil, "Index Value message containing values associated with a calculated index. May include Index Value, Bid, and Ask MDEntries.")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_value_with_session_message = ProtoField.new("Index Value With Session Message", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.indexvaluewithsessionmessage", ftypes.STRING, nil, nil, nil, "Index Value With Session message contains the values associated with a calculated index, the trading session in which the value was produced and the business date to which the value applies (effective TBD).")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_value_with_status_message = ProtoField.new("Index Value With Status Message", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.indexvaluewithstatusmessage", ftypes.STRING, nil, nil, nil, "Index Value With Status message contains the values associated with a calculated index along with a status describing whether the value is indicative or not. Valid entry types include close and settlement markers.")

-- Cboe TitaniumConsolidated Indices Cgif 1.4.17 Generated Fields
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.channels_index = ProtoField.new("Channels Index", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.channelsindex", ftypes.UINT16)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.md_entries_index = ProtoField.new("Md Entries Index", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.mdentriesindex", ftypes.UINT16)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message_index = ProtoField.new("Message Index", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.messageindex", ftypes.UINT16)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.titaniumconsolidated.indices.cgif.v1.4.17.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.experts.undecoded = ProtoExpert.new("cboe.titaniumconsolidated.indices.cgif.v1.4.17.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.experts.trailing_bytes = ProtoExpert.new("cboe.titaniumconsolidated.indices.cgif.v1.4.17.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Cboe TitaniumConsolidated Indices Cgif 1.4.17 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_titaniumconsolidated_indices_cgif_v1_4_17.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe TitaniumConsolidated Indices Cgif 1.4.17 Element Dissection Options
show.repeating_groups = true
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Cboe TitaniumConsolidated Indices Cgif 1.4.17 Show Options
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_application_messages then
    show.application_messages = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_headers then
    show.headers = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_headers
  end
  if show.repeating_groups ~= omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_repeating_groups then
    show.repeating_groups = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_structs then
    show.structs = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_indexes then
    show.indexes = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_sequences then
    show.sequences = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.show_sequences
  end
  if cboe_titaniumconsolidated_indices_cgif_v1_4_17.timestamp_format ~= omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.timestamp_format then
    cboe_titaniumconsolidated_indices_cgif_v1_4_17.timestamp_format = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Cboe TitaniumConsolidated Indices Cgif 1.4.17 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Agent Classification: Originating source of the index. blank = Not Specified, CO = Cboe, CC =
-- Cboe Custom, MS = Morningstar, TP = Third-party, MC = Morningstar Customer.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.agent_classification = {}

-- Size: Agent Classification
cboe_titaniumconsolidated_indices_cgif_v1_4_17.agent_classification.size = 2

-- Parse: Agent Classification
cboe_titaniumconsolidated_indices_cgif_v1_4_17.agent_classification.parse = TvbRange.string

-- Display: Agent Classification
cboe_titaniumconsolidated_indices_cgif_v1_4_17.agent_classification.display = function(value)
  if value == "  " then
    return "Agent Classification: Not Specified (<whitespace>)"
  end
  if value == "CO" then
    return "Agent Classification: Cboe (CO)"
  end
  if value == "CC" then
    return "Agent Classification: Cboe Custom (CC)"
  end
  if value == "MS" then
    return "Agent Classification: Morningstar (MS)"
  end
  if value == "TP" then
    return "Agent Classification: Third Party (TP)"
  end
  if value == "MC" then
    return "Agent Classification: Morningstar Customer (MC)"
  end

  return "Agent Classification: Unknown("..value..")"
end

-- Dissect: Agent Classification
cboe_titaniumconsolidated_indices_cgif_v1_4_17.agent_classification.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.agent_classification.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.agent_classification.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.agent_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.agent_classification, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Byte Length

cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length = {}

-- Size: Byte Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.size = 1

-- Parse: Byte Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.parse = TvbRange.int

-- Display: Byte Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.display = function(value)
  if value == 10 then
    return "Byte Length: Date Length (10)"
  end

  return "Byte Length: Unknown("..value..")"
end

-- Dissect: Byte Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.byte_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel: Channel name. MAIN = Cboe Global Indices Feed Main, CGI = Strategy/Benchmark/Custom
-- Indices, MSCI = MSCI, INAV = Intraday Net Asset Values, FTSE = FTSE Russell, MSTAR = Morningstar,
-- CCCY = Crypto Currency.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel = {}

-- Display: Channel
cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel.display = function(value)
  return "Channel: "..value
end

-- Dissect runtime sized field: Channel
cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.channel, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Channel Length: Length in bytes of the Channel that follows.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel_length = {}

-- Size: Channel Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel_length.size = 1

-- Parse: Channel Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel_length.parse = TvbRange.uint

-- Display: Channel Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel_length.display = function(value)
  return "Channel Length: "..value
end

-- Dissect: Channel Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel_length.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel_length.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.channel_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Record Number: Clients should begin capturing data beginning at 1.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.current_record_number = {}

-- Size: Current Record Number
cboe_titaniumconsolidated_indices_cgif_v1_4_17.current_record_number.size = 4

-- Parse: Current Record Number
cboe_titaniumconsolidated_indices_cgif_v1_4_17.current_record_number.parse = TvbRange.uint

-- Display: Current Record Number
cboe_titaniumconsolidated_indices_cgif_v1_4_17.current_record_number.display = function(value)
  return "Current Record Number: "..value
end

-- Dissect: Current Record Number
cboe_titaniumconsolidated_indices_cgif_v1_4_17.current_record_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.current_record_number.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.current_record_number.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.current_record_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.current_record_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Date Chars

cboe_titaniumconsolidated_indices_cgif_v1_4_17.date_chars = {}

-- Size: Date Chars
cboe_titaniumconsolidated_indices_cgif_v1_4_17.date_chars.size = 10

-- Parse: Date Chars
cboe_titaniumconsolidated_indices_cgif_v1_4_17.date_chars.parse = TvbRange.string

-- Display: Date Chars
cboe_titaniumconsolidated_indices_cgif_v1_4_17.date_chars.display = function(value)
  return "Date Chars: "..value
end

-- Dissect: Date Chars
cboe_titaniumconsolidated_indices_cgif_v1_4_17.date_chars.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.date_chars.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.date_chars.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.date_chars.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.date_chars, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Description: Description of the index. Variable length.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.description = {}

-- Display: Description
cboe_titaniumconsolidated_indices_cgif_v1_4_17.description.display = function(value)
  return "Description: "..value
end

-- Dissect runtime sized field: Description
cboe_titaniumconsolidated_indices_cgif_v1_4_17.description.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.description.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.description, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Description Length: Length in bytes of the Description that follows.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.description_length = {}

-- Size: Description Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.description_length.size = 1

-- Parse: Description Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.description_length.parse = TvbRange.uint

-- Display: Description Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.description_length.display = function(value)
  return "Description Length: "..value
end

-- Dissect: Description Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.description_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.description_length.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.description_length.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.description_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.description_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Effective Business Date Chars

cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date_chars = {}

-- Size: Effective Business Date Chars
cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date_chars.size = 8

-- Display: Effective Business Date Chars
cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date_chars.display = function(value)
  if #value < 8 then
    return "Effective Business Date Chars: "..value
  end

  return "Effective Business Date Chars: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Effective Business Date Chars
cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date_chars.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date_chars.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date_chars.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.effective_business_date_chars, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exponent

cboe_titaniumconsolidated_indices_cgif_v1_4_17.exponent = {}

-- Size: Exponent
cboe_titaniumconsolidated_indices_cgif_v1_4_17.exponent.size = 1

-- Parse: Exponent
cboe_titaniumconsolidated_indices_cgif_v1_4_17.exponent.parse = TvbRange.int

-- Display: Exponent
cboe_titaniumconsolidated_indices_cgif_v1_4_17.exponent.display = function(value)
  return "Exponent: "..value
end

-- Dissect: Exponent
cboe_titaniumconsolidated_indices_cgif_v1_4_17.exponent.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.exponent.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.exponent.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.exponent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- First Msg Seq Num: The sequence number on the first message in this packet.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.first_msg_seq_num = {}

-- Size: First Msg Seq Num
cboe_titaniumconsolidated_indices_cgif_v1_4_17.first_msg_seq_num.size = 4

-- Parse: First Msg Seq Num
cboe_titaniumconsolidated_indices_cgif_v1_4_17.first_msg_seq_num.parse = TvbRange.uint

-- Display: First Msg Seq Num
cboe_titaniumconsolidated_indices_cgif_v1_4_17.first_msg_seq_num.display = function(value)
  return "First Msg Seq Num: "..value
end

-- Dissect: First Msg Seq Num
cboe_titaniumconsolidated_indices_cgif_v1_4_17.first_msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.first_msg_seq_num.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.first_msg_seq_num.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.first_msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.first_msg_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Status: Status of the index value. N = Normal, I = Indicative.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status = {}

-- Size: Index Status
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.size = 1

-- Parse: Index Status
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.parse = TvbRange.string

-- Display: Index Status
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.labels = {
  ["N"] = "Index Status: Normal (N)",
  ["I"] = "Index Status: Indicative (I)",
}

cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.display = function(value)
  return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.labels[value] or "Index Status: Unknown("..value..")"
end

-- Dissect: Index Status
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Length: Length of the packet including this length field and the version. 2 byte length.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.length = {}

-- Size: Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.length.size = 2

-- Parse: Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.length.parse = TvbRange.uint

-- Display: Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.length.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.length.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mantissa

cboe_titaniumconsolidated_indices_cgif_v1_4_17.mantissa = {}

-- Size: Mantissa
cboe_titaniumconsolidated_indices_cgif_v1_4_17.mantissa.size = 4

-- Parse: Mantissa
cboe_titaniumconsolidated_indices_cgif_v1_4_17.mantissa.parse = TvbRange.int

-- Display: Mantissa
cboe_titaniumconsolidated_indices_cgif_v1_4_17.mantissa.display = function(value)
  return "Mantissa: "..value
end

-- Dissect: Mantissa
cboe_titaniumconsolidated_indices_cgif_v1_4_17.mantissa.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.mantissa.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.mantissa.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.mantissa, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Md Entry Type: Market Data Entry Type. 0 = Bid, 1 = Ask, 3 = Index Value, 5 = Close Value, 6 =
-- Settlement / EDSP Price.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type = {}

-- Size: Md Entry Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.size = 1

-- Parse: Md Entry Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.parse = TvbRange.string

-- Display: Md Entry Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.labels = {
  ["0"] = "Md Entry Type: Bid (0)",
  ["1"] = "Md Entry Type: Ask (1)",
  ["3"] = "Md Entry Type: Index Value (3)",
  ["5"] = "Md Entry Type: Close Value (5)",
  ["6"] = "Md Entry Type: Settlement (6)",
}

cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.display = function(value)
  return cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.labels[value] or "Md Entry Type: Unknown("..value..")"
end

-- Dissect: Md Entry Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.md_entry_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: The length of this message including the 2 bytes for this length field.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_length = {}

-- Size: Message Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_length.size = 2

-- Parse: Message Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_length.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_length.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: FIX-compliant market data message type. May be shared across templates.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type = {}

-- Size: Message Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.size = 1

-- Parse: Message Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.parse = TvbRange.string

-- Display: Message Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.labels = {
  ["X"] = "Message Type: Market Data Incremental Refresh (X)",
  ["D"] = "Message Type: Index Definition (D)",
  ["0"] = "Message Type: Heartbeat (0)",
}

cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.display = function(value)
  return cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Seq Num: Consecutively increasing sequence number on each message.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.msg_seq_num = {}

-- Size: Msg Seq Num
cboe_titaniumconsolidated_indices_cgif_v1_4_17.msg_seq_num.size = 4

-- Parse: Msg Seq Num
cboe_titaniumconsolidated_indices_cgif_v1_4_17.msg_seq_num.parse = TvbRange.uint

-- Display: Msg Seq Num
cboe_titaniumconsolidated_indices_cgif_v1_4_17.msg_seq_num.display = function(value)
  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
cboe_titaniumconsolidated_indices_cgif_v1_4_17.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.msg_seq_num.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.msg_seq_num.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Channels: Number of Channels in this message.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_channels = {}

-- Size: No Channels
cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_channels.size = 1

-- Parse: No Channels
cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_channels.parse = TvbRange.uint

-- Display: No Channels
cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_channels.display = function(value)
  return "No Channels: "..value
end

-- Dissect: No Channels
cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_channels.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_channels.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_channels.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_channels.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.no_channels, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Md Entries: Number of MDEntries in this message. Will not exceed 255.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries = {}

-- Size: No Md Entries
cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.size = 1

-- Parse: No Md Entries
cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.parse = TvbRange.uint

-- Display: No Md Entries
cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.display = function(value)
  return "No Md Entries: "..value
end

-- Dissect: No Md Entries
cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.no_md_entries, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Messages: The number of messages in this packet.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.number_of_messages = {}

-- Size: Number Of Messages
cboe_titaniumconsolidated_indices_cgif_v1_4_17.number_of_messages.size = 1

-- Parse: Number Of Messages
cboe_titaniumconsolidated_indices_cgif_v1_4_17.number_of_messages.parse = TvbRange.uint

-- Display: Number Of Messages
cboe_titaniumconsolidated_indices_cgif_v1_4_17.number_of_messages.display = function(value)
  return "Number Of Messages: "..value
end

-- Dissect: Number Of Messages
cboe_titaniumconsolidated_indices_cgif_v1_4_17.number_of_messages.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.number_of_messages.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.number_of_messages.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.number_of_messages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.number_of_messages, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sending Time: The time the packet was sent. Millisecond timestamp from midnight January 1, 1970
-- UTC.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.sending_time = {}

-- Size: Sending Time
cboe_titaniumconsolidated_indices_cgif_v1_4_17.sending_time.size = 8

-- Parse: Sending Time
cboe_titaniumconsolidated_indices_cgif_v1_4_17.sending_time.parse = TvbRange.uint64

-- Dissect: Sending Time
cboe_titaniumconsolidated_indices_cgif_v1_4_17.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.sending_time.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.sending_time
  if cboe_titaniumconsolidated_indices_cgif_v1_4_17.timestamp_format == 3 then field = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.sending_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: Status of index. 1 = Active (loaded and a business day), 2 = Inactive (loaded and not a
-- business day), 3 = Deleted (no longer distributed; removed from the feed after 30 days).

cboe_titaniumconsolidated_indices_cgif_v1_4_17.status = {}

-- Size: Status
cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.size = 1

-- Parse: Status
cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.parse = TvbRange.uint

-- Display: Status
cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.labels = {
  [1] = "Status: Active (1)",
  [2] = "Status: Inactive (2)",
  [3] = "Status: Deleted (3)",
}

cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.display = function(value)
  return cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Summary Type: Type of summary message.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type = {}

-- Size: Summary Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.size = 1

-- Parse: Summary Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.parse = TvbRange.string

-- Display: Summary Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.labels = {
  ["1"] = "Summary Type: Sod (1)",
  ["2"] = "Summary Type: Eod (2)",
}

cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.display = function(value)
  return cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.labels[value] or "Summary Type: Unknown("..value..")"
end

-- Dissect: Summary Type
cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.summary_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Chars

cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_chars = {}

-- Display: Symbol Chars
cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_chars.display = function(value)
  return "Symbol Chars: "..value
end

-- Dissect runtime sized field: Symbol Chars
cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_chars.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_chars.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.symbol_chars, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Symbol Length: Byte Length

cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_length = {}

-- Size: Symbol Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_length.size = 1

-- Parse: Symbol Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_length.parse = TvbRange.int

-- Display: Symbol Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_length.display = function(value)
  return "Symbol Length: "..value
end

-- Dissect: Symbol Length
cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_length.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_length.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.symbol_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Template ID: Template identifier used for decoding the message structure.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.template_id = {}

-- Size: Template ID
cboe_titaniumconsolidated_indices_cgif_v1_4_17.template_id.size = 1

-- Parse: Template ID
cboe_titaniumconsolidated_indices_cgif_v1_4_17.template_id.parse = TvbRange.uint

-- Display: Template ID
cboe_titaniumconsolidated_indices_cgif_v1_4_17.template_id.display = function(value)
  if value == 0x10 then
    return "Template ID: Heartbeat Message (0x10)"
  end
  if value == 0x16 then
    return "Template ID: Index Value Message (0x16)"
  end
  if value == 0x17 then
    return "Template ID: Contributor Value Message (0x17)"
  end
  if value == 0x18 then
    return "Template ID: Index Summary Message (0x18)"
  end
  if value == 0x19 then
    return "Template ID: Index Value With Status Message (0x19)"
  end
  if value == 0x1B then
    return "Template ID: Index Value With Session Message (0x1B)"
  end
  if value == 0x1A then
    return "Template ID: Index Definition Message (0x1A)"
  end

  return "Template ID: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Template ID
cboe_titaniumconsolidated_indices_cgif_v1_4_17.template_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.template_id.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.template_id.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.template_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Number Of Records: Total number of updates within loop.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.total_number_of_records = {}

-- Size: Total Number Of Records
cboe_titaniumconsolidated_indices_cgif_v1_4_17.total_number_of_records.size = 4

-- Parse: Total Number Of Records
cboe_titaniumconsolidated_indices_cgif_v1_4_17.total_number_of_records.parse = TvbRange.uint

-- Display: Total Number Of Records
cboe_titaniumconsolidated_indices_cgif_v1_4_17.total_number_of_records.display = function(value)
  return "Total Number Of Records: "..value
end

-- Dissect: Total Number Of Records
cboe_titaniumconsolidated_indices_cgif_v1_4_17.total_number_of_records.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.total_number_of_records.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.total_number_of_records.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.total_number_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.total_number_of_records, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Session Id: Trading session in which the value was produced. R = Regular, E = Extended.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id = {}

-- Size: Trading Session Id
cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.size = 1

-- Parse: Trading Session Id
cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.parse = TvbRange.string

-- Display: Trading Session Id
cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.labels = {
  ["R"] = "Trading Session Id: Regular (R)",
  ["E"] = "Trading Session Id: Extended (E)",
}

cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.display = function(value)
  return cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.labels[value] or "Trading Session Id: Unknown("..value..")"
end

-- Dissect: Trading Session Id
cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.trading_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transact Time: Time that data was calculated or produced from client. Applies only to this
-- message within the packet.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.transact_time = {}

-- Size: Transact Time
cboe_titaniumconsolidated_indices_cgif_v1_4_17.transact_time.size = 8

-- Parse: Transact Time
cboe_titaniumconsolidated_indices_cgif_v1_4_17.transact_time.parse = TvbRange.uint64

-- Dissect: Transact Time
cboe_titaniumconsolidated_indices_cgif_v1_4_17.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.transact_time.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.transact_time
  if cboe_titaniumconsolidated_indices_cgif_v1_4_17.timestamp_format == 3 then field = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.transact_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Version: Version associated with the contents and format of this header. Currently 1.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.version = {}

-- Size: Version
cboe_titaniumconsolidated_indices_cgif_v1_4_17.version.size = 1

-- Parse: Version
cboe_titaniumconsolidated_indices_cgif_v1_4_17.version.parse = TvbRange.uint

-- Display: Version
cboe_titaniumconsolidated_indices_cgif_v1_4_17.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
cboe_titaniumconsolidated_indices_cgif_v1_4_17.version.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.version.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.version.parse(range)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe TitaniumConsolidated Indices Cgif 1.4.17
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Channels: One entry in a repeating Channels group. Repeats NoChannels times within the containing
-- message.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.channels = {}

-- Calculate size of: Channels
cboe_titaniumconsolidated_indices_cgif_v1_4_17.channels.size = function(buffer, offset)
  local index = 0

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel_length.size

  -- Parse runtime size of: Channel
  index = index + buffer(offset + index - 1, 1):uint()

  return index
end

-- Display: Channels
cboe_titaniumconsolidated_indices_cgif_v1_4_17.channels.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Channels
cboe_titaniumconsolidated_indices_cgif_v1_4_17.channels.fields = function(buffer, offset, packet, parent, channels_index)
  local index = offset

  -- Implicit Channels Index
  if channels_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.channels_index, channels_index)
    tree.set_generated(iteration)
  end

  -- Channel Length: length
  index, channel_length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Channel
  index, channel = cboe_titaniumconsolidated_indices_cgif_v1_4_17.channel.dissect(buffer, index, packet, parent, channel_length)

  return index
end

-- Dissect: Channels
cboe_titaniumconsolidated_indices_cgif_v1_4_17.channels.dissect = function(buffer, offset, packet, parent, channels_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.channels, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.channels.fields(buffer, offset, packet, parent, channels_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.channels.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.channels.fields(buffer, offset, packet, parent, channels_index)
  end
end

-----------------------------------------------------------------------
-- Date

cboe_titaniumconsolidated_indices_cgif_v1_4_17.date = {}

-- Size: Date
cboe_titaniumconsolidated_indices_cgif_v1_4_17.date.size =
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.date_chars.size

-- Display: Date
cboe_titaniumconsolidated_indices_cgif_v1_4_17.date.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Date
cboe_titaniumconsolidated_indices_cgif_v1_4_17.date.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Byte Length: int8
  index, byte_length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.dissect(buffer, index, packet, parent)

  -- Date Chars: string
  index, date_chars = cboe_titaniumconsolidated_indices_cgif_v1_4_17.date_chars.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Date
cboe_titaniumconsolidated_indices_cgif_v1_4_17.date.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.date, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.date.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.date.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.date.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol

cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol = {}

-- Calculate size of: Symbol
cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.size = function(buffer, offset)
  local index = 0

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_length.size

  -- Parse runtime size of: Symbol Chars
  index = index + buffer(offset + index - 1, 1):int()

  return index
end

-- Display: Symbol
cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol
cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Length: int8
  index, symbol_length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Symbol Chars
  index, symbol_chars = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol_chars.dissect(buffer, index, packet, parent, symbol_length)

  return index
end

-- Dissect: Symbol
cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.symbol, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Definition Message: Index Definition message published for every index within each cycle.
-- Contains index information including current status, channel name, current trading date, data
-- source, and description. Published on the Cboe Global Indices Definition Feed (CGIDF).

cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_definition_message = {}

-- Calculate size of: Index Definition Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.current_record_number.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.total_number_of_records.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.size(buffer, offset + index)

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.description_length.size

  -- Parse runtime size of: Description
  index = index + buffer(offset + index - 1, 1):uint()

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.date.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.agent_classification.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_channels.size

  -- Calculate field size from count
  local channels_count = buffer(offset + index - 1, 1):uint()
  for i = 1, channels_count do
    index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.channels.size(buffer, offset + index)
  end
  return index
end

-- Display: Index Definition Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Definition Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Record Number: uInt32
  index, current_record_number = cboe_titaniumconsolidated_indices_cgif_v1_4_17.current_record_number.dissect(buffer, index, packet, parent)

  -- Total Number Of Records: uInt32
  index, total_number_of_records = cboe_titaniumconsolidated_indices_cgif_v1_4_17.total_number_of_records.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.dissect(buffer, index, packet, parent)

  -- Description Length: length
  index, description_length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.description_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Description
  index, description = cboe_titaniumconsolidated_indices_cgif_v1_4_17.description.dissect(buffer, index, packet, parent, description_length)

  -- Date: Struct of 2 fields
  index, date = cboe_titaniumconsolidated_indices_cgif_v1_4_17.date.dissect(buffer, index, packet, parent)

  -- Status: uInt32
  index, status = cboe_titaniumconsolidated_indices_cgif_v1_4_17.status.dissect(buffer, index, packet, parent)

  -- Agent Classification: two byte string
  index, agent_classification = cboe_titaniumconsolidated_indices_cgif_v1_4_17.agent_classification.dissect(buffer, index, packet, parent)

  -- No Channels: length
  index, no_channels = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_channels.dissect(buffer, index, packet, parent)

  -- Repeating: Channels
  for channels_index = 1, no_channels do
    index, channels = cboe_titaniumconsolidated_indices_cgif_v1_4_17.channels.dissect(buffer, index, packet, parent, channels_index)
  end

  return index
end

-- Dissect: Index Definition Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_definition_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Md Entry Px

cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_px = {}

-- Size: Md Entry Px
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_px.size =
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.exponent.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.mantissa.size

-- Display: Md Entry Px
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_px.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Md Entry Px
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_px.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Exponent: int8
  index, exponent = cboe_titaniumconsolidated_indices_cgif_v1_4_17.exponent.dissect(buffer, index, packet, parent)

  -- Mantissa: int32
  index, mantissa = cboe_titaniumconsolidated_indices_cgif_v1_4_17.mantissa.dissect(buffer, index, packet, parent)

  -- Composite value
  local md_entry_px = mantissa * 10 ^ exponent

  return index, md_entry_px
end

-- Dissect: Md Entry Px
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_px.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.md_entry_px, buffer(offset, 0))
    local index, value = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_px.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_px.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_px.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Md Entries: One entry in a repeating MDEntries group. Repeats NoMDEntries times within the
-- containing message.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries = {}

-- Size: Md Entries
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.size =
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_px.size

-- Display: Md Entries
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Entries
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.fields = function(buffer, offset, packet, parent, md_entries_index)
  local index = offset

  -- Implicit Md Entries Index
  if md_entries_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.md_entries_index, md_entries_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Type: single byte string
  index, md_entry_type = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_type.dissect(buffer, index, packet, parent)

  -- Md Entry Px: Struct of 2 fields
  index, md_entry_px = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entry_px.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Entries
cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.dissect = function(buffer, offset, packet, parent, md_entries_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.md_entries, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.fields(buffer, offset, packet, parent, md_entries_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.fields(buffer, offset, packet, parent, md_entries_index)
  end
end

-----------------------------------------------------------------------
-- Effective Business Date

cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date = {}

-- Size: Effective Business Date
cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.size =
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date_chars.size

-- Display: Effective Business Date
cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Effective Business Date
cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Byte Length: int8
  index, byte_length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.byte_length.dissect(buffer, index, packet, parent)

  -- Effective Business Date Chars: string
  index, effective_business_date_chars = cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date_chars.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Effective Business Date
cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.effective_business_date, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Value With Session Message: Index Value With Session message contains the values associated
-- with a calculated index, the trading session in which the value was produced and the business
-- date to which the value applies (effective TBD).

cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_session_message = {}

-- Calculate size of: Index Value With Session Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_session_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.size(buffer, offset + index)

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.size

  -- Calculate field size from count
  local md_entries_count = buffer(offset + index - 1, 1):uint()
  index = index + md_entries_count * 6

  return index
end

-- Display: Index Value With Session Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Value With Session Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Status: single byte string
  index, index_status = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.dissect(buffer, index, packet, parent)

  -- Trading Session Id: single byte string
  index, trading_session_id = cboe_titaniumconsolidated_indices_cgif_v1_4_17.trading_session_id.dissect(buffer, index, packet, parent)

  -- Effective Business Date: Struct of 2 fields
  index, effective_business_date = cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.dissect(buffer, index, packet, parent)

  -- No Md Entries: length
  index, no_md_entries = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Md Entries
  for md_entries_index = 1, no_md_entries do
    index, md_entries = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.dissect(buffer, index, packet, parent, md_entries_index)
  end

  return index
end

-- Dissect: Index Value With Session Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_value_with_session_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_session_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Value With Status Message: Index Value With Status message contains the values associated
-- with a calculated index along with a status describing whether the value is indicative or not.
-- Valid entry types include close and settlement markers.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_status_message = {}

-- Calculate size of: Index Value With Status Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_status_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.size(buffer, offset + index)

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.size

  -- Calculate field size from count
  local md_entries_count = buffer(offset + index - 1, 1):uint()
  index = index + md_entries_count * 6

  return index
end

-- Display: Index Value With Status Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Value With Status Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Status: single byte string
  index, index_status = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_status.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.dissect(buffer, index, packet, parent)

  -- No Md Entries: length
  index, no_md_entries = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Md Entries
  for md_entries_index = 1, no_md_entries do
    index, md_entries = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.dissect(buffer, index, packet, parent, md_entries_index)
  end

  return index
end

-- Dissect: Index Value With Status Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_value_with_status_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Summary Message: Index Summary message containing values associated with start or end of
-- day. Includes an effective business date for reference.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_summary_message = {}

-- Calculate size of: Index Summary Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_summary_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.transact_time.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.size(buffer, offset + index)

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.size

  -- Calculate field size from count
  local md_entries_count = buffer(offset + index - 1, 1):uint()
  index = index + md_entries_count * 6

  return index
end

-- Display: Index Summary Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Summary Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cboe_titaniumconsolidated_indices_cgif_v1_4_17.transact_time.dissect(buffer, index, packet, parent)

  -- Effective Business Date: Struct of 2 fields
  index, effective_business_date = cboe_titaniumconsolidated_indices_cgif_v1_4_17.effective_business_date.dissect(buffer, index, packet, parent)

  -- Summary Type: single byte string
  index, summary_type = cboe_titaniumconsolidated_indices_cgif_v1_4_17.summary_type.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.dissect(buffer, index, packet, parent)

  -- No Md Entries: length
  index, no_md_entries = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Md Entries
  for md_entries_index = 1, no_md_entries do
    index, md_entries = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.dissect(buffer, index, packet, parent, md_entries_index)
  end

  return index
end

-- Dissect: Index Summary Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_summary_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_summary_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Contributor Value Message: Contributor Value message containing values associated with a given
-- symbol or index, transmitted when received by Cboe.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.contributor_value_message = {}

-- Calculate size of: Contributor Value Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.contributor_value_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.transact_time.size

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.size(buffer, offset + index)

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.size

  -- Calculate field size from count
  local md_entries_count = buffer(offset + index - 1, 1):uint()
  index = index + md_entries_count * 6

  return index
end

-- Display: Contributor Value Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.contributor_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contributor Value Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.contributor_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cboe_titaniumconsolidated_indices_cgif_v1_4_17.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.dissect(buffer, index, packet, parent)

  -- No Md Entries: length
  index, no_md_entries = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Md Entries
  for md_entries_index = 1, no_md_entries do
    index, md_entries = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.dissect(buffer, index, packet, parent, md_entries_index)
  end

  return index
end

-- Dissect: Contributor Value Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.contributor_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.contributor_value_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.contributor_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.contributor_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.contributor_value_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Value Message: Index Value message containing values associated with a calculated index.
-- May include Index Value, Bid, and Ask MDEntries.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_message = {}

-- Calculate size of: Index Value Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.size(buffer, offset + index)

  index = index + cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.size

  -- Calculate field size from count
  local md_entries_count = buffer(offset + index - 1, 1):uint()
  index = index + md_entries_count * 6

  return index
end

-- Display: Index Value Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Value Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: Struct of 2 fields
  index, symbol = cboe_titaniumconsolidated_indices_cgif_v1_4_17.symbol.dissect(buffer, index, packet, parent)

  -- No Md Entries: length
  index, no_md_entries = cboe_titaniumconsolidated_indices_cgif_v1_4_17.no_md_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Md Entries
  for md_entries_index = 1, no_md_entries do
    index, md_entries = cboe_titaniumconsolidated_indices_cgif_v1_4_17.md_entries.dissect(buffer, index, packet, parent, md_entries_index)
  end

  return index
end

-- Dissect: Index Value Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.index_value_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Message: Heartbeat / line integrity message transmitted every 5 seconds. Contains only
-- the standard message header (MessageType "0").

cboe_titaniumconsolidated_indices_cgif_v1_4_17.heartbeat_message = {}

-- Display: Heartbeat Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Payload: Branch

cboe_titaniumconsolidated_indices_cgif_v1_4_17.payload = {}

-- Dissect: Payload
cboe_titaniumconsolidated_indices_cgif_v1_4_17.payload.dissect = function(buffer, offset, packet, parent, template_id)
  -- Dissect Heartbeat Message
  if template_id == 0x10 then
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.heartbeat_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Index Value Message
  if template_id == 0x16 then
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Contributor Value Message
  if template_id == 0x17 then
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.contributor_value_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Index Summary Message
  if template_id == 0x18 then
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Index Value With Status Message
  if template_id == 0x19 then
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Index Value With Session Message
  if template_id == 0x1B then
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_value_with_session_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Index Definition Message
  if template_id == 0x1A then
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.index_definition_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Cgif Message Header common to all messages. Per spec section "Message Header":
-- Length + Template ID + MessageType + MsgSeqNum, 8 bytes total. Template ID drives payload
-- dispatch; MessageType is per-spec FIX-compliant market data type (may be shared across
-- templates); MsgSeqNum is the per-channel monotonic sequence number.

cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_header = {}

-- Size: Message Header
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_header.size =
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_length.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.template_id.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.msg_seq_num.size

-- Display: Message Header
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_length.dissect(buffer, index, packet, parent)

  -- Template ID: 1 Byte Unsigned Fixed Width Integer Enum with 7 values
  index, template_id = cboe_titaniumconsolidated_indices_cgif_v1_4_17.template_id.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 3 values
  index, message_type = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_type.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, msg_seq_num = cboe_titaniumconsolidated_indices_cgif_v1_4_17.msg_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message_header, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message: Cgif Message containing message header and payload

cboe_titaniumconsolidated_indices_cgif_v1_4_17.message = {}

-- Display: Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message_sequence_number, UInt64.new(cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 4 fields
  index, message_header = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template ID
  local template_id = buffer(index - 6, 1):uint()

  -- Payload: Runtime Type with 7 branches
  index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Message
cboe_titaniumconsolidated_indices_cgif_v1_4_17.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(cboe_titaniumconsolidated_indices_cgif_v1_4_17.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cboe_titaniumconsolidated_indices_cgif_v1_4_17.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Packet Header: Cgif packet header appearing once at the beginning of each packet

cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_header = {}

-- Size: Packet Header
cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_header.size =
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.version.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.length.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.sending_time.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.number_of_messages.size + 
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.first_msg_seq_num.size

-- Display: Packet Header
cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: 1 Byte Unsigned Fixed Width Integer
  index, version = cboe_titaniumconsolidated_indices_cgif_v1_4_17.version.dissect(buffer, index, packet, parent)

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_titaniumconsolidated_indices_cgif_v1_4_17.length.dissect(buffer, index, packet, parent)

  -- Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, sending_time = cboe_titaniumconsolidated_indices_cgif_v1_4_17.sending_time.dissect(buffer, index, packet, parent)

  -- Number Of Messages: 1 Byte Unsigned Fixed Width Integer
  index, number_of_messages = cboe_titaniumconsolidated_indices_cgif_v1_4_17.number_of_messages.dissect(buffer, index, packet, parent)

  -- First Msg Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, first_msg_seq_num = cboe_titaniumconsolidated_indices_cgif_v1_4_17.first_msg_seq_num.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_sequence = first_msg_seq_num

  return index
end

-- Dissect: Packet Header
cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.fields.packet_header, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Cgif Udp Packet

cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet = {}

-- Verify required size of Udp packet
cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_header.size
end

-- Dissect Packet
cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Number Of Messages
  local number_of_messages = buffer(index - 5, 1):uint()

  -- Repeating: Message
  for message_index = 1, number_of_messages do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    index, message = cboe_titaniumconsolidated_indices_cgif_v1_4_17.message.dissect(buffer, index, packet, parent, message_length, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.init()
end

-- Dissector for Cboe TitaniumConsolidated Indices Cgif 1.4.17
function omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17, buffer(), omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.description, "("..buffer:len().." Bytes)")
  return cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet.fingerprint = function(buffer)
  if buffer:len() < 19 then
    return false
  end

  local template_id = buffer(18, 1):uint()

  -- Heartbeat Message
  if template_id == 0x10 then
    return true
  end

  -- Index Value Message
  if template_id == 0x16 then
    return true
  end

  -- Contributor Value Message
  if template_id == 0x17 then
    return true
  end

  -- Index Summary Message
  if template_id == 0x18 then
    return true
  end

  -- Index Value With Status Message
  if template_id == 0x19 then
    return true
  end

  -- Index Value With Session Message
  if template_id == 0x1B then
    return true
  end

  -- Index Definition Message
  if template_id == 0x1A then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe TitaniumConsolidated Indices Cgif 1.4.17 (Udp)
local function omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not cboe_titaniumconsolidated_indices_cgif_v1_4_17.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17
  omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe TitaniumConsolidated Indices Cgif 1.4.17
omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17:register_heuristic("udp", omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17_udp_heuristic)

-- Register Cboe TitaniumConsolidated Indices Cgif 1.4.17 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_titaniumconsolidated_indices_cgif_v1_4_17)
