-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- AsiaNext AsiaNextDerivatives Snapshot Amd 1.3 Protocol
local omi_asianext_asianextderivatives_snapshot_amd_v1_3 = Proto("Omi.AsiaNext.AsiaNextDerivatives.Snapshot.Amd.v1.3", "AsiaNext AsiaNextDerivatives Snapshot Amd 1.3")

-- Protocol table
local asianext_asianextderivatives_snapshot_amd_v1_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- AsiaNext AsiaNextDerivatives Snapshot Amd 1.3 Fields
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.aod_enabled = ProtoField.new("Aod Enabled", "asianext.asianextderivatives.snapshot.amd.v1.3.aodenabled", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "0 = Security is not enabled for the AoD, 1 = Security is enabled. This is not applicable to AsiaNext")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.closing_buy_qty = ProtoField.new("Closing Buy Qty", "asianext.asianextderivatives.snapshot.amd.v1.3.closingbuyqty", ftypes.UINT64, nil, nil, nil, "Total order quantity on the buy side during the closing market, otherwise set to 0. Not applicable to AsiaNext")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.closing_sell_qty = ProtoField.new("Closing Sell Qty", "asianext.asianextderivatives.snapshot.amd.v1.3.closingsellqty", ftypes.UINT64, nil, nil, nil, "Total order quantity on the sell side during the closing market, otherwise set to 0. Not applicable to AsiaNext")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.contract_size = ProtoField.new("Contract Size", "asianext.asianextderivatives.snapshot.amd.v1.3.contractsize", ftypes.UINT64, nil, nil, nil, "The contract size by which a price must be adjusted to determine the nominal value of a futures contract")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.contract_size_composite = ProtoField.new("Contract Size Composite", "asianext.asianextderivatives.snapshot.amd.v1.3.contractsizecomposite", ftypes.STRING, nil, nil, nil, "Contract size scaled at runtime by contractSizeDecimals")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.contract_size_decimals = ProtoField.new("Contract Size Decimals", "asianext.asianextderivatives.snapshot.amd.v1.3.contractsizedecimals", ftypes.UINT8, nil, nil, nil, "Number of decimal places implied in contractSize")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.currency = ProtoField.new("Currency", "asianext.asianextderivatives.snapshot.amd.v1.3.currency", ftypes.STRING, nil, nil, nil, "Trading currency for the security")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.entries = ProtoField.new("Entries", "asianext.asianextderivatives.snapshot.amd.v1.3.entries", ftypes.UINT16, nil, nil, nil, "Number of open orders in the book for this security")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.exchange_symbol = ProtoField.new("Exchange Symbol", "asianext.asianextderivatives.snapshot.amd.v1.3.exchangesymbol", ftypes.STRING, nil, nil, nil, "Exchange symbol for the security")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.exercise_style = ProtoField.new("Exercise Style", "asianext.asianextderivatives.snapshot.amd.v1.3.exercisestyle", ftypes.UINT8, nil, nil, nil, "The exercise style of the contract")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.flags = ProtoField.new("Flags", "asianext.asianextderivatives.snapshot.amd.v1.3.flags", ftypes.STRING, nil, nil, nil, "Security flags")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.futures_flags = ProtoField.new("Futures Flags", "asianext.asianextderivatives.snapshot.amd.v1.3.futuresflags", ftypes.STRING, nil, nil, nil, "Futures security flags")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.illiquid = ProtoField.new("Illiquid", "asianext.asianextderivatives.snapshot.amd.v1.3.illiquid", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "0 = Security is liquid, 1 = Security is illiquid")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.indicative_price = ProtoField.new("Indicative Price", "asianext.asianextderivatives.snapshot.amd.v1.3.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Indicative auction price. Not applicable to AsiaNext")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.isin = ProtoField.new("Isin", "asianext.asianextderivatives.snapshot.amd.v1.3.isin", ftypes.STRING, nil, nil, nil, "ISIN for the security. This is not applicable to AsiaNext")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.live = ProtoField.new("Live", "asianext.asianextderivatives.snapshot.amd.v1.3.live", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "0 = Security is not live, 1 = Security is live")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.lot_size = ProtoField.new("Lot Size", "asianext.asianextderivatives.snapshot.amd.v1.3.lotsize", ftypes.UINT64, nil, nil, nil, "Lot Size for the security")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.lot_size_composite = ProtoField.new("Lot Size Composite", "asianext.asianextderivatives.snapshot.amd.v1.3.lotsizecomposite", ftypes.STRING, nil, nil, nil, "Lot size scaled at runtime by lotSizeDecimal")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.lot_size_decimal = ProtoField.new("Lot Size Decimal", "asianext.asianextderivatives.snapshot.amd.v1.3.lotsizedecimal", ftypes.UINT8, nil, nil, nil, "Number of decimals implied in lotSize")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.mac_enabled = ProtoField.new("Mac Enabled", "asianext.asianextderivatives.snapshot.amd.v1.3.macenabled", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Not in used. Default to 0")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.mac_open = ProtoField.new("Mac Open", "asianext.asianextderivatives.snapshot.amd.v1.3.macopen", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "0 = MaC is Closed, 1 = MaC is Open. Not Applicable to AsiaNext")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.mac_run = ProtoField.new("Mac Run", "asianext.asianextderivatives.snapshot.amd.v1.3.macrun", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "0 = MaC is not locked down, 1 = MaC is locked down. Not Applicable to AsiaNext")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.market_flags = ProtoField.new("Market Flags", "asianext.asianextderivatives.snapshot.amd.v1.3.marketflags", ftypes.STRING, nil, nil, nil, "Market status flags")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.maturity_date_utc = ProtoField.new("Maturity Date", "asianext.asianextderivatives.snapshot.amd.v1.3.maturitydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The date and time a futures instrument will expire. Maturity date is not applicable for perpetual futures. The value is defaulted to 7956835200000000000 in Timestamp format, ie, 2222-02-22T00:00:00.0000000Z")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.maturity_date = ProtoField.new("Maturity Date", "asianext.asianextderivatives.snapshot.amd.v1.3.maturitydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The date and time a futures instrument will expire. Maturity date is not applicable for perpetual futures. The value is defaulted to 7956835200000000000 in Timestamp format, ie, 2222-02-22T00:00:00.0000000Z")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.message_count = ProtoField.new("Message Count", "asianext.asianextderivatives.snapshot.amd.v1.3.messagecount", ftypes.UINT8, nil, nil, nil, "number of messages (n) in this packet")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.mic = ProtoField.new("Mic", "asianext.asianextderivatives.snapshot.amd.v1.3.mic", ftypes.STRING, nil, nil, nil, "MIC for the security's market of listing")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.msg_length = ProtoField.new("Msg Length", "asianext.asianextderivatives.snapshot.amd.v1.3.msglength", ftypes.UINT8, nil, nil, nil, "Length of market data message, including header")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.msg_type = ProtoField.new("Msg Type", "asianext.asianextderivatives.snapshot.amd.v1.3.msgtype", ftypes.UINT8, nil, nil, nil, "Message type identifier")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.name = ProtoField.new("Name", "asianext.asianextderivatives.snapshot.amd.v1.3.name", ftypes.STRING, nil, nil, nil, "Short name")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.next_seq_no = ProtoField.new("Next Seq No", "asianext.asianextderivatives.snapshot.amd.v1.3.nextseqno", ftypes.UINT32, nil, nil, nil, "Sequence number of the next message published following this message. This value will always be 1")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.option_type = ProtoField.new("Option Type", "asianext.asianextderivatives.snapshot.amd.v1.3.optiontype", ftypes.UINT8, nil, nil, nil, "The option type of the contract")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.options_flags = ProtoField.new("Options Flags", "asianext.asianextderivatives.snapshot.amd.v1.3.optionsflags", ftypes.STRING, nil, nil, nil, "Options security flags")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.order_ref = ProtoField.new("Order Ref", "asianext.asianextderivatives.snapshot.amd.v1.3.orderref", ftypes.UINT64, nil, nil, nil, "Unique order reference number for the session")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.price = ProtoField.new("Price", "asianext.asianextderivatives.snapshot.amd.v1.3.price", ftypes.DOUBLE, nil, nil, nil, "The price of the order")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.quantity = ProtoField.new("Quantity", "asianext.asianextderivatives.snapshot.amd.v1.3.quantity", ftypes.UINT64, nil, nil, nil, "Number of open contracts")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.rfq_only = ProtoField.new("Rfq Only", "asianext.asianextderivatives.snapshot.amd.v1.3.rfqonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "0 = Security is not RFQ only, 1 = Security is available for RFQ trading only")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.second_unused_1 = ProtoField.new("Second Unused 1", "asianext.asianextderivatives.snapshot.amd.v1.3.secondunused1", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Reserved")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_count = ProtoField.new("Security Count", "asianext.asianextderivatives.snapshot.amd.v1.3.securitycount", ftypes.UINT32, nil, nil, nil, "Number of securities reported in this snapshot")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_id = ProtoField.new("Security Id", "asianext.asianextderivatives.snapshot.amd.v1.3.securityid", ftypes.UINT32, nil, nil, nil, "Numeric identifier of relevant security")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.seq_no = ProtoField.new("Seq No", "asianext.asianextderivatives.snapshot.amd.v1.3.seqno", ftypes.UINT32, nil, nil, nil, "Sequence number of this message in the market data stream for the current trading day")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.settlement_type = ProtoField.new("Settlement Type", "asianext.asianextderivatives.snapshot.amd.v1.3.settlementtype", ftypes.UINT8, nil, nil, nil, "Settlement type of the instrument")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.side = ProtoField.new("Side", "asianext.asianextderivatives.snapshot.amd.v1.3.side", ftypes.UINT8, nil, nil, nil, "1 = Buy Order, 2 = Sell Order")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.stream_seq_no = ProtoField.new("Stream Seq No", "asianext.asianextderivatives.snapshot.amd.v1.3.streamseqno", ftypes.UINT32, nil, nil, nil, "The sequence number of the last message in the continuous stream which relates to this snapshot")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.strike_price = ProtoField.new("Strike Price", "asianext.asianextderivatives.snapshot.amd.v1.3.strikeprice", ftypes.UINT64, nil, nil, nil, "The strike price of the contract")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.test_stock = ProtoField.new("Test Stock", "asianext.asianextderivatives.snapshot.amd.v1.3.teststock", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "0 = Security is not a test stock, 1 = Security is a test stock")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.threshold = ProtoField.new("Threshold", "asianext.asianextderivatives.snapshot.amd.v1.3.threshold", ftypes.DOUBLE, nil, nil, nil, "The price threshold at which this tick data applies")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.tick_size = ProtoField.new("Tick Size", "asianext.asianextderivatives.snapshot.amd.v1.3.ticksize", ftypes.DOUBLE, nil, nil, nil, "The tick size (price increment)")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.tick_table_id = ProtoField.new("Tick Table Id", "asianext.asianextderivatives.snapshot.amd.v1.3.ticktableid", ftypes.UINT8, nil, nil, nil, "Numeric identifier for this tick table or static tick")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.timestamp_utc = ProtoField.new("Timestamp", "asianext.asianextderivatives.snapshot.amd.v1.3.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp of this snapshot")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.timestamp = ProtoField.new("Timestamp", "asianext.asianextderivatives.snapshot.amd.v1.3.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp of this snapshot")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.trading = ProtoField.new("Trading", "asianext.asianextderivatives.snapshot.amd.v1.3.trading", ftypes.UINT8, {[0]="Continuous Trading Closed", [1]="Continuous Trading Open"}, base.DEC, 0x01, "0 = Continuous Trading Closed, 1 = Continuous Trading Open")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.trading_phase = ProtoField.new("Trading Phase", "asianext.asianextderivatives.snapshot.amd.v1.3.tradingphase", ftypes.UINT8, nil, nil, nil, "1= Continuous trading")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.trading_status = ProtoField.new("Trading Status", "asianext.asianextderivatives.snapshot.amd.v1.3.tradingstatus", ftypes.UINT8, nil, nil, nil, "See Security Status message")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.umtf = ProtoField.new("Umtf", "asianext.asianextderivatives.snapshot.amd.v1.3.umtf", ftypes.STRING, nil, nil, nil, "This is used to represent the exchange Symbol")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.underlying = ProtoField.new("Underlying", "asianext.asianextderivatives.snapshot.amd.v1.3.underlying", ftypes.STRING, nil, nil, nil, "The asset or security on which the contract is based")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.underlying_flag = ProtoField.new("Underlying Flag", "asianext.asianextderivatives.snapshot.amd.v1.3.underlyingflag", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "0 = Security is not an underlying, 1 = Security is an underlying")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.unused_1 = ProtoField.new("Unused 1", "asianext.asianextderivatives.snapshot.amd.v1.3.unused1", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Reserved")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.unused_11 = ProtoField.new("Unused 11", "asianext.asianextderivatives.snapshot.amd.v1.3.unused11", ftypes.UINT16, nil, base.DEC, 0xFFE0, "Reserved")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.unused_5 = ProtoField.new("Unused 5", "asianext.asianextderivatives.snapshot.amd.v1.3.unused5", ftypes.UINT8, nil, base.DEC, 0xF8, "Reserved")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.unused_9 = ProtoField.new("Unused 9", "asianext.asianextderivatives.snapshot.amd.v1.3.unused9", ftypes.UINT16, nil, base.DEC, 0xFF80, "Reserved")

-- AsiaNext AsiaNextDerivatives Snapshot Amd 1.3 Framing
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.message = ProtoField.new("Message", "asianext.asianextderivatives.snapshot.amd.v1.3.message", ftypes.STRING, nil, nil, nil, "Aquis Amd Message")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.message_header = ProtoField.new("Message Header", "asianext.asianextderivatives.snapshot.amd.v1.3.messageheader", ftypes.STRING, nil, nil, nil, "Aquis market data message header")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.packet = ProtoField.new("Packet", "asianext.asianextderivatives.snapshot.amd.v1.3.packet", ftypes.STRING, nil, nil, nil, "Aquis Udp Packet")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.packet_header = ProtoField.new("Packet Header", "asianext.asianextderivatives.snapshot.amd.v1.3.packetheader", ftypes.STRING, nil, nil, nil, "Aquis udp packet header")

-- AsiaNext AsiaNextDerivatives Snapshot 1.3 Application Messages
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.book_entry_message = ProtoField.new("Book Entry Message", "asianext.asianextderivatives.snapshot.amd.v1.3.bookentrymessage", ftypes.STRING, nil, nil, nil, "An appropriate number of Book Entry messages is published after each Book Status message to provide details of each order and allow the book to be built.")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.book_status_message = ProtoField.new("Book Status Message", "asianext.asianextderivatives.snapshot.amd.v1.3.bookstatusmessage", ftypes.STRING, nil, nil, nil, "A Book Status message is published to report the trading and market status of each security and the number of open orders on the order book for the security at the time of the snapshot.")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_definition_futures_message = ProtoField.new("Security Definition Futures Message", "asianext.asianextderivatives.snapshot.amd.v1.3.securitydefinitionfuturesmessage", ftypes.STRING, nil, nil, nil, "Security Definition messages are published to identify the Futures securities traded on AsiaNext.")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_definition_message = ProtoField.new("Security Definition Message", "asianext.asianextderivatives.snapshot.amd.v1.3.securitydefinitionmessage", ftypes.STRING, nil, nil, nil, "Security Definition messages are published to identify the securities traded on AsiaNext.")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_definition_options_message = ProtoField.new("Security Definition Options Message", "asianext.asianextderivatives.snapshot.amd.v1.3.securitydefinitionoptionsmessage", ftypes.STRING, nil, nil, nil, "Security Definition messages are published to identify the Option securities traded on AsiaNext.")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_status_message = ProtoField.new("Security Status Message", "asianext.asianextderivatives.snapshot.amd.v1.3.securitystatusmessage", ftypes.STRING, nil, nil, nil, "The Security Status message is published when the trading status of a security changes or when there is a change to the status of the market on AsiaNext to which the security belongs.")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "asianext.asianextderivatives.snapshot.amd.v1.3.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "The Sequence Number Reset is published when AsiaNext initiates a seqNo reset.")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.snapshot_start_message = ProtoField.new("Snapshot Start Message", "asianext.asianextderivatives.snapshot.amd.v1.3.snapshotstartmessage", ftypes.STRING, nil, nil, nil, "A Snapshot Start message is published as the first message in a snapshot to identify the sequence number in the continuous stream that this snapshot relates to.")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.tick_table_data_message = ProtoField.new("Tick Table Data Message", "asianext.asianextderivatives.snapshot.amd.v1.3.ticktabledatamessage", ftypes.STRING, nil, nil, nil, "A series of Tick Table Data messages are published to specify the dynamic tick tables and static ticks that apply to the securities traded on AsiaNext.")

-- AsiaNext AsiaNextDerivatives Snapshot Amd 1.3 Generated Fields
omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.message_index = ProtoField.new("Message Index", "asianext.asianextderivatives.snapshot.amd.v1.3.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_asianext_asianextderivatives_snapshot_amd_v1_3.experts.undecoded = ProtoExpert.new("asianext.asianextderivatives.snapshot.amd.v1.3.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_asianext_asianextderivatives_snapshot_amd_v1_3.experts.trailing_bytes = ProtoExpert.new("asianext.asianextderivatives.snapshot.amd.v1.3.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- AsiaNext AsiaNextDerivatives Snapshot Amd 1.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
asianext_asianextderivatives_snapshot_amd_v1_3.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- AsiaNext AsiaNextDerivatives Snapshot Amd 1.3 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true

-- Register AsiaNext AsiaNextDerivatives Snapshot Amd 1.3 Show Options
omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_application_messages then
    show.application_messages = omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_application_messages
  end
  if show.headers ~= omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_headers then
    show.headers = omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_headers
  end
  if show.structs ~= omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_structs then
    show.structs = omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_structs
  end
  if show.indexes ~= omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_indexes then
    show.indexes = omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.show_indexes
  end
  if asianext_asianextderivatives_snapshot_amd_v1_3.timestamp_format ~= omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.timestamp_format then
    asianext_asianextderivatives_snapshot_amd_v1_3.timestamp_format = omi_asianext_asianextderivatives_snapshot_amd_v1_3.prefs.timestamp_format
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
-- AsiaNext AsiaNextDerivatives Snapshot Amd 1.3 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Closing Buy Qty: Total order quantity on the buy side during the closing market, otherwise set to
-- 0. Not applicable to AsiaNext

asianext_asianextderivatives_snapshot_amd_v1_3.closing_buy_qty = {}

-- Size: Closing Buy Qty
asianext_asianextderivatives_snapshot_amd_v1_3.closing_buy_qty.size = 8

-- Parse: Closing Buy Qty
asianext_asianextderivatives_snapshot_amd_v1_3.closing_buy_qty.parse = TvbRange.le_uint64

-- Display: Closing Buy Qty
asianext_asianextderivatives_snapshot_amd_v1_3.closing_buy_qty.display = function(value)
  return "Closing Buy Qty: "..value
end

-- Dissect: Closing Buy Qty
asianext_asianextderivatives_snapshot_amd_v1_3.closing_buy_qty.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.closing_buy_qty.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.closing_buy_qty.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.closing_buy_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.closing_buy_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Sell Qty: Total order quantity on the sell side during the closing market, otherwise set
-- to 0. Not applicable to AsiaNext

asianext_asianextderivatives_snapshot_amd_v1_3.closing_sell_qty = {}

-- Size: Closing Sell Qty
asianext_asianextderivatives_snapshot_amd_v1_3.closing_sell_qty.size = 8

-- Parse: Closing Sell Qty
asianext_asianextderivatives_snapshot_amd_v1_3.closing_sell_qty.parse = TvbRange.le_uint64

-- Display: Closing Sell Qty
asianext_asianextderivatives_snapshot_amd_v1_3.closing_sell_qty.display = function(value)
  return "Closing Sell Qty: "..value
end

-- Dissect: Closing Sell Qty
asianext_asianextderivatives_snapshot_amd_v1_3.closing_sell_qty.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.closing_sell_qty.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.closing_sell_qty.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.closing_sell_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.closing_sell_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Size: The contract size by which a price must be adjusted to determine the nominal value
-- of a futures contract

asianext_asianextderivatives_snapshot_amd_v1_3.contract_size = {}

-- Size: Contract Size
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size.size = 8

-- Parse: Contract Size
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size.parse = TvbRange.le_uint64

-- Display: Contract Size
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Size Decimals: Number of decimal places implied in contractSize

asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_decimals = {}

-- Size: Contract Size Decimals
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_decimals.size = 1

-- Parse: Contract Size Decimals
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_decimals.parse = TvbRange.uint

-- Display: Contract Size Decimals
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_decimals.display = function(value)
  return "Contract Size Decimals: "..value
end

-- Dissect: Contract Size Decimals
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_decimals.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_decimals.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_decimals.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.contract_size_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Trading currency for the security

asianext_asianextderivatives_snapshot_amd_v1_3.currency = {}

-- Size: Currency
asianext_asianextderivatives_snapshot_amd_v1_3.currency.size = 3

-- Display: Currency
asianext_asianextderivatives_snapshot_amd_v1_3.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
asianext_asianextderivatives_snapshot_amd_v1_3.currency.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = asianext_asianextderivatives_snapshot_amd_v1_3.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entries: Number of open orders in the book for this security

asianext_asianextderivatives_snapshot_amd_v1_3.entries = {}

-- Size: Entries
asianext_asianextderivatives_snapshot_amd_v1_3.entries.size = 2

-- Parse: Entries
asianext_asianextderivatives_snapshot_amd_v1_3.entries.parse = TvbRange.le_uint

-- Display: Entries
asianext_asianextderivatives_snapshot_amd_v1_3.entries.display = function(value)
  return "Entries: "..value
end

-- Dissect: Entries
asianext_asianextderivatives_snapshot_amd_v1_3.entries.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.entries.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.entries.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.entries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.entries, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Symbol: Exchange symbol for the security

asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol = {}

-- Size: Exchange Symbol
asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.size = 20

-- Display: Exchange Symbol
asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Exchange Symbol: No Value"
  end

  return "Exchange Symbol: "..value
end

-- Dissect: Exchange Symbol
asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.exchange_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exercise Style: The exercise style of the contract

asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style = {}

-- Size: Exercise Style
asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.size = 1

-- Parse: Exercise Style
asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.parse = TvbRange.uint

-- Display: Exercise Style
asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.labels = {
  [1] = "Exercise Style: American (1)",
  [2] = "Exercise Style: European (2)",
  [3] = "Exercise Style: Asian (3)",
  [4] = "Exercise Style: Bermudan (4)",
}

asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.display = function(value)
  return asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.labels[value] or "Exercise Style: Unknown("..value..")"
end

-- Dissect: Exercise Style
asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.exercise_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Indicative auction price. Not applicable to AsiaNext

asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price = {}

-- Size: Indicative Price
asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.size = 8

-- Parse: Indicative Price
asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.translate = function(raw)
  return raw:tonumber()/100000
end

-- Dissect: Indicative Price
asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.size
  local range = buffer(offset, length)
  local raw = asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.parse(range)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.translate(raw)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN for the security. This is not applicable to AsiaNext

asianext_asianextderivatives_snapshot_amd_v1_3.isin = {}

-- Size: Isin
asianext_asianextderivatives_snapshot_amd_v1_3.isin.size = 12

-- Display: Isin
asianext_asianextderivatives_snapshot_amd_v1_3.isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin: No Value"
  end

  return "Isin: "..value
end

-- Dissect: Isin
asianext_asianextderivatives_snapshot_amd_v1_3.isin.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.isin.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = asianext_asianextderivatives_snapshot_amd_v1_3.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size: Lot Size for the security

asianext_asianextderivatives_snapshot_amd_v1_3.lot_size = {}

-- Size: Lot Size
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size.size = 8

-- Parse: Lot Size
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size.parse = TvbRange.le_uint64

-- Display: Lot Size
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size Decimal: Number of decimals implied in lotSize

asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_decimal = {}

-- Size: Lot Size Decimal
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_decimal.size = 1

-- Parse: Lot Size Decimal
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_decimal.parse = TvbRange.uint

-- Display: Lot Size Decimal
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_decimal.display = function(value)
  return "Lot Size Decimal: "..value
end

-- Dissect: Lot Size Decimal
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_decimal.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_decimal.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_decimal.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_decimal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.lot_size_decimal, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date: The date and time a futures instrument will expire. Maturity date is not
-- applicable for perpetual futures. The value is defaulted to 7956835200000000000 in Timestamp
-- format, ie, 2222-02-22T00:00:00.0000000Z

asianext_asianextderivatives_snapshot_amd_v1_3.maturity_date = {}

-- Size: Maturity Date
asianext_asianextderivatives_snapshot_amd_v1_3.maturity_date.size = 8

-- Parse: Maturity Date
asianext_asianextderivatives_snapshot_amd_v1_3.maturity_date.parse = TvbRange.le_uint64

-- Dissect: Maturity Date
asianext_asianextderivatives_snapshot_amd_v1_3.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.maturity_date.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.maturity_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.maturity_date
  if asianext_asianextderivatives_snapshot_amd_v1_3.timestamp_format == 3 then field = omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.maturity_date_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: number of messages (n) in this packet

asianext_asianextderivatives_snapshot_amd_v1_3.message_count = {}

-- Size: Message Count
asianext_asianextderivatives_snapshot_amd_v1_3.message_count.size = 1

-- Parse: Message Count
asianext_asianextderivatives_snapshot_amd_v1_3.message_count.parse = TvbRange.uint

-- Display: Message Count
asianext_asianextderivatives_snapshot_amd_v1_3.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
asianext_asianextderivatives_snapshot_amd_v1_3.message_count.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.message_count.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.message_count.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mic: MIC for the security's market of listing

asianext_asianextderivatives_snapshot_amd_v1_3.mic = {}

-- Size: Mic
asianext_asianextderivatives_snapshot_amd_v1_3.mic.size = 4

-- Display: Mic
asianext_asianextderivatives_snapshot_amd_v1_3.mic.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mic: No Value"
  end

  return "Mic: "..value
end

-- Dissect: Mic
asianext_asianextderivatives_snapshot_amd_v1_3.mic.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.mic.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = asianext_asianextderivatives_snapshot_amd_v1_3.mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Length: Length of market data message, including header

asianext_asianextderivatives_snapshot_amd_v1_3.msg_length = {}

-- Size: Msg Length
asianext_asianextderivatives_snapshot_amd_v1_3.msg_length.size = 1

-- Parse: Msg Length
asianext_asianextderivatives_snapshot_amd_v1_3.msg_length.parse = TvbRange.uint

-- Display: Msg Length
asianext_asianextderivatives_snapshot_amd_v1_3.msg_length.display = function(value)
  return "Msg Length: "..value
end

-- Dissect: Msg Length
asianext_asianextderivatives_snapshot_amd_v1_3.msg_length.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.msg_length.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.msg_length.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.msg_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.msg_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Type: Message type identifier

asianext_asianextderivatives_snapshot_amd_v1_3.msg_type = {}

-- Size: Msg Type
asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.size = 1

-- Parse: Msg Type
asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.parse = TvbRange.uint

-- Display: Msg Type
asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.labels = {
  [10] = "Msg Type: Snapshot Start Message (10)",
  [11] = "Msg Type: Book Status Message (11)",
  [12] = "Msg Type: Book Entry Message (12)",
  [7] = "Msg Type: Tick Table Data Message (7)",
  [8] = "Msg Type: Security Definition Message (8)",
  [30] = "Msg Type: Security Definition Futures Message (30)",
  [32] = "Msg Type: Security Definition Options Message (32)",
  [9] = "Msg Type: Security Status Message (9)",
  [29] = "Msg Type: Sequence Number Reset Message (29)",
}

asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.display = function(value)
  return asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.labels[value] or "Msg Type: Unknown("..value..")"
end

-- Dissect: Msg Type
asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Name: Short name

asianext_asianextderivatives_snapshot_amd_v1_3.name = {}

-- Size: Name
asianext_asianextderivatives_snapshot_amd_v1_3.name.size = 10

-- Display: Name
asianext_asianextderivatives_snapshot_amd_v1_3.name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Name: No Value"
  end

  return "Name: "..value
end

-- Dissect: Name
asianext_asianextderivatives_snapshot_amd_v1_3.name.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = asianext_asianextderivatives_snapshot_amd_v1_3.name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Seq No: Sequence number of the next message published following this message. This value
-- will always be 1

asianext_asianextderivatives_snapshot_amd_v1_3.next_seq_no = {}

-- Size: Next Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.next_seq_no.size = 4

-- Parse: Next Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.next_seq_no.parse = TvbRange.le_uint

-- Display: Next Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.next_seq_no.display = function(value)
  return "Next Seq No: "..value
end

-- Dissect: Next Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.next_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.next_seq_no.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.next_seq_no.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.next_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.next_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: The option type of the contract

asianext_asianextderivatives_snapshot_amd_v1_3.option_type = {}

-- Size: Option Type
asianext_asianextderivatives_snapshot_amd_v1_3.option_type.size = 1

-- Parse: Option Type
asianext_asianextderivatives_snapshot_amd_v1_3.option_type.parse = TvbRange.uint

-- Display: Option Type
asianext_asianextderivatives_snapshot_amd_v1_3.option_type.labels = {
  [1] = "Option Type: Call (1)",
  [2] = "Option Type: Put (2)",
}

asianext_asianextderivatives_snapshot_amd_v1_3.option_type.display = function(value)
  return asianext_asianextderivatives_snapshot_amd_v1_3.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
asianext_asianextderivatives_snapshot_amd_v1_3.option_type.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.option_type.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.option_type.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Ref: Unique order reference number for the session

asianext_asianextderivatives_snapshot_amd_v1_3.order_ref = {}

-- Size: Order Ref
asianext_asianextderivatives_snapshot_amd_v1_3.order_ref.size = 8

-- Parse: Order Ref
asianext_asianextderivatives_snapshot_amd_v1_3.order_ref.parse = TvbRange.le_uint64

-- Display: Order Ref
asianext_asianextderivatives_snapshot_amd_v1_3.order_ref.display = function(value)
  return "Order Ref: "..value
end

-- Dissect: Order Ref
asianext_asianextderivatives_snapshot_amd_v1_3.order_ref.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.order_ref.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.order_ref.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.order_ref.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.order_ref, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The price of the order

asianext_asianextderivatives_snapshot_amd_v1_3.price = {}

-- Size: Price
asianext_asianextderivatives_snapshot_amd_v1_3.price.size = 8

-- Parse: Price
asianext_asianextderivatives_snapshot_amd_v1_3.price.parse = TvbRange.le_uint64

-- Display: Price
asianext_asianextderivatives_snapshot_amd_v1_3.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
asianext_asianextderivatives_snapshot_amd_v1_3.price.translate = function(raw)
  return raw:tonumber()/100000
end

-- Dissect: Price
asianext_asianextderivatives_snapshot_amd_v1_3.price.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.price.size
  local range = buffer(offset, length)
  local raw = asianext_asianextderivatives_snapshot_amd_v1_3.price.parse(range)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.price.translate(raw)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Number of open contracts

asianext_asianextderivatives_snapshot_amd_v1_3.quantity = {}

-- Size: Quantity
asianext_asianextderivatives_snapshot_amd_v1_3.quantity.size = 8

-- Parse: Quantity
asianext_asianextderivatives_snapshot_amd_v1_3.quantity.parse = TvbRange.le_uint64

-- Display: Quantity
asianext_asianextderivatives_snapshot_amd_v1_3.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
asianext_asianextderivatives_snapshot_amd_v1_3.quantity.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.quantity.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.quantity.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Count: Number of securities reported in this snapshot

asianext_asianextderivatives_snapshot_amd_v1_3.security_count = {}

-- Size: Security Count
asianext_asianextderivatives_snapshot_amd_v1_3.security_count.size = 4

-- Parse: Security Count
asianext_asianextderivatives_snapshot_amd_v1_3.security_count.parse = TvbRange.le_uint

-- Display: Security Count
asianext_asianextderivatives_snapshot_amd_v1_3.security_count.display = function(value)
  return "Security Count: "..value
end

-- Dissect: Security Count
asianext_asianextderivatives_snapshot_amd_v1_3.security_count.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.security_count.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.security_count.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.security_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id: Numeric identifier of relevant security

asianext_asianextderivatives_snapshot_amd_v1_3.security_id = {}

-- Size: Security Id
asianext_asianextderivatives_snapshot_amd_v1_3.security_id.size = 4

-- Parse: Security Id
asianext_asianextderivatives_snapshot_amd_v1_3.security_id.parse = TvbRange.le_uint

-- Display: Security Id
asianext_asianextderivatives_snapshot_amd_v1_3.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
asianext_asianextderivatives_snapshot_amd_v1_3.security_id.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.security_id.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.security_id.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seq No: Sequence number of this message in the market data stream for the current trading day

asianext_asianextderivatives_snapshot_amd_v1_3.seq_no = {}

-- Size: Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.seq_no.size = 4

-- Parse: Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.seq_no.parse = TvbRange.le_uint

-- Display: Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.seq_no.display = function(value)
  return "Seq No: "..value
end

-- Dissect: Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.seq_no.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.seq_no.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.seq_no.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Type: Settlement type of the instrument

asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type = {}

-- Size: Settlement Type
asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.size = 1

-- Parse: Settlement Type
asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.parse = TvbRange.uint

-- Display: Settlement Type
asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.labels = {
  [1] = "Settlement Type: Cash (1)",
  [2] = "Settlement Type: Physical (2)",
}

asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.display = function(value)
  return asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.labels[value] or "Settlement Type: Unknown("..value..")"
end

-- Dissect: Settlement Type
asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: 1 = Buy Order, 2 = Sell Order

asianext_asianextderivatives_snapshot_amd_v1_3.side = {}

-- Size: Side
asianext_asianextderivatives_snapshot_amd_v1_3.side.size = 1

-- Parse: Side
asianext_asianextderivatives_snapshot_amd_v1_3.side.parse = TvbRange.uint

-- Display: Side
asianext_asianextderivatives_snapshot_amd_v1_3.side.labels = {
  [1] = "Side: Buy Order (1)",
  [2] = "Side: Sell Order (2)",
}

asianext_asianextderivatives_snapshot_amd_v1_3.side.display = function(value)
  return asianext_asianextderivatives_snapshot_amd_v1_3.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
asianext_asianextderivatives_snapshot_amd_v1_3.side.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.side.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.side.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stream Seq No: The sequence number of the last message in the continuous stream which relates to
-- this snapshot

asianext_asianextderivatives_snapshot_amd_v1_3.stream_seq_no = {}

-- Size: Stream Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.stream_seq_no.size = 4

-- Parse: Stream Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.stream_seq_no.parse = TvbRange.le_uint

-- Display: Stream Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.stream_seq_no.display = function(value)
  return "Stream Seq No: "..value
end

-- Dissect: Stream Seq No
asianext_asianextderivatives_snapshot_amd_v1_3.stream_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.stream_seq_no.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.stream_seq_no.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.stream_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.stream_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: The strike price of the contract

asianext_asianextderivatives_snapshot_amd_v1_3.strike_price = {}

-- Size: Strike Price
asianext_asianextderivatives_snapshot_amd_v1_3.strike_price.size = 8

-- Parse: Strike Price
asianext_asianextderivatives_snapshot_amd_v1_3.strike_price.parse = TvbRange.le_uint64

-- Display: Strike Price
asianext_asianextderivatives_snapshot_amd_v1_3.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
asianext_asianextderivatives_snapshot_amd_v1_3.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.strike_price.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.strike_price.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Threshold: The price threshold at which this tick data applies

asianext_asianextderivatives_snapshot_amd_v1_3.threshold = {}

-- Size: Threshold
asianext_asianextderivatives_snapshot_amd_v1_3.threshold.size = 8

-- Parse: Threshold
asianext_asianextderivatives_snapshot_amd_v1_3.threshold.parse = TvbRange.le_uint64

-- Display: Threshold
asianext_asianextderivatives_snapshot_amd_v1_3.threshold.display = function(value)
  return "Threshold: "..value
end

-- Translate: Threshold
asianext_asianextderivatives_snapshot_amd_v1_3.threshold.translate = function(raw)
  return raw:tonumber()/100000
end

-- Dissect: Threshold
asianext_asianextderivatives_snapshot_amd_v1_3.threshold.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.threshold.size
  local range = buffer(offset, length)
  local raw = asianext_asianextderivatives_snapshot_amd_v1_3.threshold.parse(range)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.threshold.translate(raw)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.threshold.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.threshold, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size: The tick size (price increment)

asianext_asianextderivatives_snapshot_amd_v1_3.tick_size = {}

-- Size: Tick Size
asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.size = 8

-- Parse: Tick Size
asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.parse = TvbRange.le_uint64

-- Display: Tick Size
asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Translate: Tick Size
asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.translate = function(raw)
  return raw:tonumber()/100000
end

-- Dissect: Tick Size
asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.size
  local range = buffer(offset, length)
  local raw = asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.parse(range)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.translate(raw)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Table Id: Numeric identifier for this tick table or static tick

asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id = {}

-- Size: Tick Table Id
asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.size = 1

-- Parse: Tick Table Id
asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.parse = TvbRange.uint

-- Display: Tick Table Id
asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.display = function(value)
  return "Tick Table Id: "..value
end

-- Dissect: Tick Table Id
asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.tick_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Timestamp of this snapshot

asianext_asianextderivatives_snapshot_amd_v1_3.timestamp = {}

-- Size: Timestamp
asianext_asianextderivatives_snapshot_amd_v1_3.timestamp.size = 8

-- Parse: Timestamp
asianext_asianextderivatives_snapshot_amd_v1_3.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
asianext_asianextderivatives_snapshot_amd_v1_3.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.timestamp.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.timestamp
  if asianext_asianextderivatives_snapshot_amd_v1_3.timestamp_format == 3 then field = omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading Phase: 1= Continuous trading

asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase = {}

-- Size: Trading Phase
asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.size = 1

-- Parse: Trading Phase
asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.parse = TvbRange.uint

-- Display: Trading Phase
asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.labels = {
  [1] = "Trading Phase: Continuous Trading (1)",
}

asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.display = function(value)
  return asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.labels[value] or "Trading Phase: Unknown("..value..")"
end

-- Dissect: Trading Phase
asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.trading_phase, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: See Security Status message

asianext_asianextderivatives_snapshot_amd_v1_3.trading_status = {}

-- Size: Trading Status
asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.size = 1

-- Parse: Trading Status
asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.parse = TvbRange.uint

-- Display: Trading Status
asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.labels = {
  [1] = "Trading Status: Active (1)",
  [2] = "Trading Status: Halted (2)",
  [3] = "Trading Status: Suspended (3)",
}

asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.display = function(value)
  return asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Umtf: This is used to represent the exchange Symbol

asianext_asianextderivatives_snapshot_amd_v1_3.umtf = {}

-- Size: Umtf
asianext_asianextderivatives_snapshot_amd_v1_3.umtf.size = 6

-- Display: Umtf
asianext_asianextderivatives_snapshot_amd_v1_3.umtf.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Umtf: No Value"
  end

  return "Umtf: "..value
end

-- Dissect: Umtf
asianext_asianextderivatives_snapshot_amd_v1_3.umtf.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.umtf.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = asianext_asianextderivatives_snapshot_amd_v1_3.umtf.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.umtf, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: The asset or security on which the contract is based

asianext_asianextderivatives_snapshot_amd_v1_3.underlying = {}

-- Size: Underlying
asianext_asianextderivatives_snapshot_amd_v1_3.underlying.size = 20

-- Display: Underlying
asianext_asianextderivatives_snapshot_amd_v1_3.underlying.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying: No Value"
  end

  return "Underlying: "..value
end

-- Dissect: Underlying
asianext_asianextderivatives_snapshot_amd_v1_3.underlying.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_snapshot_amd_v1_3.underlying.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = asianext_asianextderivatives_snapshot_amd_v1_3.underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.underlying, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect AsiaNext AsiaNextDerivatives Snapshot Amd 1.3
-----------------------------------------------------------------------

-- ***********************************************************************
-- Sequence Number Reset Message: The Sequence Number Reset is published when AsiaNext initiates a
-- seqNo reset.

asianext_asianextderivatives_snapshot_amd_v1_3.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
asianext_asianextderivatives_snapshot_amd_v1_3.sequence_number_reset_message.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.next_seq_no.size

-- Display: Sequence Number Reset Message
asianext_asianextderivatives_snapshot_amd_v1_3.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
asianext_asianextderivatives_snapshot_amd_v1_3.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Next Seq No: u32
  index, next_seq_no = asianext_asianextderivatives_snapshot_amd_v1_3.next_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
asianext_asianextderivatives_snapshot_amd_v1_3.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Flags: Market status flags

asianext_asianextderivatives_snapshot_amd_v1_3.market_flags = {}

-- Size: Market Flags
asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.size = 1

-- Parse: Market Flags
asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.parse = TvbRange.le_uint

-- Display: Market Flags
asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Trading flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Trading"
  end
  -- Is Mac Open flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Mac Open"
  end
  -- Is Mac Run flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Mac Run"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Flags
asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.bits = function(range, value, packet, parent)

  -- Trading: 1 Bit Enum with 2 values
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.trading, range, value)

  -- Mac Open: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.mac_open, range, value)

  -- Mac Run: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.mac_run, range, value)

  -- Unused 5: 5 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.unused_5, range, value)
