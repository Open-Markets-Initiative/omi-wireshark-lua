-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Miax PearlEquities DepthOfMarket Mach 1.3.a Protocol
local omi_miax_pearlequities_depthofmarket_mach_v1_3_a = Proto("Omi.Miax.PearlEquities.DepthOfMarket.Mach.v1.3.a", "Miax PearlEquities DepthOfMarket Mach 1.3.a")

-- Protocol table
local miax_pearlequities_depthofmarket_mach_v1_3_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax PearlEquities DepthOfMarket Mach 1.3.a Fields
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.application_message = ProtoField.new("Application Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.applicationmessage", ftypes.STRING)
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.attributable_id = ProtoField.new("Attributable Id", "miax.pearlequities.depthofmarket.mach.v1.3.a.attributableid", ftypes.STRING, nil, nil, nil, "MPID of the firm if attributed as such. “RTAL” if attributed as such. Space-filled if no attribution specified on the order by firm.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.closing_time = ProtoField.new("Closing Time", "miax.pearlequities.depthofmarket.mach.v1.3.a.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 16:00:00")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.correction_number = ProtoField.new("Correction Number", "miax.pearlequities.depthofmarket.mach.v1.3.a.correctionnumber", ftypes.UINT8, nil, nil, nil, "Trade correction number. Set to zero for new trades. Increments by 1 for each subsequent correction.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.do_m_version = ProtoField.new("Do M Version", "miax.pearlequities.depthofmarket.mach.v1.3.a.domversion", ftypes.STRING, nil, nil, nil, "Eg: DoM1.0")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.lot_size = ProtoField.new("Lot Size", "miax.pearlequities.depthofmarket.mach.v1.3.a.lotsize", ftypes.UINT16, nil, nil, nil, "Round Lot size in shares.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.mach_packet_length = ProtoField.new("Mach Packet Length", "miax.pearlequities.depthofmarket.mach.v1.3.a.machpacketlength", ftypes.UINT16, nil, nil, nil, "Length of the packet. This includes the header and application data")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.mach_packet_type = ProtoField.new("Mach Packet Type", "miax.pearlequities.depthofmarket.mach.v1.3.a.machpackettype", ftypes.UINT8, nil, nil, nil, "Mach protocol packet type")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.market_state = ProtoField.new("Market State", "miax.pearlequities.depthofmarket.mach.v1.3.a.marketstate", ftypes.UINT8, nil, nil, nil, "Market State enum")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.message_type = ProtoField.new("Message Type", "miax.pearlequities.depthofmarket.mach.v1.3.a.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.modify_order_flags = ProtoField.new("Modify Order Flags", "miax.pearlequities.depthofmarket.mach.v1.3.a.modifyorderflags", ftypes.STRING)
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.nanoseconds = ProtoField.new("Nanoseconds", "miax.pearlequities.depthofmarket.mach.v1.3.a.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds part of the time that applies to this message.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.opening_time = ProtoField.new("Opening Time", "miax.pearlequities.depthofmarket.mach.v1.3.a.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 09:30:00")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.order_execution_flags = ProtoField.new("Order Execution Flags", "miax.pearlequities.depthofmarket.mach.v1.3.a.orderexecutionflags", ftypes.STRING)
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.order_id = ProtoField.new("Order Id", "miax.pearlequities.depthofmarket.mach.v1.3.a.orderid", ftypes.UINT64, nil, nil, nil, "Matching engine assigned Order ID.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.order_position = ProtoField.new("Order Position", "miax.pearlequities.depthofmarket.mach.v1.3.a.orderposition", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.order_side = ProtoField.new("Order Side", "miax.pearlequities.depthofmarket.mach.v1.3.a.orderside", ftypes.STRING, nil, nil, nil, "Side of order")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.price = ProtoField.new("Price", "miax.pearlequities.depthofmarket.mach.v1.3.a.price", ftypes.DOUBLE, nil, nil, nil, "Displayed price.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.primary_market_code = ProtoField.new("Primary Market Code", "miax.pearlequities.depthofmarket.mach.v1.3.a.primarymarketcode", ftypes.STRING, nil, nil, nil, "Primary Market Code Enum")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.reportable = ProtoField.new("Reportable", "miax.pearlequities.depthofmarket.mach.v1.3.a.reportable", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.reserved_1 = ProtoField.new("Reserved 1", "miax.pearlequities.depthofmarket.mach.v1.3.a.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.seconds_utc = ProtoField.new("Seconds", "miax.pearlequities.depthofmarket.mach.v1.3.a.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.seconds = ProtoField.new("Seconds", "miax.pearlequities.depthofmarket.mach.v1.3.a.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.sequence_number = ProtoField.new("Sequence Number", "miax.pearlequities.depthofmarket.mach.v1.3.a.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of this data packet")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.session_id = ProtoField.new("Session Id", "miax.pearlequities.depthofmarket.mach.v1.3.a.sessionid", ftypes.UINT8, nil, nil, nil, "Current trading session identifier.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.session_number = ProtoField.new("Session Number", "miax.pearlequities.depthofmarket.mach.v1.3.a.sessionnumber", ftypes.UINT8, nil, nil, nil, "The Session this packet was generated from")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.short_sale_restriction = ProtoField.new("Short Sale Restriction", "miax.pearlequities.depthofmarket.mach.v1.3.a.shortsalerestriction", ftypes.STRING, nil, nil, nil, "Current state of short sale restriction.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.size = ProtoField.new("Size", "miax.pearlequities.depthofmarket.mach.v1.3.a.size", ftypes.UINT32, nil, nil, nil, "Number of displayed shares of the order.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.spare = ProtoField.new("Spare", "miax.pearlequities.depthofmarket.mach.v1.3.a.spare", ftypes.UINT8, nil, nil, nil, "Reserved for future use")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.symbol_id = ProtoField.new("Symbol Id", "miax.pearlequities.depthofmarket.mach.v1.3.a.symbolid", ftypes.UINT32, nil, nil, nil, "Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.system_status = ProtoField.new("System Status", "miax.pearlequities.depthofmarket.mach.v1.3.a.systemstatus", ftypes.STRING)
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.test_security_indicator = ProtoField.new("Test Security Indicator", "miax.pearlequities.depthofmarket.mach.v1.3.a.testsecurityindicator", ftypes.STRING, nil, nil, nil, "'Y' – Yes, 'N' – No")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.ticker_symbol = ProtoField.new("Ticker Symbol", "miax.pearlequities.depthofmarket.mach.v1.3.a.tickersymbol", ftypes.STRING, nil, nil, nil, "Ticker symbol for the security in NASDAQ Integrated Platform format.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.trade_flags = ProtoField.new("Trade Flags", "miax.pearlequities.depthofmarket.mach.v1.3.a.tradeflags", ftypes.STRING)
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.trade_id = ProtoField.new("Trade Id", "miax.pearlequities.depthofmarket.mach.v1.3.a.tradeid", ftypes.UINT64, nil, nil, nil, "Unique ID assigned by the Matching Engine.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.trading_status = ProtoField.new("Trading Status", "miax.pearlequities.depthofmarket.mach.v1.3.a.tradingstatus", ftypes.UINT8, nil, nil, nil, "Trading Status enums")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.unused = ProtoField.new("Unused", "miax.pearlequities.depthofmarket.mach.v1.3.a.unused", ftypes.UINT8, nil, base.DEC, 0xFE, "Reserved for future use")

-- Miax PearlEquities DepthOfMarket Mach 1.3.a Framing
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.mach_message = ProtoField.new("Mach Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.machmessage", ftypes.STRING)
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.mach_packet_header = ProtoField.new("Mach Packet Header", "miax.pearlequities.depthofmarket.mach.v1.3.a.machpacketheader", ftypes.STRING, nil, nil, nil, "Mach packet header (12 bytes)")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.packet = ProtoField.new("Packet", "miax.pearlequities.depthofmarket.mach.v1.3.a.packet", ftypes.STRING)

-- Miax PearlEquities DepthOfMarket 1.3.a Application Messages
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.add_order_message = ProtoField.new("Add Order Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.addordermessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used when a displayed order is received and added to MIAX PEARL Equities book. It includes an Order ID that is unique to the order across the exchange and across trading days.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.delete_order_message = ProtoField.new("Delete Order Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.deleteordermessage", ftypes.STRING, nil, nil, nil, "This message format is used to indicate that a displayed order has been removed from the MIAX PEARL Equities book.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.modify_order_message = ProtoField.new("Modify Order Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.modifyordermessage", ftypes.STRING, nil, nil, nil, "This message format is used to publish price/size changes for an existing displayed order on MIAX PEARL Equities book.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.order_execution_message = ProtoField.new("Order Execution Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.orderexecutionmessage", ftypes.STRING, nil, nil, nil, "This message format is used when a displayed order on the book executes in whole or in part. The execution is identified by a unique Trade ID that is unique across the exchange for the trading day. Subsequent partial executions of the order would be published with the same Order ID but different Trade ID.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.security_trading_status_notification_message = ProtoField.new("Security Trading Status Notification Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.securitytradingstatusnotificationmessage", ftypes.STRING, nil, nil, nil, "This message is used to notify firms of changes to the trading status of a particular security.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.symbol_clear_message = ProtoField.new("Symbol Clear Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.symbolclearmessage", ftypes.STRING, nil, nil, nil, "This message format is used to indicate that the MIAX PEARL Equities book for a symbol has been cleared of all orders.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.symbol_update_message = ProtoField.new("Symbol Update Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.symbolupdatemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all security symbols traded on MIAX PEARL Equities for the current trading session. The Symbol ID sent in this message will be disseminated in Top of Market and Last Sale messages.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.system_state_message = ProtoField.new("System State Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.systemstatemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to notify firms of the state changes of the system. This is a notification that applies to all symbols on the feed. Firms can use notifications as triggers in their system to ensure electronic synchronization of systems.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.system_time_message = ProtoField.new("System Time Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.systemtimemessage", ftypes.STRING, nil, nil, nil, "This message is used to disseminate the “seconds” part of the timestamp that is applicable to all messages that are sent in the current second.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.tradecancelmessage", ftypes.STRING, nil, nil, nil, "This message format is used to publish cancellation of a trade which was previously published via an Order Execution Message or a Trade Message.")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.trade_message = ProtoField.new("Trade Message", "miax.pearlequities.depthofmarket.mach.v1.3.a.trademessage", ftypes.STRING, nil, nil, nil, "This message format is used to publish trade executions for orders not displayed on the book. Executions for orders routed and executed in another trading center and trade corrections are also published using this message.")

-- Miax PearlEquities DepthOfMarket 1.3.a Session Messages
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.end_of_session = ProtoField.new("End Of Session", "miax.pearlequities.depthofmarket.mach.v1.3.a.endofsession", ftypes.BYTES, nil, nil, nil, "Mach end of session")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.heartbeat = ProtoField.new("Heartbeat", "miax.pearlequities.depthofmarket.mach.v1.3.a.heartbeat", ftypes.BYTES, nil, nil, nil, "Mach heartbeat packet")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.start_of_session = ProtoField.new("Start Of Session", "miax.pearlequities.depthofmarket.mach.v1.3.a.startofsession", ftypes.BYTES, nil, nil, nil, "Mach Start of session")

-- Miax PearlEquities DepthOfMarket Mach 1.3.a Generated Fields
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.timestamp = ProtoField.new("Timestamp", "miax.pearlequities.depthofmarket.mach.v1.3.a.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_pearlequities_depthofmarket_mach_v1_3_a.experts.undecoded = ProtoExpert.new("miax.pearlequities.depthofmarket.mach.v1.3.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.experts.trailing_bytes = ProtoExpert.new("miax.pearlequities.depthofmarket.mach.v1.3.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.experts.mach_packet_length_too_small = ProtoExpert.new("miax.pearlequities.depthofmarket.mach.v1.3.a.machpacketlengthtoosmall", "Mach Packet Length too small to reach the end of its Mach Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax PearlEquities DepthOfMarket Mach 1.3.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax PearlEquities DepthOfMarket Mach 1.3.a Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false

-- Register Miax PearlEquities DepthOfMarket Mach 1.3.a Show Options
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_application_messages then
    show.application_messages = omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_headers then
    show.headers = omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_headers
  end
  if show.padding ~= omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_padding then
    show.padding = omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_padding
  end
  if show.structs ~= omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_structs then
    show.structs = omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.show_structs
  end
  if miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp_format ~= omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.timestamp_format then
    miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp_format = omi_miax_pearlequities_depthofmarket_mach_v1_3_a.prefs.timestamp_format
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
-- Protocol Conversation State
-----------------------------------------------------------------------

-- State, keyed by src/dst tuple
miax_pearlequities_depthofmarket_mach_v1_3_a.conversation = {}
miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.data = function(packet)
  local key = miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.key(packet)
  local data = miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.current = nil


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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Miax PearlEquities DepthOfMarket Mach 1.3.a Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Attributable Id: MPID of the firm if attributed as such. “RTAL” if attributed as such.
-- Space-filled if no attribution specified on the order by firm.

miax_pearlequities_depthofmarket_mach_v1_3_a.attributable_id = {}

-- Size: Attributable Id
miax_pearlequities_depthofmarket_mach_v1_3_a.attributable_id.size = 4

-- Display: Attributable Id
miax_pearlequities_depthofmarket_mach_v1_3_a.attributable_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Attributable Id: No Value"
  end

  return "Attributable Id: "..value
end

-- Dissect: Attributable Id
miax_pearlequities_depthofmarket_mach_v1_3_a.attributable_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.attributable_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.attributable_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Attributable Id: No Value"
  end

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.attributable_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Time: Expressed in HH:MM:SS format. Eg: 16:00:00

miax_pearlequities_depthofmarket_mach_v1_3_a.closing_time = {}

-- Size: Closing Time
miax_pearlequities_depthofmarket_mach_v1_3_a.closing_time.size = 8

-- Display: Closing Time
miax_pearlequities_depthofmarket_mach_v1_3_a.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_pearlequities_depthofmarket_mach_v1_3_a.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.closing_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.closing_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correction Number: Trade correction number. Set to zero for new trades. Increments by 1 for each
-- subsequent correction.

miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number = {}

-- Size: Correction Number
miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.size = 1

-- Parse: Correction Number
miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.parse = TvbRange.uint

-- Display: Correction Number
miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.display = function(value)
  return "Correction Number: "..value
end

-- Dissect: Correction Number
miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Do M Version: Eg: DoM1.0

miax_pearlequities_depthofmarket_mach_v1_3_a.do_m_version = {}

-- Size: Do M Version
miax_pearlequities_depthofmarket_mach_v1_3_a.do_m_version.size = 8

-- Display: Do M Version
miax_pearlequities_depthofmarket_mach_v1_3_a.do_m_version.display = function(value)
  return "Do M Version: "..value
end

-- Dissect: Do M Version
miax_pearlequities_depthofmarket_mach_v1_3_a.do_m_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.do_m_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.do_m_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.do_m_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size: Round Lot size in shares.

miax_pearlequities_depthofmarket_mach_v1_3_a.lot_size = {}

-- Size: Lot Size
miax_pearlequities_depthofmarket_mach_v1_3_a.lot_size.size = 2

-- Parse: Lot Size
miax_pearlequities_depthofmarket_mach_v1_3_a.lot_size.parse = TvbRange.le_uint

-- Display: Lot Size
miax_pearlequities_depthofmarket_mach_v1_3_a.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
miax_pearlequities_depthofmarket_mach_v1_3_a.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.lot_size.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.lot_size.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mach Packet Length: Length of the packet. This includes the header and application data

miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_length = {}

-- Size: Mach Packet Length
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_length.size = 2

-- Parse: Mach Packet Length
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_length.parse = TvbRange.le_uint

-- Display: Mach Packet Length
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_length.display = function(value)
  return "Mach Packet Length: "..value
end

-- Dissect: Mach Packet Length
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_length.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_length.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.mach_packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mach Packet Type: Mach protocol packet type

miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type = {}

-- Size: Mach Packet Type
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.size = 1

-- Parse: Mach Packet Type
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.parse = TvbRange.uint

-- Display: Mach Packet Type
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.labels = {
  [0] = "Mach Packet Type: Heartbeat (0)",
  [1] = "Mach Packet Type: Start Of Session (1)",
  [2] = "Mach Packet Type: End Of Session (2)",
  [3] = "Mach Packet Type: Application Message (3)",
}

miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.display = function(value)
  return miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.labels[value] or "Mach Packet Type: Unknown("..value..")"
end

-- Dissect: Mach Packet Type
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.mach_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market State: Market State enum

miax_pearlequities_depthofmarket_mach_v1_3_a.market_state = {}

-- Size: Market State
miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.size = 1

-- Parse: Market State
miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.parse = TvbRange.uint

-- Display: Market State
miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.labels = {
  [1] = "Market State: Pre Opening (1)",
  [2] = "Market State: Early Trading (2)",
  [3] = "Market State: Regular Trading (3)",
  [4] = "Market State: After Hours Trading (4)",
}

miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.display = function(value)
  return miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.labels[value] or "Market State: Unknown("..value..")"
end

-- Dissect: Market State
miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.market_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

miax_pearlequities_depthofmarket_mach_v1_3_a.message_type = {}

-- Size: Message Type
miax_pearlequities_depthofmarket_mach_v1_3_a.message_type.size = 1

-- Parse: Message Type
miax_pearlequities_depthofmarket_mach_v1_3_a.message_type.parse = TvbRange.uint

-- Display: Message Type
miax_pearlequities_depthofmarket_mach_v1_3_a.message_type.labels = {
  [49] = "Message Type: System Time Message (49)",
  [1] = "Message Type: Symbol Update Message (1)",
  [83] = "Message Type: System State Message (83)",
  [4] = "Message Type: Security Trading Status Notification Message (4)",
  [5] = "Message Type: Symbol Clear Message (5)",
  [20] = "Message Type: Add Order Message (20)",
  [21] = "Message Type: Modify Order Message (21)",
  [23] = "Message Type: Delete Order Message (23)",
  [24] = "Message Type: Order Execution Message (24)",
  [10] = "Message Type: Trade Message (10)",
  [11] = "Message Type: Trade Cancel Message (11)",
}

miax_pearlequities_depthofmarket_mach_v1_3_a.message_type.display = function(value)
  return miax_pearlequities_depthofmarket_mach_v1_3_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_pearlequities_depthofmarket_mach_v1_3_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.message_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.message_type.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanoseconds part of the time that applies to this message.

miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds = {}

-- Size: Nanoseconds
miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size = 4

-- Parse: Nanoseconds
miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Time: Expressed in HH:MM:SS format. Eg: 09:30:00

miax_pearlequities_depthofmarket_mach_v1_3_a.opening_time = {}

-- Size: Opening Time
miax_pearlequities_depthofmarket_mach_v1_3_a.opening_time.size = 8

-- Display: Opening Time
miax_pearlequities_depthofmarket_mach_v1_3_a.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_pearlequities_depthofmarket_mach_v1_3_a.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.opening_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.opening_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Matching engine assigned Order ID.

miax_pearlequities_depthofmarket_mach_v1_3_a.order_id = {}

-- Size: Order Id
miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.size = 8

-- Parse: Order Id
miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Side: Side of order

miax_pearlequities_depthofmarket_mach_v1_3_a.order_side = {}

-- Size: Order Side
miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.size = 1

-- Parse: Order Side
miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.parse = TvbRange.string

-- Display: Order Side
miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.labels = {
  ["B"] = "Order Side: Buy (B)",
  ["S"] = "Order Side: Sell (S)",
}

miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.display = function(value)
  return miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.labels[value] or "Order Side: Unknown("..value..")"
end

-- Dissect: Order Side
miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.order_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Displayed price.

miax_pearlequities_depthofmarket_mach_v1_3_a.price = {}

-- Size: Price
miax_pearlequities_depthofmarket_mach_v1_3_a.price.size = 8

-- Parse: Price
miax_pearlequities_depthofmarket_mach_v1_3_a.price.parse = TvbRange.le_uint64

-- Display: Price
miax_pearlequities_depthofmarket_mach_v1_3_a.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
miax_pearlequities_depthofmarket_mach_v1_3_a.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
miax_pearlequities_depthofmarket_mach_v1_3_a.price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.price.size
  local range = buffer(offset, length)
  local raw = miax_pearlequities_depthofmarket_mach_v1_3_a.price.parse(range)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.price.translate(raw)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Market Code: Primary Market Code Enum

miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code = {}

-- Size: Primary Market Code
miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.size = 1

-- Parse: Primary Market Code
miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.parse = TvbRange.string

-- Display: Primary Market Code
miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.labels = {
  ["A"] = "Primary Market Code: Nyse American (A)",
  ["B"] = "Primary Market Code: Nasdaq Bx (B)",
  ["C"] = "Primary Market Code: Nyse National (C)",
  ["H"] = "Primary Market Code: Miax Pearl Equities (H)",
  ["I"] = "Primary Market Code: Nasdaq Ise (I)",
  ["J"] = "Primary Market Code: Cboe Edga Exchange (J)",
  ["K"] = "Primary Market Code: Cboe Edgx Exchange (K)",
  ["L"] = "Primary Market Code: Long Term Stock Exchange (L)",
  ["M"] = "Primary Market Code: Nyse Chicago (M)",
  ["N"] = "Primary Market Code: New York Stock Exchange (N)",
  ["P"] = "Primary Market Code: Nyse Arca (P)",
  ["Q"] = "Primary Market Code: Nasdaq (Q)",
  ["U"] = "Primary Market Code: Members Exchange (U)",
  ["V"] = "Primary Market Code: Investors Exchange (V)",
  ["W"] = "Primary Market Code: Cboe Stock Exchange (W)",
  ["X"] = "Primary Market Code: Nasdaq Phlx (X)",
  ["Y"] = "Primary Market Code: Cboe Byx Exchange (Y)",
  ["Z"] = "Primary Market Code: Cboe Bzx Exchange (Z)",
}

miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.display = function(value)
  return miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.labels[value] or "Primary Market Code: Unknown("..value..")"
end

-- Dissect: Primary Market Code
miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.primary_market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use

miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1 = {}

-- Size: Reserved 1
miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1.size = 1

-- Parse: Reserved 1
miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1.parse(range):tohex(false, " ")
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds part of the time that applies to all messages that gets disseminated until this
-- message gets sent again.

miax_pearlequities_depthofmarket_mach_v1_3_a.seconds = {}

-- Size: Seconds
miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.size = 4

-- Parse: Seconds
miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.parse = TvbRange.le_uint

-- Store: Seconds
miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.current = nil

-- Generated: Seconds
miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.seconds
  if miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp_format == 3 then field = omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.seconds_utc end
  local seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(seconds)
end

-- Dissect: Seconds
miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.seconds
  if miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp_format == 3 then field = omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of this data packet

miax_pearlequities_depthofmarket_mach_v1_3_a.sequence_number = {}

-- Size: Sequence Number
miax_pearlequities_depthofmarket_mach_v1_3_a.sequence_number.size = 8

-- Parse: Sequence Number
miax_pearlequities_depthofmarket_mach_v1_3_a.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_pearlequities_depthofmarket_mach_v1_3_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_pearlequities_depthofmarket_mach_v1_3_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.sequence_number.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Current trading session identifier.

miax_pearlequities_depthofmarket_mach_v1_3_a.session_id = {}

-- Size: Session Id
miax_pearlequities_depthofmarket_mach_v1_3_a.session_id.size = 1

-- Parse: Session Id
miax_pearlequities_depthofmarket_mach_v1_3_a.session_id.parse = TvbRange.uint

-- Display: Session Id
miax_pearlequities_depthofmarket_mach_v1_3_a.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_pearlequities_depthofmarket_mach_v1_3_a.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.session_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.session_id.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Number: The Session this packet was generated from

miax_pearlequities_depthofmarket_mach_v1_3_a.session_number = {}

-- Size: Session Number
miax_pearlequities_depthofmarket_mach_v1_3_a.session_number.size = 1

-- Parse: Session Number
miax_pearlequities_depthofmarket_mach_v1_3_a.session_number.parse = TvbRange.uint

-- Display: Session Number
miax_pearlequities_depthofmarket_mach_v1_3_a.session_number.display = function(value)
  return "Session Number: "..value
end

-- Dissect: Session Number
miax_pearlequities_depthofmarket_mach_v1_3_a.session_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.session_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.session_number.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.session_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.session_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction: Current state of short sale restriction.

miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction = {}

-- Size: Short Sale Restriction
miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.size = 1

-- Parse: Short Sale Restriction
miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.parse = TvbRange.string

-- Display: Short Sale Restriction
miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.labels = {
  ["Y"] = "Short Sale Restriction: Ssr In Effect (Y)",
  ["N"] = "Short Sale Restriction: Ssr Not In Effect (N)",
}

miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.display = function(value)
  return miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.labels[value] or "Short Sale Restriction: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction
miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.short_sale_restriction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Number of displayed shares of the order.

miax_pearlequities_depthofmarket_mach_v1_3_a.size = {}

-- Size: Size
miax_pearlequities_depthofmarket_mach_v1_3_a.size.size = 4

-- Parse: Size
miax_pearlequities_depthofmarket_mach_v1_3_a.size.parse = TvbRange.le_uint

-- Display: Size
miax_pearlequities_depthofmarket_mach_v1_3_a.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
miax_pearlequities_depthofmarket_mach_v1_3_a.size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.size.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.size.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spare: Reserved for future use

miax_pearlequities_depthofmarket_mach_v1_3_a.spare = {}

-- Size: Spare
miax_pearlequities_depthofmarket_mach_v1_3_a.spare.size = 1

-- Parse: Spare
miax_pearlequities_depthofmarket_mach_v1_3_a.spare.parse = TvbRange.uint

-- Display: Spare
miax_pearlequities_depthofmarket_mach_v1_3_a.spare.display = function(value)
  return "Spare: "..value
end

-- Dissect: Spare
miax_pearlequities_depthofmarket_mach_v1_3_a.spare.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.spare.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.spare.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.spare.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.spare, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Id: Symbol ID mapped to a given symbol. It is assigned per trading session and is valid
-- for that session.

miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id = {}

-- Size: Symbol Id
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size = 4

-- Parse: Symbol Id
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.parse = TvbRange.le_uint

-- Display: Symbol Id
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.display = function(value)
  return "Symbol Id: "..value
end

-- Dissect: Symbol Id
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.symbol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Status

miax_pearlequities_depthofmarket_mach_v1_3_a.system_status = {}

-- Size: System Status
miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.size = 1

-- Parse: System Status
miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.parse = TvbRange.string

-- Display: System Status
miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["1"] = "System Status: Start Of Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.display = function(value)
  return miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.system_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Security Indicator: 'Y' – Yes, 'N' – No

miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator = {}

-- Size: Test Security Indicator
miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.size = 1

-- Parse: Test Security Indicator
miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.parse = TvbRange.string

-- Display: Test Security Indicator
miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.labels = {
  ["Y"] = "Test Security Indicator: Yes (Y)",
  ["N"] = "Test Security Indicator: No (N)",
}

miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.display = function(value)
  return miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.labels[value] or "Test Security Indicator: Unknown("..value..")"
end

-- Dissect: Test Security Indicator
miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.test_security_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ticker Symbol: Ticker symbol for the security in NASDAQ Integrated Platform format.

miax_pearlequities_depthofmarket_mach_v1_3_a.ticker_symbol = {}

-- Size: Ticker Symbol
miax_pearlequities_depthofmarket_mach_v1_3_a.ticker_symbol.size = 11

-- Display: Ticker Symbol
miax_pearlequities_depthofmarket_mach_v1_3_a.ticker_symbol.display = function(value)
  return "Ticker Symbol: "..value
end

-- Dissect: Ticker Symbol
miax_pearlequities_depthofmarket_mach_v1_3_a.ticker_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.ticker_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.ticker_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.ticker_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique ID assigned by the Matching Engine.

miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id = {}

-- Size: Trade Id
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.size = 8

-- Parse: Trade Id
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Trading Status enums

miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status = {}

-- Size: Trading Status
miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.size = 1

-- Parse: Trading Status
miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.parse = TvbRange.uint

-- Display: Trading Status
miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.labels = {
  [1] = "Trading Status: Pre Open (1)",
  [2] = "Trading Status: Trading (2)",
  [3] = "Trading Status: Halt (3)",
  [4] = "Trading Status: Operational Halt (4)",
  [5] = "Trading Status: Closed (5)",
}

miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.display = function(value)
  return miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp = {}

-- Translate: Timestamp
miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.display = function(nanoseconds, stored_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:le_uint()
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.translate(nanoseconds, stored_seconds)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.timestamp, range, value, display)

  miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.generated(stored_seconds, range, packet, parent)

  display = miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect = function(buffer, offset, packet, parent)
  if miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp_format ~= 0 then
    local stored_seconds = miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.current

    if stored_seconds ~= nil then
      return miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Miax PearlEquities DepthOfMarket Mach 1.3.a
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trade Cancel Message: This message format is used to publish cancellation of a trade which was
-- previously published via an Order Execution Message or a Trade Message.

miax_pearlequities_depthofmarket_mach_v1_3_a.trade_cancel_message = {}

-- Size: Trade Cancel Message
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_cancel_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.price.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.size.size

-- Display: Trade Cancel Message
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc6U
  index, price = miax_pearlequities_depthofmarket_mach_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearlequities_depthofmarket_mach_v1_3_a.size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.trade_cancel_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Flags

miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags = {}

-- Size: Trade Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.size = 1

-- Parse: Trade Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.parse = TvbRange.le_uint

-- Display: Trade Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Reportable flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Reportable"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.bits = function(range, value, packet, parent)

  -- Reportable: 1 Bit
  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.reportable, range, value)

  -- Unused: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.unused, range, value)
end

-- Dissect: Trade Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.size
  local range = buffer(offset, size)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.trade_flags, range, display)

  if show.structs then
    miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Message: This message format is used to publish trade executions for orders not displayed
-- on the book. Executions for orders routed and executed in another trading center and trade
-- corrections are also published using this message.

miax_pearlequities_depthofmarket_mach_v1_3_a.trade_message = {}

-- Size: Trade Message
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.price.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.size.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.size

-- Display: Trade Message
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_pearlequities_depthofmarket_mach_v1_3_a.correction_number.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc6U
  index, price = miax_pearlequities_depthofmarket_mach_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearlequities_depthofmarket_mach_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 2 fields
  index, trade_flags = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
miax_pearlequities_depthofmarket_mach_v1_3_a.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.trade_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Execution Flags

miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags = {}

-- Size: Order Execution Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.size = 1

-- Parse: Order Execution Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.parse = TvbRange.le_uint

-- Display: Order Execution Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Reportable flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Reportable"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Execution Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.bits = function(range, value, packet, parent)

  -- Reportable: 1 Bit
  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.reportable, range, value)

  -- Unused: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.unused, range, value)
end

-- Dissect: Order Execution Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.dissect = function(buffer, offset, packet, parent)
  local size = miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.size
  local range = buffer(offset, size)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.order_execution_flags, range, display)

  if show.structs then
    miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Execution Message: This message format is used when a displayed order on the book executes
-- in whole or in part. The execution is identified by a unique Trade ID that is unique across the
-- exchange for the trading day. Subsequent partial executions of the order would be published with
-- the same Order ID but different Trade ID.

miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_message = {}

-- Size: Order Execution Message
miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.price.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.size.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.size

-- Display: Order Execution Message
miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Message
miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc6U
  index, price = miax_pearlequities_depthofmarket_mach_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearlequities_depthofmarket_mach_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Order Execution Flags: Struct of 2 fields
  index, order_execution_flags = miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Message
miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.order_execution_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: This message format is used to indicate that a displayed order has been
-- removed from the MIAX PEARL Equities book.

miax_pearlequities_depthofmarket_mach_v1_3_a.delete_order_message = {}

-- Size: Delete Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.delete_order_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.size

-- Display: Delete Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.delete_order_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Flags

miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags = {}

-- Size: Modify Order Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.size = 1

-- Parse: Modify Order Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.parse = TvbRange.le_uint

-- Display: Modify Order Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Order Position flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Order Position"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Order Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.bits = function(range, value, packet, parent)

  -- Order Position: 1 Bit
  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.order_position, range, value)

  -- Unused: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.unused, range, value)
end

-- Dissect: Modify Order Flags
miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.size
  local range = buffer(offset, size)
  local value = miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.parse(range)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.modify_order_flags, range, display)

  if show.structs then
    miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Modify Order Message: This message format is used to publish price/size changes for an existing
-- displayed order on MIAX PEARL Equities book.

miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_message = {}

-- Size: Modify Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.price.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.size.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.size

-- Display: Modify Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc6U
  index, price = miax_pearlequities_depthofmarket_mach_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearlequities_depthofmarket_mach_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Modify Order Flags: Struct of 2 fields
  index, modify_order_flags = miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.modify_order_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: This is the message format that will be used when a displayed order is
-- received and added to MIAX PEARL Equities book. It includes an Order ID that is unique to the
-- order across the exchange and across trading days.

miax_pearlequities_depthofmarket_mach_v1_3_a.add_order_message = {}

-- Size: Add Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.add_order_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.price.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.size.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.attributable_id.size

-- Display: Add Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_pearlequities_depthofmarket_mach_v1_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Order Side: Alphanumeric
  index, order_side = miax_pearlequities_depthofmarket_mach_v1_3_a.order_side.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc6U
  index, price = miax_pearlequities_depthofmarket_mach_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearlequities_depthofmarket_mach_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Attributable Id: Alphanumeric
  index, attributable_id = miax_pearlequities_depthofmarket_mach_v1_3_a.attributable_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
miax_pearlequities_depthofmarket_mach_v1_3_a.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.add_order_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Clear Message: This message format is used to indicate that the MIAX PEARL Equities book
-- for a symbol has been cleared of all orders.

miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_clear_message = {}

-- Size: Symbol Clear Message
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_clear_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size

-- Display: Symbol Clear Message
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Clear Message
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Clear Message
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.symbol_clear_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Trading Status Notification Message: This message is used to notify firms of changes to
-- the trading status of a particular security.

miax_pearlequities_depthofmarket_mach_v1_3_a.security_trading_status_notification_message = {}

-- Size: Security Trading Status Notification Message
miax_pearlequities_depthofmarket_mach_v1_3_a.security_trading_status_notification_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.size

-- Display: Security Trading Status Notification Message
miax_pearlequities_depthofmarket_mach_v1_3_a.security_trading_status_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Trading Status Notification Message
miax_pearlequities_depthofmarket_mach_v1_3_a.security_trading_status_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.dissect(buffer, index, packet, parent)

  -- Trading Status: BinaryU
  index, trading_status = miax_pearlequities_depthofmarket_mach_v1_3_a.trading_status.dissect(buffer, index, packet, parent)

  -- Market State: BinaryU
  index, market_state = miax_pearlequities_depthofmarket_mach_v1_3_a.market_state.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction: Alphanumeric
  index, short_sale_restriction = miax_pearlequities_depthofmarket_mach_v1_3_a.short_sale_restriction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Trading Status Notification Message
miax_pearlequities_depthofmarket_mach_v1_3_a.security_trading_status_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.security_trading_status_notification_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.security_trading_status_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.security_trading_status_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.security_trading_status_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System State Message: This is the message format that will be used to notify firms of the state
-- changes of the system. This is a notification that applies to all symbols on the feed. Firms can
-- use notifications as triggers in their system to ensure electronic synchronization of systems.

miax_pearlequities_depthofmarket_mach_v1_3_a.system_state_message = {}

-- Size: System State Message
miax_pearlequities_depthofmarket_mach_v1_3_a.system_state_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.do_m_version.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.session_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.size

-- Display: System State Message
miax_pearlequities_depthofmarket_mach_v1_3_a.system_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Message
miax_pearlequities_depthofmarket_mach_v1_3_a.system_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Do M Version: Alphanumeric
  index, do_m_version = miax_pearlequities_depthofmarket_mach_v1_3_a.do_m_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_pearlequities_depthofmarket_mach_v1_3_a.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_pearlequities_depthofmarket_mach_v1_3_a.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Message
miax_pearlequities_depthofmarket_mach_v1_3_a.system_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.system_state_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.system_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.system_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.system_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Update Message: This is the message format that will be used to disseminate all security
-- symbols traded on MIAX PEARL Equities for the current trading session. The Symbol ID sent in this
-- message will be disseminated in Top of Market and Last Sale messages.

miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_update_message = {}

-- Size: Symbol Update Message
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_update_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.ticker_symbol.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.spare.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.lot_size.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.opening_time.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.closing_time.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.size

-- Display: Symbol Update Message
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Update Message
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_depthofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_id.dissect(buffer, index, packet, parent)

  -- Ticker Symbol: Alphanumeric
  index, ticker_symbol = miax_pearlequities_depthofmarket_mach_v1_3_a.ticker_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: BinaryU
  if show.padding then
    index, reserved_1 = miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearlequities_depthofmarket_mach_v1_3_a.reserved_1.size
  end

  -- Test Security Indicator: Alphanumeric
  index, test_security_indicator = miax_pearlequities_depthofmarket_mach_v1_3_a.test_security_indicator.dissect(buffer, index, packet, parent)

  -- Spare: BinaryU
  index, spare = miax_pearlequities_depthofmarket_mach_v1_3_a.spare.dissect(buffer, index, packet, parent)

  -- Lot Size: BinaryU
  index, lot_size = miax_pearlequities_depthofmarket_mach_v1_3_a.lot_size.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_pearlequities_depthofmarket_mach_v1_3_a.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_pearlequities_depthofmarket_mach_v1_3_a.closing_time.dissect(buffer, index, packet, parent)

  -- Primary Market Code: Alphanumeric
  index, primary_market_code = miax_pearlequities_depthofmarket_mach_v1_3_a.primary_market_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Update Message
miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.symbol_update_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Time Message: This message is used to disseminate the “seconds” part of the timestamp that
-- is applicable to all messages that are sent in the current second.

miax_pearlequities_depthofmarket_mach_v1_3_a.system_time_message = {}

-- Size: System Time Message
miax_pearlequities_depthofmarket_mach_v1_3_a.system_time_message.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.size

-- Display: System Time Message
miax_pearlequities_depthofmarket_mach_v1_3_a.system_time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Time Message
miax_pearlequities_depthofmarket_mach_v1_3_a.system_time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: SecTime
  index, seconds = miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.current = seconds

  if not packet.visited then
    miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: System Time Message
miax_pearlequities_depthofmarket_mach_v1_3_a.system_time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.system_time_message, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.system_time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.system_time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.system_time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Data: Branch

miax_pearlequities_depthofmarket_mach_v1_3_a.data = {}

-- Dispatch: Data
miax_pearlequities_depthofmarket_mach_v1_3_a.data.dispatch = {
  [49] = miax_pearlequities_depthofmarket_mach_v1_3_a.system_time_message.dissect,
  [1] = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_update_message.dissect,
  [83] = miax_pearlequities_depthofmarket_mach_v1_3_a.system_state_message.dissect,
  [4] = miax_pearlequities_depthofmarket_mach_v1_3_a.security_trading_status_notification_message.dissect,
  [5] = miax_pearlequities_depthofmarket_mach_v1_3_a.symbol_clear_message.dissect,
  [20] = miax_pearlequities_depthofmarket_mach_v1_3_a.add_order_message.dissect,
  [21] = miax_pearlequities_depthofmarket_mach_v1_3_a.modify_order_message.dissect,
  [23] = miax_pearlequities_depthofmarket_mach_v1_3_a.delete_order_message.dissect,
  [24] = miax_pearlequities_depthofmarket_mach_v1_3_a.order_execution_message.dissect,
  [10] = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_message.dissect,
  [11] = miax_pearlequities_depthofmarket_mach_v1_3_a.trade_cancel_message.dissect,
}

-- Dissect: Data
miax_pearlequities_depthofmarket_mach_v1_3_a.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_pearlequities_depthofmarket_mach_v1_3_a.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Application Message

miax_pearlequities_depthofmarket_mach_v1_3_a.application_message = {}

-- Read runtime size of: Application Message
miax_pearlequities_depthofmarket_mach_v1_3_a.application_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Mach Packet Length
  local mach_packet_length = buffer(offset - 4, 2):le_uint()

  return mach_packet_length - 12
end

-- Display: Application Message
miax_pearlequities_depthofmarket_mach_v1_3_a.application_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Message
miax_pearlequities_depthofmarket_mach_v1_3_a.application_message.fields = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, message_type = miax_pearlequities_depthofmarket_mach_v1_3_a.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 11 branches
  index = miax_pearlequities_depthofmarket_mach_v1_3_a.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Application Message
miax_pearlequities_depthofmarket_mach_v1_3_a.application_message.dissect = function(buffer, offset, packet, parent, size_of_application_message)
  local size_of_application_message = miax_pearlequities_depthofmarket_mach_v1_3_a.application_message.size(buffer, offset)
  local index = offset + size_of_application_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.application_message, buffer(offset, 0))
    local current = miax_pearlequities_depthofmarket_mach_v1_3_a.application_message.fields(buffer, offset, packet, parent, size_of_application_message)
    tree.set_len(parent, size_of_application_message)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.application_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_pearlequities_depthofmarket_mach_v1_3_a.application_message.fields(buffer, offset, packet, parent, size_of_application_message)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mach end of session

miax_pearlequities_depthofmarket_mach_v1_3_a.end_of_session = {}

-- Display: End Of Session
miax_pearlequities_depthofmarket_mach_v1_3_a.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_pearlequities_depthofmarket_mach_v1_3_a.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Session: Mach Start of session

miax_pearlequities_depthofmarket_mach_v1_3_a.start_of_session = {}

-- Display: Start Of Session
miax_pearlequities_depthofmarket_mach_v1_3_a.start_of_session.display = function(packet, parent, length)
  return "Start Of Session"
end


-- Dissect: Start Of Session
miax_pearlequities_depthofmarket_mach_v1_3_a.start_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.start_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mach heartbeat packet

miax_pearlequities_depthofmarket_mach_v1_3_a.heartbeat = {}

-- Display: Heartbeat
miax_pearlequities_depthofmarket_mach_v1_3_a.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
miax_pearlequities_depthofmarket_mach_v1_3_a.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearlequities_depthofmarket_mach_v1_3_a.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Payload: Branch

miax_pearlequities_depthofmarket_mach_v1_3_a.payload = {}

-- Dispatch: Payload
miax_pearlequities_depthofmarket_mach_v1_3_a.payload.dispatch = {
  [0] = miax_pearlequities_depthofmarket_mach_v1_3_a.heartbeat.dissect,
  [1] = miax_pearlequities_depthofmarket_mach_v1_3_a.start_of_session.dissect,
  [2] = miax_pearlequities_depthofmarket_mach_v1_3_a.end_of_session.dissect,
  [3] = miax_pearlequities_depthofmarket_mach_v1_3_a.application_message.dissect,
}

-- Dissect: Payload
miax_pearlequities_depthofmarket_mach_v1_3_a.payload.dissect = function(buffer, offset, packet, parent, mach_packet_type)
  local dissect = miax_pearlequities_depthofmarket_mach_v1_3_a.payload.dispatch[mach_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Mach Packet Header: Mach packet header (12 bytes)

miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_header = {}

-- Size: Mach Packet Header
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_header.size =
  miax_pearlequities_depthofmarket_mach_v1_3_a.sequence_number.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_length.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.size + 
  miax_pearlequities_depthofmarket_mach_v1_3_a.session_number.size

-- Display: Mach Packet Header
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Packet Header
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_pearlequities_depthofmarket_mach_v1_3_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Mach Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, mach_packet_length = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_length.dissect(buffer, index, packet, parent)

  -- Mach Packet Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, mach_packet_type = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_type.dissect(buffer, index, packet, parent)

  -- Session Number: 1 Byte Unsigned Fixed Width Integer
  index, session_number = miax_pearlequities_depthofmarket_mach_v1_3_a.session_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mach Packet Header
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.mach_packet_header, buffer(offset, 0))
    local index = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mach Message

miax_pearlequities_depthofmarket_mach_v1_3_a.mach_message = {}

-- Display: Mach Message
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Message
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_message.fields = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset

  -- Mach Packet Header: Struct of 4 fields
  index, mach_packet_header = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Mach Packet Type
  local mach_packet_type = buffer(index - 2, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = miax_pearlequities_depthofmarket_mach_v1_3_a.payload.dissect(buffer, index, packet, parent, mach_packet_type)

  return index
end

-- Dissect: Mach Message
miax_pearlequities_depthofmarket_mach_v1_3_a.mach_message.dissect = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset + size_of_mach_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.fields.mach_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_pearlequities_depthofmarket_mach_v1_3_a.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearlequities_depthofmarket_mach_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end
    tree.set_len(parent, size_of_mach_message)
    local display = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_pearlequities_depthofmarket_mach_v1_3_a.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearlequities_depthofmarket_mach_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet

miax_pearlequities_depthofmarket_mach_v1_3_a.packet = {}

-- Verify required size of Udp packet
miax_pearlequities_depthofmarket_mach_v1_3_a.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_pearlequities_depthofmarket_mach_v1_3_a.mach_packet_header.size
end

-- Dissect Packet
miax_pearlequities_depthofmarket_mach_v1_3_a.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.current = data.seconds.frames[packet.number]
  miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.current = data

  local index = 0

  -- Dependency for Mach Message
  local end_of_payload = buffer:len()

  -- Mach Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 8 + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_miax_pearlequities_depthofmarket_mach_v1_3_a.experts.undecoded, "Mach Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Mach Packet Length
    local mach_packet_length = buffer(index + 8, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if mach_packet_length < 12 then
      parent:add_proto_expert_info(omi_miax_pearlequities_depthofmarket_mach_v1_3_a.experts.mach_packet_length_too_small, "Mach Message of "..mach_packet_length.." bytes ends inside its Mach Packet Header")
      break
    end

    -- Runtime Size Of: Mach Message
    index, mach_message = miax_pearlequities_depthofmarket_mach_v1_3_a.mach_message.dissect(buffer, index, packet, parent, mach_packet_length)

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
function omi_miax_pearlequities_depthofmarket_mach_v1_3_a.init()
  miax_pearlequities_depthofmarket_mach_v1_3_a.seconds.current = nil
  miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.current = nil
  miax_pearlequities_depthofmarket_mach_v1_3_a.conversation.flows = {}
end

-- Dissector for Miax PearlEquities DepthOfMarket Mach 1.3.a
function omi_miax_pearlequities_depthofmarket_mach_v1_3_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_pearlequities_depthofmarket_mach_v1_3_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_pearlequities_depthofmarket_mach_v1_3_a, buffer(), omi_miax_pearlequities_depthofmarket_mach_v1_3_a.description, "("..buffer:len().." Bytes)")
  return miax_pearlequities_depthofmarket_mach_v1_3_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
miax_pearlequities_depthofmarket_mach_v1_3_a.packet.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local mach_packet_type = buffer(10, 1):uint()

  -- Heartbeat
  if mach_packet_type == 0 then
    return true
  end

  -- Start Of Session
  if mach_packet_type == 1 then
    return true
  end

  -- End Of Session
  if mach_packet_type == 2 then
    return true
  end

  -- Application Message
  if mach_packet_type == 3 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax PearlEquities DepthOfMarket Mach 1.3.a (Udp)
local function omi_miax_pearlequities_depthofmarket_mach_v1_3_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_pearlequities_depthofmarket_mach_v1_3_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not miax_pearlequities_depthofmarket_mach_v1_3_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_pearlequities_depthofmarket_mach_v1_3_a
  omi_miax_pearlequities_depthofmarket_mach_v1_3_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax PearlEquities DepthOfMarket Mach 1.3.a
omi_miax_pearlequities_depthofmarket_mach_v1_3_a:register_heuristic("udp", omi_miax_pearlequities_depthofmarket_mach_v1_3_a_udp_heuristic)

-- Register Miax PearlEquities DepthOfMarket Mach 1.3.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_miax_pearlequities_depthofmarket_mach_v1_3_a)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.3.a
--   Date: Thursday, November 5, 2020
--   Specification: MIAX_PEARL_Equities_DoM_Feed_v1.3a.pdf
--   Specification: MIAX PEARL Equities MACH Protocol v1_2d.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Protocol Compiler technologies used to produce this file are
-- the subject of patents owned by Scaled Sources LLC.  Those patent
-- rights are retained and are not transferred by this contribution:
--   https://patents.google.com/patent/US12101388B2/en
--   https://patents.google.com/patent/US20240419416A1/en
--   https://patents.google.com/patent/US20260368281A1/en
--
-----------------------------------------------------------------------
