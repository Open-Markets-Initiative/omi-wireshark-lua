-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4 Protocol
local omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4 = Proto("Omi.Lseg.TradeEcho.Level2IncrementalRecovery.Gtp.v24.4", "Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4")

-- Protocol table
local lseg_tradeecho_level2incrementalrecovery_gtp_v24_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4 Fields
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.allowed_book_types = ProtoField.new("Allowed Book Types", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.allowedbooktypes", ftypes.STRING, nil, nil, nil, "Allowed Book Type Flags")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.average_daily_turnover = ProtoField.new("Average Daily Turnover", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.averagedailyturnover", ftypes.DOUBLE, nil, nil, nil, "Average Daily Turnover as reported by the Source Venue.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.count = ProtoField.new("Count", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.count", ftypes.UINT32, nil, nil, nil, "Number of messages to follow, not including any Replay and Recovery Complete messages. This will be zero if Status is not 'A'.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.currency = ProtoField.new("Currency", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.currency", ftypes.STRING, nil, nil, nil, "Currency Code as per ISO 4217.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.dynamic_circuit_breaker_tolerances = ProtoField.new("Dynamic Circuit Breaker Tolerances", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.dynamiccircuitbreakertolerances", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.event_code = ProtoField.new("Event Code", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.eventcode", ftypes.STRING, nil, nil, nil, "Session transition event.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.group_id = ProtoField.new("Group Id", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.groupid", ftypes.STRING, nil, nil, nil, "Group/Segment ID if Request Level is 1. Blank if not.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.instrument = ProtoField.new("Instrument", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.instrument", ftypes.UINT64, nil, nil, nil, "GTP Instrument identifier if Request Level is 0. Blank if not.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.isin = ProtoField.new("Isin", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.isin", ftypes.STRING, nil, nil, nil, "ISIN Code of an instrument.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.length = ProtoField.new("Length", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.length", ftypes.UINT16, nil, nil, nil, "Length of the message block including the header and all payload messages")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.login_status = ProtoField.new("Login Status", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.loginstatus", ftypes.STRING, nil, nil, nil, "Status of the login request.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.market_data_group = ProtoField.new("Market Data Group", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.marketdatagroup", ftypes.STRING, nil, nil, nil, "Identity of the market data group the payload messages relate to")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message_count = ProtoField.new("Message Count", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.messagecount", ftypes.UINT8, nil, nil, nil, "Number of payload messages that will follow the header")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message_length = ProtoField.new("Message Length", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.messagelength", ftypes.UINT16, nil, nil, nil, "Length of message including this field")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message_type = ProtoField.new("Message Type", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.new_end_time = ProtoField.new("New End Time", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.newendtime", ftypes.STRING, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.off_book = ProtoField.new("Off Book", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.offbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "SI Quote Book")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.order_book_type = ProtoField.new("Order Book Type", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.orderbooktype", ftypes.UINT8)
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.order_id = ProtoField.new("Order Id", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.orderid", ftypes.UINT64, nil, nil, nil, "Unique identifier of the order.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.order_type = ProtoField.new("Order Type", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.ordertype", ftypes.UINT8, nil, nil, nil, "Order Book Type")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.participant = ProtoField.new("Participant", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.participant", ftypes.STRING, nil, nil, nil, "Identity of trading participant that submitted the order")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.price = ProtoField.new("Price", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.price", ftypes.DOUBLE, nil, nil, nil, "Limit price of the order. Implied price if instrument trades in yield.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.price_band_tolerances = ProtoField.new("Price Band Tolerances", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.pricebandtolerances", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.recovery_status = ProtoField.new("Recovery Status", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.recoverystatus", ftypes.STRING, nil, nil, nil, "Status of the recovery request.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.recovery_type = ProtoField.new("Recovery Type", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.recoverytype", ftypes.UINT8, nil, nil, nil, "The type of messages to be replayed.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.request_id = ProtoField.new("Request Id", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.requestid", ftypes.UINT32, nil, nil, nil, "The value set in this will be echoed back in the corresponding Recovery Response and Recovery Complete. The system will not validate uniqueness of the set value.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.request_level = ProtoField.new("Request Level", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.requestlevel", ftypes.UINT8, nil, nil, nil, "Defines the level of the request.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.request_order_book_type = ProtoField.new("Request Order Book Type", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.requestorderbooktype", ftypes.UINT8, nil, nil, nil, "Only considered if the Request Level is 0. If specified, only data related to the specified order book type is provided. If not specified, data for all available book types for the instrument are provided. For Recovery Type = 3 (Statistics) this has to be set to '0' = All.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_1 = ProtoField.new("Reserved 1", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_10 = ProtoField.new("Reserved 10", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.reserved10", ftypes.BYTES, nil, nil, nil, "Reserved field.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_11 = ProtoField.new("Reserved 11", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.reserved11", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_12 = ProtoField.new("Reserved 12", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.reserved12", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_4 = ProtoField.new("Reserved 4", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_8 = ProtoField.new("Reserved 8", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.segment = ProtoField.new("Segment", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.segment", ftypes.STRING, nil, nil, nil, "Segment the instrument is assigned to.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.sequence_number = ProtoField.new("Sequence Number", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.sequencenumber", ftypes.UINT32, nil, nil, nil, "Only valid if Recovery Type = 2 (Trades). If specified, the trades reported with an equal or higher sequence number will be sent.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.session_change_reason = ProtoField.new("Session Change Reason", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.sessionchangereason", ftypes.UINT8)
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.si_quote_book = ProtoField.new("Si Quote Book", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.siquotebook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.side = ProtoField.new("Side", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.side", ftypes.STRING)
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.size = ProtoField.new("Size", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.size", ftypes.DOUBLE, nil, nil, nil, "Displayed Size of the order.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.source_venue = ProtoField.new("Source Venue", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.sourcevenue", ftypes.UINT16, nil, nil, nil, "Venue from which market data is received for the instrument.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.static_circuit_breaker_tolerances = ProtoField.new("Static Circuit Breaker Tolerances", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.staticcircuitbreakertolerances", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.tcp_unit = ProtoField.new("Tcp Unit", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.tcpunit", ftypes.STRING, nil, nil, nil, "One unit on the tcp stream: the unit header and its payload messages")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.third_reserved_8 = ProtoField.new("Third Reserved 8", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.thirdreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.tick_id = ProtoField.new("Tick Id", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.tickid", ftypes.STRING, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.timestamp_utc = ProtoField.new("Timestamp", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.timestamp = ProtoField.new("Timestamp", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.trading_status = ProtoField.new("Trading Status", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.tradingstatus", ftypes.STRING, nil, nil, nil, "Current Trading status of the Instrument. Populated only when the message is sent at the end of individual order book snapshots during a trading session.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.unused_1 = ProtoField.new("Unused 1", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.unused1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Unused")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.unused_5 = ProtoField.new("Unused 5", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.unused5", ftypes.UINT8, nil, base.DEC, 0xF8, "Unused")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.username = ProtoField.new("Username", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.username", ftypes.STRING, nil, nil, nil, "CompID assigned to the client.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.venue_instrument_id = ProtoField.new("Venue Instrument Id", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.venueinstrumentid", ftypes.STRING, nil, nil, nil, "Instrument identifier used by the source venue.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.venue_of_publication = ProtoField.new("Venue Of Publication", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.venueofpublication", ftypes.STRING, nil, nil, nil, "Identification of the regulatory regime under which the transaction was published. The value sent by the source venue is passed on.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.yield = ProtoField.new("Yield", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.yield", ftypes.DOUBLE, nil, nil, nil, "Yield, if the instrument trades in yield.")

-- Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4 Framing
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message = ProtoField.new("Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.message", ftypes.STRING, nil, nil, nil, "Gtp Tcp Message")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message_header = ProtoField.new("Message Header", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.messageheader", ftypes.STRING, nil, nil, nil, "Gtp Tcp Message Header")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.packet = ProtoField.new("Packet", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.packet", ftypes.STRING, nil, nil, nil, "Gtp Tcp Packet")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.unit_header = ProtoField.new("Unit Header", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.unitheader", ftypes.STRING, nil, nil, nil, "Gtp Tcp Unit Header")

-- Lseg TradeEcho Level2IncrementalRecovery 24.4 Application Messages
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.instrument_directory_message = ProtoField.new("Instrument Directory Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.instrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "Used to disseminate a common and limited set of data for all configured instrument types (except strategy instruments) on the real time channels")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.instrument_status_message = ProtoField.new("Instrument Status Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.instrumentstatusmessage", ftypes.STRING, nil, nil, nil, "A specific instrument be subject to individual status change")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.login_request_message = ProtoField.new("Login Request Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.loginrequestmessage", ftypes.STRING, nil, nil, nil, "Used by the client to log in to the replay or recovery channel.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.login_response_message = ProtoField.new("Login Response Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.loginresponsemessage", ftypes.STRING, nil, nil, nil, "Used by the server to accept or reject a login request to the replay or recovery channel.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.order_book_clear_message = ProtoField.new("Order Book Clear Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.orderbookclearmessage", ftypes.STRING, nil, nil, nil, "Sent to instruct recipients to remove all orders from the order book for the specified instrument")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.recovery_request_message = ProtoField.new("Recovery Request Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.recoveryrequestmessage", ftypes.STRING, nil, nil, nil, "Used by the client to request data on the recovery channel.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.recovery_response_message = ProtoField.new("Recovery Response Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.recoveryresponsemessage", ftypes.STRING, nil, nil, nil, "Used by the server to respond to a snapshot request on the recovery channel.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.replay_and_recovery_complete_message = ProtoField.new("Replay And Recovery Complete Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.replayandrecoverycompletemessage", ftypes.STRING, nil, nil, nil, "Used by the server to indicate the successful completion of servicing a message replay or a recovery request.")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.system_event_message = ProtoField.new("System Event Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.systemeventmessage", ftypes.STRING, nil, nil, nil, "Session transition is advertised via one system event message for all instruments allocated to the same multicast channel")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.systematic_internaliser_quotes_message = ProtoField.new("Systematic Internaliser Quotes Message", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.systematicinternaliserquotesmessage", ftypes.STRING, nil, nil, nil, "Publishing systematic internaliser quotes")

-- Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4 Generated Fields
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message_index = ProtoField.new("Message Index", "lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.undecoded = ProtoExpert.new("lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.trailing_bytes = ProtoExpert.new("lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.length_too_small = ProtoExpert.new("lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.lengthtoosmall", "Length too small to reach the end of its Unit Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.message_length_too_small = ProtoExpert.new("lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.uncounted = ProtoExpert.new("lseg.tradeecho.level2incrementalrecovery.gtp.v24.4.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4 Show Options
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_application_messages then
    show.application_messages = omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_application_messages
  end
  if show.headers ~= omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_headers then
    show.headers = omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_headers
  end
  if show.padding ~= omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_padding then
    show.padding = omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_padding
  end
  if show.structs ~= omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_structs then
    show.structs = omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_structs
  end
  if show.indexes ~= omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_indexes then
    show.indexes = omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.show_indexes
  end
  if lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp_format ~= omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.timestamp_format then
    lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp_format = omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.prefs.timestamp_format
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

-- an integer whose top bit is its sign and the rest its magnitude
sign_magnitude = function(range, little)
  if range:len() > 4 then
    local bits = little and range:le_uint64() or range:uint64()
    local high = bits:higher()
    local top = ({ 0x80, 0x8000, 0x800000, 0x80000000 })[range:len() - 4]
    local magnitude = Int64.new(bits:lower(), high % top)
    if high >= top then
      return -magnitude
    end
    return magnitude
  end

  local bits = little and range:le_uint() or range:uint()
  local top = ({ 0x80, 0x8000, 0x800000, 0x80000000 })[range:len()]
  if bits >= top then
    return -(bits - top)
  end
  return bits
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Average Daily Turnover: Average Daily Turnover as reported by the Source Venue.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.average_daily_turnover = {}

-- Size: Average Daily Turnover
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.average_daily_turnover.size = 8

-- Display: Average Daily Turnover
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.average_daily_turnover.display = function(value)
  return "Average Daily Turnover: "..value
end

-- Translate: Average Daily Turnover
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.average_daily_turnover.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Average Daily Turnover
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.average_daily_turnover.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.average_daily_turnover.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.average_daily_turnover.translate(raw)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.average_daily_turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.average_daily_turnover, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count: Number of messages to follow, not including any Replay and Recovery Complete messages.
-- This will be zero if Status is not 'A'.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.count = {}

-- Size: Count
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.count.size = 4

-- Parse: Count
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.count.parse = TvbRange.le_uint

-- Display: Count
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.count.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.count.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Currency Code as per ISO 4217.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.currency = {}

-- Size: Currency
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.currency.size = 3

-- Display: Currency
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Currency: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dynamic Circuit Breaker Tolerances: Not Applicable to TRADEcho

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dynamic_circuit_breaker_tolerances = {}

-- Size: Dynamic Circuit Breaker Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dynamic_circuit_breaker_tolerances.size = 8

-- Display: Dynamic Circuit Breaker Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dynamic_circuit_breaker_tolerances.display = function(value)
  return "Dynamic Circuit Breaker Tolerances: "..value
end

-- Translate: Dynamic Circuit Breaker Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dynamic_circuit_breaker_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Dynamic Circuit Breaker Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dynamic_circuit_breaker_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dynamic_circuit_breaker_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dynamic_circuit_breaker_tolerances.translate(raw)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dynamic_circuit_breaker_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.dynamic_circuit_breaker_tolerances, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Session transition event.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.event_code = {}

-- Size: Event Code
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.event_code.size = 1

-- Display: Event Code
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.event_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Event Code: No Value"
  end

  if value == "T" then
    return "Event Code: Start Of Open (T)"
  end
  if value == "P" then
    return "Event Code: Start Of Pre Close (P)"
  end

  return "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.event_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.event_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.event_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Event Code: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Group Id: Group/Segment ID if Request Level is 1. Blank if not.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.group_id = {}

-- Size: Group Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.group_id.size = 6

-- Display: Group Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.group_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Group Id: No Value"
  end

  return "Group Id: "..value
end

-- Dissect: Group Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.group_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.group_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.group_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Group Id: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.group_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument: GTP Instrument identifier if Request Level is 0. Blank if not.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument = {}

-- Size: Instrument
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.size = 8

-- Parse: Instrument
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.parse = TvbRange.le_uint64

-- Display: Instrument
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN Code of an instrument.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.isin = {}

-- Size: Isin
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.isin.size = 12

-- Display: Isin
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin: No Value"
  end

  return "Isin: "..value
end

-- Dissect: Isin
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.isin.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.isin.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Isin: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of the message block including the header and all payload messages

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.length = {}

-- Size: Length
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.length.size = 2

-- Parse: Length
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.length.parse = TvbRange.le_uint

-- Display: Length
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.length.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.length.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Status: Status of the login request.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_status = {}

-- Size: Login Status
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_status.size = 1

-- Display: Login Status
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Login Status: No Value"
  end

  if value == "A" then
    return "Login Status: Login Accepted (A)"
  end
  if value == "a" then
    return "Login Status: Comp Id Inactive Suspended (a)"
  end
  if value == "b" then
    return "Login Status: Login Limit Reached (b)"
  end
  if value == "c" then
    return "Login Status: Service Unavailable (c)"
  end
  if value == "d" then
    return "Login Status: Maximum Connections Limit Reached (d)"
  end
  if value == "e" then
    return "Login Status: Failed Other (e)"
  end
  if value == "f" then
    return "Login Status: Invalid Comp Id Or Ip Address (f)"
  end

  return "Login Status: Unknown("..value..")"
end

-- Dissect: Login Status
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Login Status: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.login_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Data Group: Identity of the market data group the payload messages relate to

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.market_data_group = {}

-- Size: Market Data Group
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.market_data_group.size = 1

-- Parse: Market Data Group
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.market_data_group.parse = TvbRange.string

-- Display: Market Data Group
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.market_data_group.display = function(value)
  return "Market Data Group: "..value
end

-- Dissect: Market Data Group
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.market_data_group.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.market_data_group.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.market_data_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of payload messages that will follow the header

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_count = {}

-- Size: Message Count
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_count.size = 1

-- Parse: Message Count
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_count.parse = TvbRange.uint

-- Display: Message Count
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_count.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_count.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of message including this field

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_length = {}

-- Size: Message Length
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_length.size = 2

-- Parse: Message Length
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_length.parse = TvbRange.le_uint

-- Display: Message Length
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_length.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_length.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_type = {}

-- Size: Message Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_type.size = 1

-- Parse: Message Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_type.parse = TvbRange.uint

-- Display: Message Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_type.display = function(value)
  if value == 0x01 then
    return "Message Type: Login Request Message (0x01)"
  end
  if value == 0x81 then
    return "Message Type: Recovery Request Message (0x81)"
  end
  if value == 0x02 then
    return "Message Type: Login Response Message (0x02)"
  end
  if value == 0x82 then
    return "Message Type: Recovery Response Message (0x82)"
  end
  if value == 0x83 then
    return "Message Type: Replay And Recovery Complete Message (0x83)"
  end
  if value == 0x53 then
    return "Message Type: System Event Message (0x53)"
  end
  if value == 0x70 then
    return "Message Type: Instrument Directory Message (0x70)"
  end
  if value == 0x48 then
    return "Message Type: Instrument Status Message (0x48)"
  end
  if value == 0x79 then
    return "Message Type: Order Book Clear Message (0x79)"
  end
  if value == 0x47 then
    return "Message Type: Systematic Internaliser Quotes Message (0x47)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_type.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_type.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New End Time: Not Applicable to TRADEcho

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.new_end_time = {}

-- Size: New End Time
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.new_end_time.size = 6

-- Display: New End Time
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.new_end_time.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "New End Time: No Value"
  end

  if #value < 6 then
    return "New End Time: "..value
  end

  return "New End Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: New End Time
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.new_end_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.new_end_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.new_end_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "New End Time: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.new_end_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Type

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type = {}

-- Size: Order Book Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.size = 1

-- Parse: Order Book Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.parse = TvbRange.uint

-- Display: Order Book Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.labels = {
  [1] = "Order Book Type: Si Quote Book (1)",
  [2] = "Order Book Type: Off Book (2)",
}

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.display = function(value)
  return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.labels[value] or "Order Book Type: Unknown("..value..")"
end

-- Dissect: Order Book Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.order_book_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Unique identifier of the order.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_id = {}

-- Size: Order Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_id.size = 8

-- Parse: Order Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_id.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_id.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: Order Book Type

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type = {}

-- Size: Order Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.size = 1

-- Parse: Order Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.parse = TvbRange.uint

-- Display: Order Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.labels = {
  [0] = "Order Type: Si Quote (0)",
}

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.display = function(value)
  return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant: Identity of trading participant that submitted the order

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.participant = {}

-- Size: Participant
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.participant.size = 11

-- Display: Participant
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.participant.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant: No Value"
  end

  return "Participant: "..value
end

-- Dissect: Participant
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.participant.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.participant.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.participant.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.participant, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Limit price of the order. Implied price if instrument trades in yield.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price = {}

-- Size: Price
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price.size = 8

-- Display: Price
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price.translate(raw)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Band Tolerances: Not Applicable to TRADEcho

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price_band_tolerances = {}

-- Size: Price Band Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price_band_tolerances.size = 8

-- Display: Price Band Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price_band_tolerances.display = function(value)
  return "Price Band Tolerances: "..value
end

-- Translate: Price Band Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price_band_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price Band Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price_band_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price_band_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price_band_tolerances.translate(raw)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price_band_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.price_band_tolerances, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Recovery Status: Status of the recovery request.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_status = {}

-- Size: Recovery Status
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_status.size = 1

-- Display: Recovery Status
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Recovery Status: No Value"
  end

  if value == "A" then
    return "Recovery Status: Request Accepted (A)"
  end
  if value == "O" then
    return "Recovery Status: Out Of Range (O)"
  end
  if value == "a" then
    return "Recovery Status: Invalid Group Or Instrument (a)"
  end
  if value == "b" then
    return "Recovery Status: Request Limit Reached (b)"
  end
  if value == "c" then
    return "Recovery Status: Concurrent Limit Reached (c)"
  end
  if value == "d" then
    return "Recovery Status: Invalid Recovery Type Or Request Level (d)"
  end
  if value == "e" then
    return "Recovery Status: Failed Other (e)"
  end

  return "Recovery Status: Unknown("..value..")"
end

-- Dissect: Recovery Status
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Recovery Status: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.recovery_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Recovery Type: The type of messages to be replayed.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type = {}

-- Size: Recovery Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.size = 1

-- Parse: Recovery Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.parse = TvbRange.uint

-- Display: Recovery Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.labels = {
  [0] = "Recovery Type: Instrument Directory (0)",
  [1] = "Recovery Type: Order Book (1)",
  [2] = "Recovery Type: All Trades (2)",
  [3] = "Recovery Type: Statistics (3)",
  [4] = "Recovery Type: Instrument Status (4)",
  [5] = "Recovery Type: Reserved (5)",
  [6] = "Recovery Type: System Event (6)",
}

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.display = function(value)
  return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.labels[value] or "Recovery Type: Unknown("..value..")"
end

-- Dissect: Recovery Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.recovery_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Id: The value set in this will be echoed back in the corresponding Recovery Response and
-- Recovery Complete. The system will not validate uniqueness of the set value.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id = {}

-- Size: Request Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.size = 4

-- Parse: Request Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.parse = TvbRange.le_uint

-- Display: Request Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.display = function(value)
  return "Request Id: "..value
end

-- Dissect: Request Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Level: Defines the level of the request.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level = {}

-- Size: Request Level
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.size = 1

-- Parse: Request Level
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.parse = TvbRange.uint

-- Display: Request Level
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.labels = {
  [0] = "Request Level: Instrument (0)",
  [1] = "Request Level: Group Segment (1)",
  [2] = "Request Level: Multicast Channel (2)",
}

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.display = function(value)
  return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.labels[value] or "Request Level: Unknown("..value..")"
end

-- Dissect: Request Level
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.request_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Order Book Type: Only considered if the Request Level is 0. If specified, only data
-- related to the specified order book type is provided. If not specified, data for all available
-- book types for the instrument are provided. For Recovery Type = 3 (Statistics) this has to be set
-- to '0' = All.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type = {}

-- Size: Request Order Book Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.size = 1

-- Parse: Request Order Book Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.parse = TvbRange.uint

-- Display: Request Order Book Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.labels = {
  [0] = "Request Order Book Type: All Books (0)",
  [1] = "Request Order Book Type: Si Quote Book (1)",
  [2] = "Request Order Book Type: Off Book (2)",
}

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.display = function(value)
  return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.labels[value] or "Request Order Book Type: Unknown("..value..")"
end

-- Dissect: Request Order Book Type
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.request_order_book_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1 = {}

-- Size: Reserved 1
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1.size = 1

-- Parse: Reserved 1
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 10: Reserved field.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10 = {}

-- Size: Reserved 10
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10.size = 10

-- Parse: Reserved 10
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 11: Reserved for future use.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11 = {}

-- Size: Reserved 11
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11.size = 11

-- Parse: Reserved 11
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11.parse = TvbRange.bytes

-- Display: Reserved 11
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11.display = function(value)
  return "Reserved 11: "..value
end

-- Dissect: Reserved 11
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_11, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 12: Reserved for future use.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12 = {}

-- Size: Reserved 12
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12.size = 12

-- Parse: Reserved 12
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved for future use.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4 = {}

-- Size: Reserved 4
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4.size = 4

-- Parse: Reserved 4
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8 = {}

-- Size: Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8.size = 8

-- Parse: Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 1: Reserved for future use.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1 = {}

-- Size: Second Reserved 1
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1.size = 1

-- Parse: Second Reserved 1
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 8: Reserved for future use.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8 = {}

-- Size: Second Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8.size = 8

-- Parse: Second Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Segment: Segment the instrument is assigned to.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.segment = {}

-- Size: Segment
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.segment.size = 6

-- Display: Segment
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.segment.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Segment: No Value"
  end

  return "Segment: "..value
end

-- Dissect: Segment
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.segment.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.segment.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.segment.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Segment: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.segment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Only valid if Recovery Type = 2 (Trades). If specified, the trades reported with
-- an equal or higher sequence number will be sent.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number = {}

-- Size: Sequence Number
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.size = 4

-- Parse: Sequence Number
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Change Reason

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason = {}

-- Size: Session Change Reason
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.size = 1

-- Parse: Session Change Reason
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.parse = TvbRange.uint

-- Display: Session Change Reason
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.labels = {
  [0] = "Session Change Reason: Scheduled Transition (0)",
}

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.display = function(value)
  return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.labels[value] or "Session Change Reason: Unknown("..value..")"
end

-- Dissect: Session Change Reason
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.session_change_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.side = {}

-- Size: Side
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.side.size = 1

-- Display: Side
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side: No Value"
  end

  if value == "B" then
    return "Side: Buy Order (B)"
  end
  if value == "S" then
    return "Side: Sell Order (S)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.side.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Displayed Size of the order.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size = {}

-- Size: Size
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.size = 8

-- Parse: Size
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.parse = TvbRange.le_uint64

-- Display: Size
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.display = function(value)
  return "Size: "..value
end

-- Translate: Size
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Size
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.size
  local range = buffer(offset, length)
  local raw = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.parse(range)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.translate(raw)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Venue: Venue from which market data is received for the instrument.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue = {}

-- Size: Source Venue
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.size = 2

-- Parse: Source Venue
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.parse = TvbRange.le_uint

-- Display: Source Venue
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.labels = {
  [11] = "Source Venue: Trade Echo (11)",
}

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.display = function(value)
  return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.labels[value] or "Source Venue: Unknown("..value..")"
end

-- Dissect: Source Venue
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.source_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Static Circuit Breaker Tolerances: Not Applicable to TRADEcho

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.static_circuit_breaker_tolerances = {}

-- Size: Static Circuit Breaker Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.static_circuit_breaker_tolerances.size = 8

-- Display: Static Circuit Breaker Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.static_circuit_breaker_tolerances.display = function(value)
  return "Static Circuit Breaker Tolerances: "..value
end

-- Translate: Static Circuit Breaker Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.static_circuit_breaker_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Static Circuit Breaker Tolerances
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.static_circuit_breaker_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.static_circuit_breaker_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.static_circuit_breaker_tolerances.translate(raw)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.static_circuit_breaker_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.static_circuit_breaker_tolerances, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Reserved 8: Reserved for future use.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8 = {}

-- Size: Third Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8.size = 8

-- Parse: Third Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8.parse = TvbRange.bytes

-- Display: Third Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8.display = function(value)
  return "Third Reserved 8: "..value
end

-- Dissect: Third Reserved 8
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.third_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Id: Not Applicable to TRADEcho

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tick_id = {}

-- Size: Tick Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tick_id.size = 2

-- Display: Tick Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tick_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Tick Id: No Value"
  end

  return "Tick Id: "..value
end

-- Dissect: Tick Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tick_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tick_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tick_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Tick Id: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.tick_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Time the message was generated

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp = {}

-- Size: Timestamp
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.size = 8

-- Parse: Timestamp
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.timestamp
  if lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp_format == 3 then field = omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Current Trading status of the Instrument. Populated only when the message is sent
-- at the end of individual order book snapshots during a trading session.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.trading_status = {}

-- Size: Trading Status
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.trading_status.size = 1

-- Display: Trading Status
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Status: No Value"
  end

  if value == "1" then
    return "Trading Status: Inactive Or Underlying Suspended (1)"
  end
  if value == "2" then
    return "Trading Status: Suspended (2)"
  end
  if value == "3" then
    return "Trading Status: Active (3)"
  end
  if value == "P" then
    return "Trading Status: Regulatory Halt (P)"
  end

  return "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.trading_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Status: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: CompID assigned to the client.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.username = {}

-- Size: Username
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.username.size = 8

-- Display: Username
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.username.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.username.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Username: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue Instrument Id: Instrument identifier used by the source venue.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_instrument_id = {}

-- Size: Venue Instrument Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_instrument_id.size = 11

-- Display: Venue Instrument Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_instrument_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Instrument Id: No Value"
  end

  return "Venue Instrument Id: "..value
end

-- Dissect: Venue Instrument Id
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_instrument_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_instrument_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Venue Instrument Id: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.venue_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue Of Publication: Identification of the regulatory regime under which the transaction was
-- published. The value sent by the source venue is passed on.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_of_publication = {}

-- Size: Venue Of Publication
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_of_publication.size = 4

-- Display: Venue Of Publication
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_of_publication.display = function(value)
  if value == "ECHO" then
    return "Venue Of Publication: Published Under Uk Regulation (ECHO)"
  end
  if value == "ECEU" then
    return "Venue Of Publication: Published Under Eu Regulation (ECEU)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Of Publication: No Value"
  end

  return "Venue Of Publication: Unknown("..value..")"
end

-- Dissect: Venue Of Publication
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_of_publication.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_of_publication.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_of_publication.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Venue Of Publication: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.venue_of_publication, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Yield: Yield, if the instrument trades in yield.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.yield = {}

-- Size: Yield
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.yield.size = 8

-- Display: Yield
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.yield.display = function(value)
  return "Yield: "..value
end

-- Translate: Yield
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.yield.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Yield
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.yield.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.yield.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.yield.translate(raw)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.yield, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4
-----------------------------------------------------------------------

-- ***********************************************************************
-- Systematic Internaliser Quotes Message: Publishing systematic internaliser quotes

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.systematic_internaliser_quotes_message = {}

-- Size: Systematic Internaliser Quotes Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.systematic_internaliser_quotes_message.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_id.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.side.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.yield.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.participant.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.currency.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_of_publication.size

-- Display: Systematic Internaliser Quotes Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.systematic_internaliser_quotes_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Systematic Internaliser Quotes Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.systematic_internaliser_quotes_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_id.dissect(buffer, index, packet, parent)

  -- Side: Byte
  index, side = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.side.dissect(buffer, index, packet, parent)

  -- Size: Size
  index, size = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.size.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price.dissect(buffer, index, packet, parent)

  -- Yield: Price
  index, yield = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.yield.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.dissect(buffer, index, packet, parent)

  -- Participant: Alpha
  index, participant = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.participant.dissect(buffer, index, packet, parent)

  -- Order Type: UInt8
  index, order_type = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_type.dissect(buffer, index, packet, parent)

  -- Reserved 10: Alpha
  if show.padding then
    index, reserved_10 = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_10.size
  end

  -- Currency: Alpha
  index, currency = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.currency.dissect(buffer, index, packet, parent)

  -- Venue Of Publication: Alpha
  index, venue_of_publication = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_of_publication.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Systematic Internaliser Quotes Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.systematic_internaliser_quotes_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.systematic_internaliser_quotes_message, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.systematic_internaliser_quotes_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.systematic_internaliser_quotes_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.systematic_internaliser_quotes_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Clear Message: Sent to instruct recipients to remove all orders from the order book
-- for the specified instrument

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_clear_message = {}

-- Size: Order Book Clear Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_clear_message.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.size

-- Display: Order Book Clear Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Clear Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Clear Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.order_book_clear_message, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Status Message: A specific instrument be subject to individual status change

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_status_message = {}

-- Size: Instrument Status Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_status_message.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.trading_status.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.new_end_time.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.size

-- Display: Instrument Status Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Status Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.dissect(buffer, index, packet, parent)

  -- Trading Status: Byte
  index, trading_status = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.trading_status.dissect(buffer, index, packet, parent)

  -- Session Change Reason: UInt8
  index, session_change_reason = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.session_change_reason.dissect(buffer, index, packet, parent)

  -- New End Time: Time
  index, new_end_time = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.new_end_time.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Status Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.instrument_status_message, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Allowed Book Types: Allowed Book Type Flags

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types = {}

-- Size: Allowed Book Types
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.size = 1

-- Parse: Allowed Book Types
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.parse = TvbRange.le_uint

-- Display: Allowed Book Types
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Si Quote Book flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Si Quote Book"
  end
  -- Is Off Book flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Off Book"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Allowed Book Types
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.bits = function(range, value, packet, parent)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.unused_1, range, value)

  -- Si Quote Book: 1 Bit
  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.si_quote_book, range, value)

  -- Off Book: 1 Bit
  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.off_book, range, value)

  -- Unused 5: 5 Bit
  tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.unused_5, range, value)
end

-- Dissect: Allowed Book Types
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.dissect = function(buffer, offset, packet, parent)
  local size = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.size
  local range = buffer(offset, size)
  local value = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.parse(range)
  local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.allowed_book_types, range, display)

  if show.structs then
    lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Instrument Directory Message: Used to disseminate a common and limited set of data for all
-- configured instrument types (except strategy instruments) on the real time channels

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_directory_message = {}

-- Size: Instrument Directory Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_directory_message.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.isin.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_instrument_id.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tick_id.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price_band_tolerances.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dynamic_circuit_breaker_tolerances.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.static_circuit_breaker_tolerances.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.segment.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.currency.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.average_daily_turnover.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8.size

-- Display: Instrument Directory Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Directory Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.isin.dissect(buffer, index, packet, parent)

  -- Allowed Book Types: Struct of 4 fields
  index, allowed_book_types = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.allowed_book_types.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.dissect(buffer, index, packet, parent)

  -- Venue Instrument Id: Alpha
  index, venue_instrument_id = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.venue_instrument_id.dissect(buffer, index, packet, parent)

  -- Tick Id: Alpha
  index, tick_id = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tick_id.dissect(buffer, index, packet, parent)

  -- Price Band Tolerances: Price
  index, price_band_tolerances = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.price_band_tolerances.dissect(buffer, index, packet, parent)

  -- Dynamic Circuit Breaker Tolerances: Price
  index, dynamic_circuit_breaker_tolerances = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dynamic_circuit_breaker_tolerances.dissect(buffer, index, packet, parent)

  -- Static Circuit Breaker Tolerances: Price
  index, static_circuit_breaker_tolerances = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.static_circuit_breaker_tolerances.dissect(buffer, index, packet, parent)

  -- Segment: Alpha
  index, segment = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.segment.dissect(buffer, index, packet, parent)

  -- Reserved 12: Alpha
  if show.padding then
    index, reserved_12 = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_12.size
  end

  -- Reserved 11: Alpha
  if show.padding then
    index, reserved_11 = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_11.size
  end

  -- Currency: Alpha
  index, currency = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.currency.dissect(buffer, index, packet, parent)

  -- Reserved 1: Byte
  if show.padding then
    index, reserved_1 = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_1.size
  end

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_4.size
  end

  -- Average Daily Turnover: Price4
  index, average_daily_turnover = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.average_daily_turnover.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.reserved_8.size
  end

  -- Second Reserved 1: Byte
  if show.padding then
    index, second_reserved_1 = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_1.size
  end

  -- Second Reserved 8: Alpha
  if show.padding then
    index, second_reserved_8 = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.second_reserved_8.size
  end

  -- Third Reserved 8: Alpha
  if show.padding then
    index, third_reserved_8 = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.third_reserved_8.size
  end

  return index
end

-- Dissect: Instrument Directory Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.instrument_directory_message, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Session transition is advertised via one system event message for all
-- instruments allocated to the same multicast channel

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.system_event_message = {}

-- Size: System Event Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.system_event_message.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.event_code.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.size

-- Display: System Event Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Byte
  index, event_code = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.event_code.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.system_event_message, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay And Recovery Complete Message: Used by the server to indicate the successful completion of
-- servicing a message replay or a recovery request.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.replay_and_recovery_complete_message = {}

-- Size: Replay And Recovery Complete Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.replay_and_recovery_complete_message.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.trading_status.size

-- Display: Replay And Recovery Complete Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.replay_and_recovery_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay And Recovery Complete Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.replay_and_recovery_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: UInt32
  index, request_id = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.dissect(buffer, index, packet, parent)

  -- Trading Status: Byte
  index, trading_status = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.trading_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay And Recovery Complete Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.replay_and_recovery_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.replay_and_recovery_complete_message, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.replay_and_recovery_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.replay_and_recovery_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.replay_and_recovery_complete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Recovery Response Message: Used by the server to respond to a snapshot request on the recovery
-- channel.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_response_message = {}

-- Size: Recovery Response Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_response_message.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.count.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_status.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.size

-- Display: Recovery Response Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Recovery Response Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: UInt32
  index, sequence_number = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.dissect(buffer, index, packet, parent)

  -- Count: UInt32
  index, count = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.count.dissect(buffer, index, packet, parent)

  -- Recovery Status: Byte
  index, recovery_status = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_status.dissect(buffer, index, packet, parent)

  -- Request Id: UInt32
  index, request_id = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Recovery Response Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.recovery_response_message, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: Used by the server to accept or reject a login request to the replay or
-- recovery channel.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_response_message = {}

-- Size: Login Response Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_response_message.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_status.size

-- Display: Login Response Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: Byte
  index, login_status = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.login_response_message, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Recovery Request Message: Used by the client to request data on the recovery channel.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_request_message = {}

-- Size: Recovery Request Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_request_message.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.group_id.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.size

-- Display: Recovery Request Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Recovery Request Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Level: UInt8
  index, request_level = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_level.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument.dissect(buffer, index, packet, parent)

  -- Group Id: Alpha
  index, group_id = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.group_id.dissect(buffer, index, packet, parent)

  -- Request Order Book Type: UInt8
  index, request_order_book_type = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_order_book_type.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.source_venue.dissect(buffer, index, packet, parent)

  -- Recovery Type: UInt8
  index, recovery_type = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: UInt32
  index, sequence_number = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.dissect(buffer, index, packet, parent)

  -- Request Id: UInt32
  index, request_id = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Recovery Request Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.recovery_request_message, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Message: Used by the client to log in to the replay or recovery channel.

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_request_message = {}

-- Size: Login Request Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_request_message.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.username.size

-- Display: Login Request Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: Alpha
  index, username = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.username.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.login_request_message, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.payload = {}

-- Dissect: Payload
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Request Message
  if message_type == 0x01 then
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Recovery Request Message
  if message_type == 0x81 then
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Recovery Response Message
  if message_type == 0x82 then
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.recovery_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay And Recovery Complete Message
  if message_type == 0x83 then
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.replay_and_recovery_complete_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect System Event Message
  if message_type == 0x53 then
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.system_event_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Directory Message
  if message_type == 0x70 then
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_directory_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Status Message
  if message_type == 0x48 then
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.instrument_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Book Clear Message
  if message_type == 0x79 then
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.order_book_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Systematic Internaliser Quotes Message
  if message_type == 0x47 then
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.systematic_internaliser_quotes_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Gtp Tcp Message Header

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_header = {}

-- Size: Message Header
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_header.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_length.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_type.size

-- Display: Message Header
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 10 values
  index, message_type = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message_header, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Gtp Tcp Message

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message = {}

-- Display: Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 10 branches
  index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Unit Header: Gtp Tcp Unit Header

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header = {}

-- Size: Unit Header
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header.size =
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.length.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_count.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.market_data_group.size + 
  lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.size

-- Display: Unit Header
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Header
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message_count.dissect(buffer, index, packet, parent)

  -- Market Data Group: 1 Byte Ascii String
  index, market_data_group = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.market_data_group.dissect(buffer, index, packet, parent)

  -- Sequence Number: UInt32
  index, sequence_number = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Header
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.unit_header, buffer(offset, 0))
    local index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tcp Unit: One unit on the tcp stream: the unit header and its payload messages

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tcp_unit = {}

-- Display: Tcp Unit
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tcp_unit.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Unit
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tcp_unit.fields = function(buffer, offset, packet, parent, size_of_tcp_unit)
  local index = offset

  -- Unit Header: Struct of 4 fields
  index, unit_header = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = offset + size_of_tcp_unit

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_length < 3 then
      parent:add_proto_expert_info(omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.message_length_too_small, "Message of "..message_length.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.message.dissect(buffer, index, packet, parent, message_length, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end

-- Dissect: Tcp Unit
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tcp_unit.dissect = function(buffer, offset, packet, parent, size_of_tcp_unit)
  local index = offset + size_of_tcp_unit

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.fields.tcp_unit, buffer(offset, 0))
    local decoded, failure = pcall(lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tcp_unit.fields, bounded, offset, packet, parent, size_of_tcp_unit)
    if not decoded then
      undecoded(failure, parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.undecoded, "Tcp Unit does not decode within its "..size_of_tcp_unit.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Unit reads "..(failure - offset).." of its "..size_of_tcp_unit.." bytes")
    end
    tree.set_len(parent, size_of_tcp_unit)
    local display = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tcp_unit.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tcp_unit.fields, bounded, offset, packet, parent, size_of_tcp_unit)
    if not decoded then
      undecoded(failure, parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.undecoded, "Tcp Unit does not decode within its "..size_of_tcp_unit.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Unit reads "..(failure - offset).." of its "..size_of_tcp_unit.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Tcp Unit
local tcp_unit_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: Gtp Tcp Packet

lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.packet = {}

-- Verify required size of Tcp packet
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.unit_header.size
end

-- Dissect Packet
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Tcp Unit
  local end_of_payload = buffer:len()

  -- Tcp Unit: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_tcp_unit = tcp_unit_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_tcp_unit < 8 then
      parent:add_proto_expert_info(omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.experts.length_too_small, "Tcp Unit of "..size_of_tcp_unit.." bytes ends inside its Unit Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_tcp_unit):tvb()
      index = lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.tcp_unit.dissect(frame, index, packet, parent, size_of_tcp_unit)
    else
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return end_of_payload
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.init()
end

-- Dissector for Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4
function omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4, buffer(), omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.description, "("..buffer:len().." Bytes)")
  return lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.packet.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local message_type = buffer(10, 1):uint()

  -- Login Request Message
  if message_type == 0x01 then
    return true
  end

  -- Recovery Request Message
  if message_type == 0x81 then
    return true
  end

  -- Login Response Message
  if message_type == 0x02 then
    return true
  end

  -- Recovery Response Message
  if message_type == 0x82 then
    return true
  end

  -- Replay And Recovery Complete Message
  if message_type == 0x83 then
    return true
  end

  -- System Event Message
  if message_type == 0x53 then
    return true
  end

  -- Instrument Directory Message
  if message_type == 0x70 then
    return true
  end

  -- Instrument Status Message
  if message_type == 0x48 then
    return true
  end

  -- Order Book Clear Message
  if message_type == 0x79 then
    return true
  end

  -- Systematic Internaliser Quotes Message
  if message_type == 0x47 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4 (Tcp)
local function omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4
  omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4
omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4:register_heuristic("tcp", omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4_tcp_heuristic)

-- Register Lseg TradeEcho Level2IncrementalRecovery Gtp 24.4 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_lseg_tradeecho_level2incrementalrecovery_gtp_v24_4)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 24.4
--   Date: Wednesday, April 24, 2024
--   Specification: gtp-002-technical-guide-tradecho-issue-24-4.pdf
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