end

-- Dissect: Market Flags
asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.dissect = function(buffer, offset, packet, parent)
  local size = asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.size
  local range = buffer(offset, size)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.market_flags, range, display)

  if show.structs then
    asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Security Status Message: The Security Status message is published when the trading status of a
-- security changes or when there is a change to the status of the market on AsiaNext to which the
-- security belongs.

asianext_asianextderivatives_snapshot_amd_v1_3.security_status_message = {}

-- Size: Security Status Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_status_message.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.security_id.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.timestamp.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.size

-- Display: Security Status Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: u32
  index, security_id = asianext_asianextderivatives_snapshot_amd_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Trading Status: u8
  index, trading_status = asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.dissect(buffer, index, packet, parent)

  -- Market Flags: Struct of 4 fields
  index, market_flags = asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = asianext_asianextderivatives_snapshot_amd_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Trading Phase: u8
  index, trading_phase = asianext_asianextderivatives_snapshot_amd_v1_3.trading_phase.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_status_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Contract Size Composite: Contract size scaled at runtime by contractSizeDecimals

asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite = {}

-- Size: Contract Size Composite
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.contract_size.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_decimals.size

-- Display: Contract Size Composite
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Contract Size Composite
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Contract Size: u64
  index, contract_size = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size.dissect(buffer, index, packet, parent)

  -- Contract Size Decimals: u8
  index, contract_size_decimals = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_decimals.dissect(buffer, index, packet, parent)

  -- Composite value
  local contract_size_composite = contract_size:tonumber() / 10 ^ contract_size_decimals

  return index, contract_size_composite
end

-- Dissect: Contract Size Composite
asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.contract_size_composite, buffer(offset, 0))
    local index, value = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Lot Size Composite: Lot size scaled at runtime by lotSizeDecimal

asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite = {}

-- Size: Lot Size Composite
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.lot_size.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_decimal.size

-- Display: Lot Size Composite
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Lot Size Composite
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Lot Size: u64
  index, lot_size = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size.dissect(buffer, index, packet, parent)

  -- Lot Size Decimal: u8
  index, lot_size_decimal = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_decimal.dissect(buffer, index, packet, parent)

  -- Composite value
  local lot_size_composite = lot_size:tonumber() / 10 ^ lot_size_decimal

  return index, lot_size_composite
end

-- Dissect: Lot Size Composite
asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.lot_size_composite, buffer(offset, 0))
    local index, value = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Flags: Options security flags

asianext_asianextderivatives_snapshot_amd_v1_3.options_flags = {}

-- Size: Options Flags
asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.size = 2

-- Parse: Options Flags
asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.parse = TvbRange.le_uint

-- Display: Options Flags
asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Test Stock flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Test Stock"
  end
  -- Is Illiquid flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Illiquid"
  end
  -- Is Live flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Live"
  end
  -- Is Underlying Flag flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Underlying Flag"
  end
  -- Is Rfq Only flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Rfq Only"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Options Flags
asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.bits = function(range, value, packet, parent)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.unused_1, range, value)

  -- Test Stock: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.test_stock, range, value)

  -- Illiquid: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.illiquid, range, value)

  -- Live: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.live, range, value)

  -- Second Unused 1: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.second_unused_1, range, value)

  -- Underlying Flag: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.underlying_flag, range, value)

  -- Rfq Only: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.rfq_only, range, value)

  -- Unused 9: 9 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.unused_9, range, value)
end

-- Dissect: Options Flags
asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.dissect = function(buffer, offset, packet, parent)
  local size = asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.size
  local range = buffer(offset, size)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.options_flags, range, display)

  if show.structs then
    asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Security Definition Options Message: Security Definition messages are published to identify the
-- Option securities traded on AsiaNext.

asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_options_message = {}

-- Size: Security Definition Options Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_options_message.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.security_id.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.umtf.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.isin.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.currency.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.mic.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.maturity_date.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.underlying.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.option_type.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.strike_price.size

-- Display: Security Definition Options Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_options_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Options Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_options_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: u32
  index, security_id = asianext_asianextderivatives_snapshot_amd_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Umtf: char(6)
  index, umtf = asianext_asianextderivatives_snapshot_amd_v1_3.umtf.dissect(buffer, index, packet, parent)

  -- Isin: char(12)
  index, isin = asianext_asianextderivatives_snapshot_amd_v1_3.isin.dissect(buffer, index, packet, parent)

  -- Currency: char(3)
  index, currency = asianext_asianextderivatives_snapshot_amd_v1_3.currency.dissect(buffer, index, packet, parent)

  -- Mic: char(4)
  index, mic = asianext_asianextderivatives_snapshot_amd_v1_3.mic.dissect(buffer, index, packet, parent)

  -- Tick Table Id: u8
  index, tick_table_id = asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.dissect(buffer, index, packet, parent)

  -- Options Flags: Struct of 8 fields
  index, options_flags = asianext_asianextderivatives_snapshot_amd_v1_3.options_flags.dissect(buffer, index, packet, parent)

  -- Exchange Symbol: char(20)
  index, exchange_symbol = asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.dissect(buffer, index, packet, parent)

  -- Lot Size Composite: Struct of 2 fields
  index, lot_size_composite = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.dissect(buffer, index, packet, parent)

  -- Maturity Date: Timestamp
  index, maturity_date = asianext_asianextderivatives_snapshot_amd_v1_3.maturity_date.dissect(buffer, index, packet, parent)

  -- Settlement Type: u8
  index, settlement_type = asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.dissect(buffer, index, packet, parent)

  -- Contract Size Composite: Struct of 2 fields
  index, contract_size_composite = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.dissect(buffer, index, packet, parent)

  -- Underlying: char (20)
  index, underlying = asianext_asianextderivatives_snapshot_amd_v1_3.underlying.dissect(buffer, index, packet, parent)

  -- Option Type: u8
  index, option_type = asianext_asianextderivatives_snapshot_amd_v1_3.option_type.dissect(buffer, index, packet, parent)

  -- Exercise Style: u8
  index, exercise_style = asianext_asianextderivatives_snapshot_amd_v1_3.exercise_style.dissect(buffer, index, packet, parent)

  -- Strike Price: u64
  index, strike_price = asianext_asianextderivatives_snapshot_amd_v1_3.strike_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Options Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_options_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_definition_options_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_options_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_options_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_options_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Futures Flags: Futures security flags

asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags = {}

-- Size: Futures Flags
asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.size = 2

-- Parse: Futures Flags
asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.parse = TvbRange.le_uint

-- Display: Futures Flags
asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Mac Enabled flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Mac Enabled"
  end
  -- Is Test Stock flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Test Stock"
  end
  -- Is Illiquid flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Illiquid"
  end
  -- Is Live flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Live"
  end
  -- Is Underlying Flag flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Underlying Flag"
  end
  -- Is Rfq Only flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Rfq Only"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Futures Flags
asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.bits = function(range, value, packet, parent)

  -- Mac Enabled: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.mac_enabled, range, value)

  -- Test Stock: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.test_stock, range, value)

  -- Illiquid: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.illiquid, range, value)

  -- Live: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.live, range, value)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.unused_1, range, value)

  -- Underlying Flag: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.underlying_flag, range, value)

  -- Rfq Only: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.rfq_only, range, value)

  -- Unused 9: 9 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.unused_9, range, value)
end

-- Dissect: Futures Flags
asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.dissect = function(buffer, offset, packet, parent)
  local size = asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.size
  local range = buffer(offset, size)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.futures_flags, range, display)

  if show.structs then
    asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Security Definition Futures Message: Security Definition messages are published to identify the
-- Futures securities traded on AsiaNext.

asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_futures_message = {}

-- Size: Security Definition Futures Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_futures_message.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.security_id.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.umtf.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.isin.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.currency.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.mic.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.maturity_date.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.underlying.size

-- Display: Security Definition Futures Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_futures_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Futures Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_futures_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: u32
  index, security_id = asianext_asianextderivatives_snapshot_amd_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Umtf: char(6)
  index, umtf = asianext_asianextderivatives_snapshot_amd_v1_3.umtf.dissect(buffer, index, packet, parent)

  -- Isin: char(12)
  index, isin = asianext_asianextderivatives_snapshot_amd_v1_3.isin.dissect(buffer, index, packet, parent)

  -- Currency: char(3)
  index, currency = asianext_asianextderivatives_snapshot_amd_v1_3.currency.dissect(buffer, index, packet, parent)

  -- Mic: char(4)
  index, mic = asianext_asianextderivatives_snapshot_amd_v1_3.mic.dissect(buffer, index, packet, parent)

  -- Tick Table Id: u8
  index, tick_table_id = asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.dissect(buffer, index, packet, parent)

  -- Futures Flags: Struct of 8 fields
  index, futures_flags = asianext_asianextderivatives_snapshot_amd_v1_3.futures_flags.dissect(buffer, index, packet, parent)

  -- Exchange Symbol: char(20)
  index, exchange_symbol = asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.dissect(buffer, index, packet, parent)

  -- Lot Size Composite: Struct of 2 fields
  index, lot_size_composite = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.dissect(buffer, index, packet, parent)

  -- Maturity Date: Timestamp
  index, maturity_date = asianext_asianextderivatives_snapshot_amd_v1_3.maturity_date.dissect(buffer, index, packet, parent)

  -- Settlement Type: u8
  index, settlement_type = asianext_asianextderivatives_snapshot_amd_v1_3.settlement_type.dissect(buffer, index, packet, parent)

  -- Contract Size Composite: Struct of 2 fields
  index, contract_size_composite = asianext_asianextderivatives_snapshot_amd_v1_3.contract_size_composite.dissect(buffer, index, packet, parent)

  -- Underlying: char (20)
  index, underlying = asianext_asianextderivatives_snapshot_amd_v1_3.underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Futures Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_futures_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_definition_futures_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_futures_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_futures_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_futures_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flags: Security flags

asianext_asianextderivatives_snapshot_amd_v1_3.flags = {}

-- Size: Flags
asianext_asianextderivatives_snapshot_amd_v1_3.flags.size = 2

-- Parse: Flags
asianext_asianextderivatives_snapshot_amd_v1_3.flags.parse = TvbRange.le_uint

-- Display: Flags
asianext_asianextderivatives_snapshot_amd_v1_3.flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Mac Enabled flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Mac Enabled"
  end
  -- Is Test Stock flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Test Stock"
  end
  -- Is Illiquid flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Illiquid"
  end
  -- Is Live flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Live"
  end
  -- Is Aod Enabled flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Aod Enabled"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags
asianext_asianextderivatives_snapshot_amd_v1_3.flags.bits = function(range, value, packet, parent)

  -- Mac Enabled: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.mac_enabled, range, value)

  -- Test Stock: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.test_stock, range, value)

  -- Illiquid: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.illiquid, range, value)

  -- Live: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.live, range, value)

  -- Aod Enabled: 1 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.aod_enabled, range, value)

  -- Unused 11: 11 Bit
  tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.unused_11, range, value)
end

-- Dissect: Flags
asianext_asianextderivatives_snapshot_amd_v1_3.flags.dissect = function(buffer, offset, packet, parent)
  local size = asianext_asianextderivatives_snapshot_amd_v1_3.flags.size
  local range = buffer(offset, size)
  local value = asianext_asianextderivatives_snapshot_amd_v1_3.flags.parse(range)
  local display = asianext_asianextderivatives_snapshot_amd_v1_3.flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.flags, range, display)

  if show.structs then
    asianext_asianextderivatives_snapshot_amd_v1_3.flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Security Definition Message: Security Definition messages are published to identify the
-- securities traded on AsiaNext.

asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_message = {}

-- Size: Security Definition Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_message.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.security_id.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.umtf.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.isin.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.currency.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.mic.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.flags.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.size

-- Display: Security Definition Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: u32
  index, security_id = asianext_asianextderivatives_snapshot_amd_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Umtf: char(6)
  index, umtf = asianext_asianextderivatives_snapshot_amd_v1_3.umtf.dissect(buffer, index, packet, parent)

  -- Isin: char(12)
  index, isin = asianext_asianextderivatives_snapshot_amd_v1_3.isin.dissect(buffer, index, packet, parent)

  -- Currency: char(3)
  index, currency = asianext_asianextderivatives_snapshot_amd_v1_3.currency.dissect(buffer, index, packet, parent)

  -- Mic: char(4)
  index, mic = asianext_asianextderivatives_snapshot_amd_v1_3.mic.dissect(buffer, index, packet, parent)

  -- Tick Table Id: u8
  index, tick_table_id = asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 6 fields
  index, flags = asianext_asianextderivatives_snapshot_amd_v1_3.flags.dissect(buffer, index, packet, parent)

  -- Exchange Symbol: char(20)
  index, exchange_symbol = asianext_asianextderivatives_snapshot_amd_v1_3.exchange_symbol.dissect(buffer, index, packet, parent)

  -- Lot Size Composite: Struct of 2 fields
  index, lot_size_composite = asianext_asianextderivatives_snapshot_amd_v1_3.lot_size_composite.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Message
asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.security_definition_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tick Table Data Message: A series of Tick Table Data messages are published to specify the
-- dynamic tick tables and static ticks that apply to the securities traded on AsiaNext.

asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_data_message = {}

-- Size: Tick Table Data Message
asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_data_message.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.name.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.threshold.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.size

-- Display: Tick Table Data Message
asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tick Table Data Message
asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tick Table Id: u8
  index, tick_table_id = asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_id.dissect(buffer, index, packet, parent)

  -- Name: char(10)
  index, name = asianext_asianextderivatives_snapshot_amd_v1_3.name.dissect(buffer, index, packet, parent)

  -- Threshold: u64
  index, threshold = asianext_asianextderivatives_snapshot_amd_v1_3.threshold.dissect(buffer, index, packet, parent)

  -- Tick Size: Price
  index, tick_size = asianext_asianextderivatives_snapshot_amd_v1_3.tick_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tick Table Data Message
asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.tick_table_data_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Book Entry Message: An appropriate number of Book Entry messages is published after each Book
-- Status message to provide details of each order and allow the book to be built.

asianext_asianextderivatives_snapshot_amd_v1_3.book_entry_message = {}

-- Size: Book Entry Message
asianext_asianextderivatives_snapshot_amd_v1_3.book_entry_message.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.security_id.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.side.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.quantity.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.price.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.order_ref.size

-- Display: Book Entry Message
asianext_asianextderivatives_snapshot_amd_v1_3.book_entry_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Book Entry Message
asianext_asianextderivatives_snapshot_amd_v1_3.book_entry_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: u32
  index, security_id = asianext_asianextderivatives_snapshot_amd_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Side: u8
  index, side = asianext_asianextderivatives_snapshot_amd_v1_3.side.dissect(buffer, index, packet, parent)

  -- Quantity: u64
  index, quantity = asianext_asianextderivatives_snapshot_amd_v1_3.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asianext_asianextderivatives_snapshot_amd_v1_3.price.dissect(buffer, index, packet, parent)

  -- Order Ref: u64
  index, order_ref = asianext_asianextderivatives_snapshot_amd_v1_3.order_ref.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Book Entry Message
asianext_asianextderivatives_snapshot_amd_v1_3.book_entry_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.book_entry_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.book_entry_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.book_entry_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.book_entry_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Book Status Message: A Book Status message is published to report the trading and market status
-- of each security and the number of open orders on the order book for the security at the time of
-- the snapshot.

asianext_asianextderivatives_snapshot_amd_v1_3.book_status_message = {}

-- Size: Book Status Message
asianext_asianextderivatives_snapshot_amd_v1_3.book_status_message.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.security_id.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.entries.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.closing_buy_qty.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.closing_sell_qty.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.size

-- Display: Book Status Message
asianext_asianextderivatives_snapshot_amd_v1_3.book_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Book Status Message
asianext_asianextderivatives_snapshot_amd_v1_3.book_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: u32
  index, security_id = asianext_asianextderivatives_snapshot_amd_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Trading Status: u8
  index, trading_status = asianext_asianextderivatives_snapshot_amd_v1_3.trading_status.dissect(buffer, index, packet, parent)

  -- Market Flags: Struct of 4 fields
  index, market_flags = asianext_asianextderivatives_snapshot_amd_v1_3.market_flags.dissect(buffer, index, packet, parent)

  -- Entries: u16
  index, entries = asianext_asianextderivatives_snapshot_amd_v1_3.entries.dissect(buffer, index, packet, parent)

  -- Closing Buy Qty: u64
  index, closing_buy_qty = asianext_asianextderivatives_snapshot_amd_v1_3.closing_buy_qty.dissect(buffer, index, packet, parent)

  -- Closing Sell Qty: u64
  index, closing_sell_qty = asianext_asianextderivatives_snapshot_amd_v1_3.closing_sell_qty.dissect(buffer, index, packet, parent)

  -- Indicative Price: u64
  index, indicative_price = asianext_asianextderivatives_snapshot_amd_v1_3.indicative_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Book Status Message
asianext_asianextderivatives_snapshot_amd_v1_3.book_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.book_status_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.book_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.book_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.book_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Start Message: A Snapshot Start message is published as the first message in a snapshot
-- to identify the sequence number in the continuous stream that this snapshot relates to.

asianext_asianextderivatives_snapshot_amd_v1_3.snapshot_start_message = {}

-- Size: Snapshot Start Message
asianext_asianextderivatives_snapshot_amd_v1_3.snapshot_start_message.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.stream_seq_no.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.security_count.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.timestamp.size

-- Display: Snapshot Start Message
asianext_asianextderivatives_snapshot_amd_v1_3.snapshot_start_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Start Message
asianext_asianextderivatives_snapshot_amd_v1_3.snapshot_start_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Seq No: u32
  index, stream_seq_no = asianext_asianextderivatives_snapshot_amd_v1_3.stream_seq_no.dissect(buffer, index, packet, parent)

  -- Security Count: u32
  index, security_count = asianext_asianextderivatives_snapshot_amd_v1_3.security_count.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = asianext_asianextderivatives_snapshot_amd_v1_3.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Start Message
asianext_asianextderivatives_snapshot_amd_v1_3.snapshot_start_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.snapshot_start_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.snapshot_start_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.snapshot_start_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.snapshot_start_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

asianext_asianextderivatives_snapshot_amd_v1_3.payload = {}

-- Dispatch: Payload
asianext_asianextderivatives_snapshot_amd_v1_3.payload.dispatch = {
  [10] = asianext_asianextderivatives_snapshot_amd_v1_3.snapshot_start_message.dissect,
  [11] = asianext_asianextderivatives_snapshot_amd_v1_3.book_status_message.dissect,
  [12] = asianext_asianextderivatives_snapshot_amd_v1_3.book_entry_message.dissect,
  [7] = asianext_asianextderivatives_snapshot_amd_v1_3.tick_table_data_message.dissect,
  [8] = asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_message.dissect,
  [30] = asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_futures_message.dissect,
  [32] = asianext_asianextderivatives_snapshot_amd_v1_3.security_definition_options_message.dissect,
  [9] = asianext_asianextderivatives_snapshot_amd_v1_3.security_status_message.dissect,
  [29] = asianext_asianextderivatives_snapshot_amd_v1_3.sequence_number_reset_message.dissect,
}

-- Dissect: Payload
asianext_asianextderivatives_snapshot_amd_v1_3.payload.dissect = function(buffer, offset, packet, parent, msg_type)
  local dissect = asianext_asianextderivatives_snapshot_amd_v1_3.payload.dispatch[msg_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Aquis market data message header

asianext_asianextderivatives_snapshot_amd_v1_3.message_header = {}

-- Size: Message Header
asianext_asianextderivatives_snapshot_amd_v1_3.message_header.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.msg_length.size + 
  asianext_asianextderivatives_snapshot_amd_v1_3.seq_no.size

-- Display: Message Header
asianext_asianextderivatives_snapshot_amd_v1_3.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
asianext_asianextderivatives_snapshot_amd_v1_3.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Type: u8
  index, msg_type = asianext_asianextderivatives_snapshot_amd_v1_3.msg_type.dissect(buffer, index, packet, parent)

  -- Msg Length: u8
  index, msg_length = asianext_asianextderivatives_snapshot_amd_v1_3.msg_length.dissect(buffer, index, packet, parent)

  -- Seq No: u32
  index, seq_no = asianext_asianextderivatives_snapshot_amd_v1_3.seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
asianext_asianextderivatives_snapshot_amd_v1_3.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.message_header, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Aquis Amd Message

asianext_asianextderivatives_snapshot_amd_v1_3.message = {}

-- Display: Message
asianext_asianextderivatives_snapshot_amd_v1_3.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
asianext_asianextderivatives_snapshot_amd_v1_3.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 3 fields
  index, message_header = asianext_asianextderivatives_snapshot_amd_v1_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type
  local msg_type = buffer(index - 6, 1):uint()

  -- Payload: Runtime Type with 9 branches
  index = asianext_asianextderivatives_snapshot_amd_v1_3.payload.dissect(buffer, index, packet, parent, msg_type)

  return index
end

-- Dissect: Message
asianext_asianextderivatives_snapshot_amd_v1_3.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(asianext_asianextderivatives_snapshot_amd_v1_3.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_asianext_asianextderivatives_snapshot_amd_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(asianext_asianextderivatives_snapshot_amd_v1_3.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_asianext_asianextderivatives_snapshot_amd_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet Header: Aquis udp packet header

asianext_asianextderivatives_snapshot_amd_v1_3.packet_header = {}

-- Size: Packet Header
asianext_asianextderivatives_snapshot_amd_v1_3.packet_header.size =
  asianext_asianextderivatives_snapshot_amd_v1_3.message_count.size

-- Display: Packet Header
asianext_asianextderivatives_snapshot_amd_v1_3.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
asianext_asianextderivatives_snapshot_amd_v1_3.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Count: u8
  index, message_count = asianext_asianextderivatives_snapshot_amd_v1_3.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
asianext_asianextderivatives_snapshot_amd_v1_3.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3.fields.packet_header, buffer(offset, 0))
    local index = asianext_asianextderivatives_snapshot_amd_v1_3.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_snapshot_amd_v1_3.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_snapshot_amd_v1_3.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Aquis Udp Packet

asianext_asianextderivatives_snapshot_amd_v1_3.packet = {}

-- Verify required size of Udp packet
asianext_asianextderivatives_snapshot_amd_v1_3.packet.requiredsize = function(buffer)
  return buffer:len() >= asianext_asianextderivatives_snapshot_amd_v1_3.packet_header.size
end

-- Dissect Packet
asianext_asianextderivatives_snapshot_amd_v1_3.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 1 fields
  index, packet_header = asianext_asianextderivatives_snapshot_amd_v1_3.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 1, 1):uint()

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Msg Length
    local msg_length = buffer(index + 1, 1):uint()

    -- Runtime Size Of: Message
    index, message = asianext_asianextderivatives_snapshot_amd_v1_3.message.dissect(buffer, index, packet, parent, msg_length, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_asianext_asianextderivatives_snapshot_amd_v1_3.init()
end

-- Dissector for AsiaNext AsiaNextDerivatives Snapshot Amd 1.3
function omi_asianext_asianextderivatives_snapshot_amd_v1_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_asianext_asianextderivatives_snapshot_amd_v1_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_asianext_asianextderivatives_snapshot_amd_v1_3, buffer(), omi_asianext_asianextderivatives_snapshot_amd_v1_3.description, "("..buffer:len().." Bytes)")
  return asianext_asianextderivatives_snapshot_amd_v1_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
asianext_asianextderivatives_snapshot_amd_v1_3.packet.fingerprint = function(buffer)
  if buffer:len() < 2 then
    return false
  end

  local msg_type = buffer(1, 1):uint()

  -- Snapshot Start Message
  if msg_type == 10 then
    return true
  end

  -- Book Status Message
  if msg_type == 11 then
    return true
  end

  -- Book Entry Message
  if msg_type == 12 then
    return true
  end

  -- Tick Table Data Message
  if msg_type == 7 then
    return true
  end

  -- Security Definition Message
  if msg_type == 8 then
    return true
  end

  -- Security Definition Futures Message
  if msg_type == 30 then
    return true
  end

  -- Security Definition Options Message
  if msg_type == 32 then
    return true
  end

  -- Security Status Message
  if msg_type == 9 then
    return true
  end

  -- Sequence Number Reset Message
  if msg_type == 29 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for AsiaNext AsiaNextDerivatives Snapshot Amd 1.3 (Udp)
local function omi_asianext_asianextderivatives_snapshot_amd_v1_3_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not asianext_asianextderivatives_snapshot_amd_v1_3.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not asianext_asianextderivatives_snapshot_amd_v1_3.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_asianext_asianextderivatives_snapshot_amd_v1_3
  omi_asianext_asianextderivatives_snapshot_amd_v1_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for AsiaNext AsiaNextDerivatives Snapshot Amd 1.3
omi_asianext_asianextderivatives_snapshot_amd_v1_3:register_heuristic("udp", omi_asianext_asianextderivatives_snapshot_amd_v1_3_udp_heuristic)

-- Register AsiaNext AsiaNextDerivatives Snapshot Amd 1.3 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_asianext_asianextderivatives_snapshot_amd_v1_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: AsiaNext
--   Version: 1.3
--   Date: Friday, November 6, 2026
--   Specification: AsiaNext-Market-Data-Technical-Specification-v1.3.pdf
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
