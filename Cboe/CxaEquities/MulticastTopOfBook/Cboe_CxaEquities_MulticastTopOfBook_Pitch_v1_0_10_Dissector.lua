-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10 Protocol
local omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10 = Proto("Omi.Cboe.CxaEquities.MulticastTopOfBook.Pitch.v1.0.10", "Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10")

-- Protocol table
local cboe_cxaequities_multicasttopofbook_pitch_v1_0_10 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10 Fields
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.ask_price = ProtoField.new("Ask Price", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.askprice", ftypes.DOUBLE, nil, nil, nil, "Ask price.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.ask_quantity = ProtoField.new("Ask Quantity", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.askquantity", ftypes.UINT32, nil, nil, nil, "Number of shares on the ask side of the inside book. May be zero if only undisclosed orders exist on the inside book.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.auction_type = ProtoField.new("Auction Type", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.auctiontype", ftypes.STRING, nil, nil, nil, "Auction type.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.bid_price = ProtoField.new("Bid Price", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.bidprice", ftypes.DOUBLE, nil, nil, nil, "Bid price.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.bid_quantity = ProtoField.new("Bid Quantity", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.bidquantity", ftypes.UINT32, nil, nil, nil, "Number of shares on the bid side of the inside book. May be zero if only undisclosed orders exist on the inside book.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.buy_shares = ProtoField.new("Buy Shares", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.buyshares", ftypes.UINT32, nil, nil, nil, "Number of shares on buy side eligible to trade at the auction indicative price.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.contra_pid = ProtoField.new("Contra Pid", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.contrapid", ftypes.STRING, nil, nil, nil, "Contra Participant ID (right padded with spaces). Blank (spaces) if not attributed.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.execution_id = ProtoField.new("Execution Id", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.executionid", ftypes.UINT64, nil, nil, nil, "CXA generated day-unique execution identifier of this trade. Execution Id is also referenced in trade breaks.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.flags = ProtoField.new("Flags", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.flags", ftypes.STRING, nil, nil, nil, "Trade flags.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Indicative Auction Price at which the continuous book would match.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.length = ProtoField.new("Length", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.market_id_code = ProtoField.new("Market Id Code", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.marketidcode", ftypes.STRING, nil, nil, nil, "Market Identifier Code (right padded with spaces).")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_count = ProtoField.new("Message Count", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_length = ProtoField.new("Message Length", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_type = ProtoField.new("Message Type", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.pid = ProtoField.new("Pid", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.pid", ftypes.STRING, nil, nil, nil, "Participant ID (right padded with spaces). Blank (spaces) if not attributed.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.price = ProtoField.new("Price", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.price", ftypes.DOUBLE, nil, nil, nil, "Price of the update.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.quantity = ProtoField.new("Quantity", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.quantity", ftypes.UINT32, nil, nil, nil, "Number of shares on the inside book. May be zero if only undisclosed orders exist on the inside book.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.reserved1", ftypes.UINT8, nil, nil, nil, "Reserved (undefined).")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.reserved_4 = ProtoField.new("Reserved 4", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.reserved4", ftypes.UINT32, nil, nil, nil, "Reserved (undefined).")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.secondreserved1", ftypes.UINT8, nil, nil, nil, "Reserved (undefined).")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.sell_shares = ProtoField.new("Sell Shares", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.sellshares", ftypes.UINT32, nil, nil, nil, "Number of shares on sell side eligible to trade at the auction indicative price.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.sequence = ProtoField.new("Sequence", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.shares = ProtoField.new("Shares", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.shares", ftypes.UINT32, nil, nil, nil, "Cumulative number of shares executed during the auction.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.side = ProtoField.new("Side", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.side", ftypes.STRING, nil, nil, nil, "Side of the update.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.symbol = ProtoField.new("Symbol", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.symbol", ftypes.STRING, nil, nil, nil, "Symbol (right padded with spaces).")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.timestamp_utc = ProtoField.new("Timestamp", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Nanoseconds since epoch.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.timestamp = ProtoField.new("Timestamp", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Nanoseconds since epoch.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.total_volume = ProtoField.new("Total Volume", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.totalvolume", ftypes.UINT32, nil, nil, nil, "Total number of shares executed on the CXA book, or off-exchange reported trades, for the symbol on the current business day (may decrease if the Flags field indicates a trade break).")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_break = ProtoField.new("Trade Break", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.tradebreak", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "0 = Normal trade, 1 = Trade break.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_designation = ProtoField.new("Trade Designation", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.tradedesignation", ftypes.STRING, nil, nil, nil, "Trade designation. Valid only for on-exchange executions, space otherwise.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_from_converted_order = ProtoField.new("Trade From Converted Order", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.tradefromconvertedorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "0 = Normal trade, 1 = Trade from converted order.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_report_type = ProtoField.new("Trade Report Type", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.tradereporttype", ftypes.STRING, nil, nil, nil, "Trade report type. Valid only for off-exchange trade reports, space otherwise.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_transaction_time_utc = ProtoField.new("Trade Transaction Time", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.tradetransactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Nanosecond timestamp of the off-exchange trade as specified in the Trade Report submitted by the trading participant. Valid only for off-exchange trade reports, zero otherwise.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_transaction_time = ProtoField.new("Trade Transaction Time", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.tradetransactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Nanosecond timestamp of the off-exchange trade as specified in the Trade Report submitted by the trading participant. Valid only for off-exchange trade reports, zero otherwise.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_type = ProtoField.new("Trade Type", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.tradetype", ftypes.STRING, nil, nil, nil, "Trade type.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trading_status = ProtoField.new("Trading Status", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.tradingstatus", ftypes.STRING, nil, nil, nil, "Trading status of the session for the symbol.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.unit = ProtoField.new("Unit", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.unused_6 = ProtoField.new("Unused 6", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.unused6", ftypes.UINT8, nil, base.DEC, 0xFC, "Unused.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.value = ProtoField.new("Value", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.value", ftypes.DOUBLE, nil, nil, nil, "The calculated value.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.value_category = ProtoField.new("Value Category", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.valuecategory", ftypes.STRING, nil, nil, nil, "Category of the calculated value.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.value_timestamp_utc = ProtoField.new("Value Timestamp", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.valuetimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp when the calculated value was generated in nanoseconds since epoch.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.value_timestamp = ProtoField.new("Value Timestamp", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.valuetimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp when the calculated value was generated in nanoseconds since epoch.")

-- Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10 Framing
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message = ProtoField.new("Message", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.message", ftypes.STRING)
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_header = ProtoField.new("Message Header", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.messageheader", ftypes.STRING)
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.packet = ProtoField.new("Packet", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.packet_header = ProtoField.new("Packet Header", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.packetheader", ftypes.STRING)

-- Cboe CxaEquities MulticastTopOfBook 1.0.10 Application Messages
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Sent at the completion of the Auction per symbol and includes the Auction Price and Shares traded. If there is no overlapping order book at the time of the auction, no auction trades will result, however the Auction Summary message will still be disseminated and contain zeroes in the Price and Shares fields.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.auction_update_message = ProtoField.new("Auction Update Message", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.auctionupdatemessage", ftypes.STRING, nil, nil, nil, "Sent during Pre-Open and Pre-Close trading states when a symbol has an order update which relates to an overlapping order book (where the best bid price is greater than or equal to the best ask price). Includes the potential number of shares and the indicative auction price if the symbol were to undergo an auction now. Only sent if there are updates to the Buy Shares, Sell Shares, or Indicative Price fields.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.calculated_value_message = ProtoField.new("Calculated Value Message", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.calculatedvaluemessage", ftypes.STRING, nil, nil, nil, "Sent when CXA calculates market values for a specified symbol or when a calculated market value is reported to CXA. The specified symbol may not trade on CXA, but instead could represent index or iNAV values reported to CXA from third parties as indicated by the Value Category field. The index values will be reported on each of the unitised CXA TOP feeds and are not specific to an individual unit. Calculated Value messages will be included in a spin response.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.end_of_session_message = ProtoField.new("End Of Session Message", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.endofsessionmessage", ftypes.STRING, nil, nil, nil, "Sent for each unit when the unit shuts down. No more sequenced messages will be delivered for this unit, but heartbeats from the unit may be received.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.single_side_update_message = ProtoField.new("Single Side Update Message", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.singlesideupdatemessage", ftypes.STRING, nil, nil, nil, "Provides an updated price and size for a single side of a Symbol. The side is denoted by the Side field. One Single Side Update message may reflect one or more updates to the inside book that were processed at the same time but will only be done so in a way that can be arbitrated between A/B feeds.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.top_trade_message = ProtoField.new("Top Trade Message", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.toptrademessage", ftypes.STRING, nil, nil, nil, "Provides information about executions of orders on the CXA book or executions that occur off-exchange and reported to CXA. TOP Trade messages for on-exchange electronic executions are necessary to calculate CXA execution-based data. TOP Trade messages do not alter the book. A TOP Trade message is also sent whenever an execution or trade report is broken with the Flags field value indicating trade break.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "Indicates the current trading status of a security. A Trading Status message will be sent whenever trading status changes for a security.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.two_side_update_message = ProtoField.new("Two Side Update Message", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.twosideupdatemessage", ftypes.STRING, nil, nil, nil, "Provides an updated price and size for both sides of a Symbol. One Two Side Update message may reflect one or more updates to the inside book that were processed at the same time but will only be done so in a way that can be arbitrated between A/B feeds.")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.unitclearmessage", ftypes.STRING, nil, nil, nil, "Instructs feed recipients to clear all data for the CXA book in the unit specified in the Sequenced Unit Header. Distributed in rare recovery events such as a datacentre fail-over.")

-- Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10 Generated Fields
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_index = ProtoField.new("Message Index", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.messageindex", ftypes.UINT16)
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.cxaequities.multicasttopofbook.pitch.v1.0.10.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10 Show Options
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_application_messages then
    show.application_messages = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_headers then
    show.headers = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_headers
  end
  if show.structs ~= omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_structs then
    show.structs = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_indexes then
    show.indexes = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_sequences then
    show.sequences = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.show_sequences
  end
  if cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp_format ~= omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.timestamp_format then
    cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp_format = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.prefs.timestamp_format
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


-----------------------------------------------------------------------
-- Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ask Price: Ask price.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price = {}

-- Size: Ask Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.size = 8

-- Parse: Ask Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.parse = TvbRange.le_uint64

-- Display: Ask Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Ask Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.size
  local range = buffer(offset, length)
  local raw = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.parse(range)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.translate(raw)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Quantity: Number of shares on the ask side of the inside book. May be zero if only
-- undisclosed orders exist on the inside book.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_quantity = {}

-- Size: Ask Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_quantity.size = 4

-- Parse: Ask Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_quantity.parse = TvbRange.le_uint

-- Display: Ask Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_quantity.display = function(value)
  return "Ask Quantity: "..value
end

-- Dissect: Ask Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_quantity.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_quantity.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.ask_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Auction type.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type = {}

-- Size: Auction Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.size = 1

-- Parse: Auction Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.labels = {
  ["O"] = "Auction Type: Opening Intraday Auction (O)",
  ["C"] = "Auction Type: Closing Auction (C)",
  ["H"] = "Auction Type: Halt Auction Re Opening (H)",
}

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.display = function(value)
  return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Bid price.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price = {}

-- Size: Bid Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.size = 8

-- Parse: Bid Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.parse = TvbRange.le_uint64

-- Display: Bid Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Bid Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.size
  local range = buffer(offset, length)
  local raw = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.parse(range)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.translate(raw)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Quantity: Number of shares on the bid side of the inside book. May be zero if only
-- undisclosed orders exist on the inside book.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_quantity = {}

-- Size: Bid Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_quantity.size = 4

-- Parse: Bid Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_quantity.parse = TvbRange.le_uint

-- Display: Bid Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_quantity.display = function(value)
  return "Bid Quantity: "..value
end

-- Dissect: Bid Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_quantity.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_quantity.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.bid_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Shares: Number of shares on buy side eligible to trade at the auction indicative price.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.buy_shares = {}

-- Size: Buy Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.buy_shares.size = 4

-- Parse: Buy Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.buy_shares.parse = TvbRange.le_uint

-- Display: Buy Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.buy_shares.display = function(value)
  return "Buy Shares: "..value
end

-- Dissect: Buy Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.buy_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.buy_shares.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.buy_shares.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.buy_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.buy_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Pid: Contra Participant ID (right padded with spaces). Blank (spaces) if not attributed.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.contra_pid = {}

-- Size: Contra Pid
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.contra_pid.size = 4

-- Display: Contra Pid
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.contra_pid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contra Pid: No Value"
  end

  return "Contra Pid: "..value
end

-- Dissect: Contra Pid
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.contra_pid.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.contra_pid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.contra_pid.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Contra Pid: No Value"
  end

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.contra_pid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: CXA generated day-unique execution identifier of this trade. Execution Id is also
-- referenced in trade breaks.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.execution_id = {}

-- Size: Execution Id
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.execution_id.size = 8

-- Parse: Execution Id
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.execution_id.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Indicative Auction Price at which the continuous book would match.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price = {}

-- Size: Indicative Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.size = 8

-- Parse: Indicative Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Indicative Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.parse(range)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.translate(raw)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.length = {}

-- Size: Length
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.length.size = 2

-- Parse: Length
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.length.parse = TvbRange.le_uint

-- Display: Length
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.length.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.length.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Id Code: Market Identifier Code (right padded with spaces).

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.market_id_code = {}

-- Size: Market Id Code
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.market_id_code.size = 4

-- Display: Market Id Code
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.market_id_code.labels = {
  ["XASX"] = "Market Id Code: Australian Stock Market (XASX)",
  ["CXAW"] = "Market Id Code: Cxa Warrants (CXAW)",
  ["CXAE"] = "Market Id Code: Cxa Etf (CXAE)",
  ["CXAQ"] = "Market Id Code: Cxa Qmf (CXAQ)",
  ["CXAL"] = "Market Id Code: Cxa Listed (CXAL)",
}

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.market_id_code.display = function(value)
  return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.market_id_code.labels[value] or "Market Id Code: Unknown("..value..")"
end

-- Dissect: Market Id Code
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.market_id_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.market_id_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.market_id_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.market_id_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_count = {}

-- Size: Message Count
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_count.size = 1

-- Parse: Message Count
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_count.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_count.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_length = {}

-- Size: Message Length
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_length.size = 1

-- Parse: Message Length
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_length.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_length.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_type = {}

-- Size: Message Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_type.size = 1

-- Parse: Message Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_type.display = function(value)
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0x3B then
    return "Message Type: Trading Status Message (0x3B)"
  end
  if value == 0xE4 then
    return "Message Type: Single Side Update Message (0xE4)"
  end
  if value == 0xE5 then
    return "Message Type: Two Side Update Message (0xE5)"
  end
  if value == 0xE6 then
    return "Message Type: Top Trade Message (0xE6)"
  end
  if value == 0xE3 then
    return "Message Type: Calculated Value Message (0xE3)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session Message (0x2D)"
  end
  if value == 0x95 then
    return "Message Type: Auction Update Message (0x95)"
  end
  if value == 0x96 then
    return "Message Type: Auction Summary Message (0x96)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_type.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_type.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pid: Participant ID (right padded with spaces). Blank (spaces) if not attributed.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.pid = {}

-- Size: Pid
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.pid.size = 4

-- Display: Pid
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.pid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Pid: No Value"
  end

  return "Pid: "..value
end

-- Dissect: Pid
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.pid.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.pid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.pid.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Pid: No Value"
  end

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.pid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price of the update.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price = {}

-- Size: Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.size = 8

-- Parse: Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.parse = TvbRange.le_uint64

-- Display: Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Price
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.size
  local range = buffer(offset, length)
  local raw = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.parse(range)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.translate(raw)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Number of shares on the inside book. May be zero if only undisclosed orders exist on
-- the inside book.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity = {}

-- Size: Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.size = 4

-- Parse: Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.parse = TvbRange.le_uint

-- Display: Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved (undefined).

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1 = {}

-- Size: Reserved 1
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.size = 1

-- Parse: Reserved 1
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.parse = TvbRange.uint

-- Display: Reserved 1
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.reserved_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved (undefined).

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4 = {}

-- Size: Reserved 4
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.size = 4

-- Parse: Reserved 4
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.parse = TvbRange.le_uint

-- Display: Reserved 4
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.reserved_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 1: Reserved (undefined).

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.second_reserved_1 = {}

-- Size: Second Reserved 1
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.second_reserved_1.size = 1

-- Parse: Second Reserved 1
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.second_reserved_1.parse = TvbRange.uint

-- Display: Second Reserved 1
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.second_reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.second_reserved_1.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.second_reserved_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Shares: Number of shares on sell side eligible to trade at the auction indicative price.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sell_shares = {}

-- Size: Sell Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sell_shares.size = 4

-- Parse: Sell Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sell_shares.parse = TvbRange.le_uint

-- Display: Sell Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sell_shares.display = function(value)
  return "Sell Shares: "..value
end

-- Dissect: Sell Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sell_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sell_shares.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sell_shares.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sell_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.sell_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sequence = {}

-- Size: Sequence
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sequence.size = 4

-- Parse: Sequence
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sequence.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sequence.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: Cumulative number of shares executed during the auction.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.shares = {}

-- Size: Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.shares.size = 4

-- Parse: Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.shares.parse = TvbRange.le_uint

-- Display: Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.shares.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.shares.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Side of the update.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side = {}

-- Size: Side
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.size = 1

-- Parse: Side
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.parse = TvbRange.string

-- Display: Side
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.labels = {
  ["B"] = "Side: Bid Side (B)",
  ["S"] = "Side: Ask Side (S)",
}

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.display = function(value)
  return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol (right padded with spaces).

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol = {}

-- Size: Symbol
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.size = 6

-- Display: Symbol
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since epoch.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp = {}

-- Size: Timestamp
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.size = 8

-- Parse: Timestamp
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.timestamp
  if cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp_format == 3 then field = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: Total number of shares executed on the CXA book, or off-exchange reported trades,
-- for the symbol on the current business day (may decrease if the Flags field indicates a trade
-- break).

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.total_volume = {}

-- Size: Total Volume
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.total_volume.size = 4

-- Parse: Total Volume
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.total_volume.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.total_volume.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Designation: Trade designation. Valid only for on-exchange executions, space otherwise.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_designation = {}

-- Size: Trade Designation
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_designation.size = 1

-- Parse: Trade Designation
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_designation.parse = TvbRange.string

-- Display: Trade Designation
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_designation.display = function(value)
  if value == "C" then
    return "Trade Designation: Cxac Limit (C)"
  end
  if value == "P" then
    return "Trade Designation: Cxap Mid Point (P)"
  end
  if value == "N" then
    return "Trade Designation: Cxan Near Point (N)"
  end
  if value == "F" then
    return "Trade Designation: Cxaf Far Point (F)"
  end
  if value == "M" then
    return "Trade Designation: Cxam Moc (M)"
  end
  if value == " " then
    return "Trade Designation: Not Applicable Off Exchange (<whitespace>)"
  end

  return "Trade Designation: Unknown("..value..")"
end

-- Dissect: Trade Designation
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_designation.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_designation.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_designation.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_designation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_designation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Report Type: Trade report type. Valid only for off-exchange trade reports, space otherwise.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_report_type = {}

-- Size: Trade Report Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_report_type.size = 1

-- Parse: Trade Report Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_report_type.parse = TvbRange.string

-- Display: Trade Report Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_report_type.display = function(value)
  if value == "B" then
    return "Trade Report Type: Block Trade (B)"
  end
  if value == "P" then
    return "Trade Report Type: Large Portfolio Trade (P)"
  end
  if value == "T" then
    return "Trade Report Type: Large Principal Transaction (T)"
  end
  if value == "S" then
    return "Trade Report Type: Trades With Price Improvement (S)"
  end
  if value == "L" then
    return "Trade Report Type: Permitted Trade During Post Trading Hours Period (L)"
  end
  if value == "M" then
    return "Trade Report Type: Permitted Trade During Pre Trading Hours Period (M)"
  end
  if value == "E" then
    return "Trade Report Type: Out Of Hours Trade (E)"
  end
  if value == "F" then
    return "Trade Report Type: Etf Trade Report For Unit Creations Or Redemptions (F)"
  end
  if value == " " then
    return "Trade Report Type: Not Applicable On Exchange (<whitespace>)"
  end

  return "Trade Report Type: Unknown("..value..")"
end

-- Dissect: Trade Report Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_report_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_report_type.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_report_type.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_report_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_report_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Transaction Time: Nanosecond timestamp of the off-exchange trade as specified in the Trade
-- Report submitted by the trading participant. Valid only for off-exchange trade reports, zero
-- otherwise.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_transaction_time = {}

-- Size: Trade Transaction Time
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_transaction_time.size = 8

-- Parse: Trade Transaction Time
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_transaction_time.parse = TvbRange.le_uint64

-- Dissect: Trade Transaction Time
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_transaction_time.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_transaction_time
  if cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp_format == 3 then field = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type: Trade type.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_type = {}

-- Size: Trade Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_type.size = 1

-- Parse: Trade Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_type.parse = TvbRange.string

-- Display: Trade Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_type.display = function(value)
  if value == "B" then
    return "Trade Type: Broker Preferred Trade (B)"
  end
  if value == "N" then
    return "Trade Type: Trade Resulting From Normal Matching Logic (N)"
  end
  if value == "O" then
    return "Trade Type: Opening Auction Trade Or Intraday Auction Trade (O)"
  end
  if value == "C" then
    return "Trade Type: Closing Auction Trade (C)"
  end
  if value == "H" then
    return "Trade Type: Halt Auction Re Opening (H)"
  end
  if value == " " then
    return "Trade Type: Off Exchange Trade Report (<whitespace>)"
  end

  return "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_type.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_type.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Trading status of the session for the symbol.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status = {}

-- Size: Trading Status
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.size = 1

-- Parse: Trading Status
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.labels = {
  ["C"] = "Trading Status: Closed (C)",
  ["A"] = "Trading Status: Pre Market (A)",
  ["T"] = "Trading Status: Trading (T)",
  ["M"] = "Trading Status: Moc Trading (M)",
  ["P"] = "Trading Status: Post Market (P)",
  ["H"] = "Trading Status: Halted (H)",
  ["S"] = "Trading Status: Trading Suspended (S)",
  ["O"] = "Trading Status: Pre Open (O)",
  ["E"] = "Trading Status: Pre Close (E)",
}

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.display = function(value)
  return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit = {}

-- Size: Unit
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit.size = 1

-- Parse: Unit
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit.parse = TvbRange.uint

-- Display: Unit
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value: The calculated value.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value = {}

-- Size: Value
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.size = 8

-- Parse: Value
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.parse = TvbRange.le_uint64

-- Display: Value
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.display = function(value)
  return "Value: "..value
end

-- Translate: Value
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Value
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.size
  local range = buffer(offset, length)
  local raw = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.parse(range)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.translate(raw)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Category: Category of the calculated value.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category = {}

-- Size: Value Category
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.size = 1

-- Parse: Value Category
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.parse = TvbRange.string

-- Display: Value Category
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.labels = {
  ["1"] = "Value Category: Closing Price (1)",
  ["2"] = "Value Category: I Nav Values Etf (2)",
  ["3"] = "Value Category: Index Values (3)",
  ["4"] = "Value Category: Eod Nav From Issuer (4)",
}

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.display = function(value)
  return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.labels[value] or "Value Category: Unknown("..value..")"
end

-- Dissect: Value Category
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.value_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Timestamp: Timestamp when the calculated value was generated in nanoseconds since epoch.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_timestamp = {}

-- Size: Value Timestamp
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_timestamp.size = 8

-- Parse: Value Timestamp
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_timestamp.parse = TvbRange.le_uint64

-- Dissect: Value Timestamp
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_timestamp.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.value_timestamp
  if cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp_format == 3 then field = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.value_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Summary Message: Sent at the completion of the Auction per symbol and includes the
-- Auction Price and Shares traded. If there is no overlapping order book at the time of the
-- auction, no auction trades will result, however the Auction Summary message will still be
-- disseminated and contain zeroes in the Price and Shares fields.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_summary_message.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.shares.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.size

-- Display: Auction Summary Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.dissect(buffer, index, packet, parent)

  -- Price: Binary Price
  index, price = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.dissect(buffer, index, packet, parent)

  -- Shares: Binary
  index, shares = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.shares.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  index, reserved_1 = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Update Message: Sent during Pre-Open and Pre-Close trading states when a symbol has an
-- order update which relates to an overlapping order book (where the best bid price is greater than
-- or equal to the best ask price). Includes the potential number of shares and the indicative
-- auction price if the symbol were to undergo an auction now. Only sent if there are updates to the
-- Buy Shares, Sell Shares, or Indicative Price fields.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_update_message = {}

-- Size: Auction Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_update_message.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.buy_shares.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sell_shares.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.size

-- Display: Auction Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_type.dissect(buffer, index, packet, parent)

  -- Buy Shares: Binary
  index, buy_shares = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.buy_shares.dissect(buffer, index, packet, parent)

  -- Sell Shares: Binary
  index, sell_shares = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sell_shares.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Price
  index, indicative_price = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.indicative_price.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  index, reserved_1 = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.auction_update_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session Message: Sent for each unit when the unit shuts down. No more sequenced messages
-- will be delivered for this unit, but heartbeats from the unit may be received.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.end_of_session_message = {}

-- Size: End Of Session Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.end_of_session_message.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.size

-- Display: End Of Session Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.end_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.end_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 4: Binary
  index, reserved_4 = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.end_of_session_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.end_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.end_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.end_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Calculated Value Message: Sent when CXA calculates market values for a specified symbol or when a
-- calculated market value is reported to CXA. The specified symbol may not trade on CXA, but
-- instead could represent index or iNAV values reported to CXA from third parties as indicated by
-- the Value Category field. The index values will be reported on each of the unitised CXA TOP feeds
-- and are not specific to an individual unit. Calculated Value messages will be included in a spin
-- response.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.calculated_value_message = {}

-- Size: Calculated Value Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.calculated_value_message.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_timestamp.size

-- Display: Calculated Value Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.calculated_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Calculated Value Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.calculated_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Value Category: Alphanumeric
  index, value_category = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_category.dissect(buffer, index, packet, parent)

  -- Value: Binary Price
  index, value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value.dissect(buffer, index, packet, parent)

  -- Value Timestamp: Binary UTC Timestamp
  index, value_timestamp = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.value_timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Calculated Value Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.calculated_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.calculated_value_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.calculated_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.calculated_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.calculated_value_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flags: Trade flags.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags = {}

-- Size: Flags
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.size = 1

-- Parse: Flags
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.parse = TvbRange.le_uint

-- Display: Flags
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Trade Break flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Trade Break"
  end
  -- Is Trade From Converted Order flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Trade From Converted Order"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.bits = function(range, value, packet, parent)

  -- Trade Break: 1 Bit
  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_break, range, value)

  -- Trade From Converted Order: 1 Bit
  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trade_from_converted_order, range, value)

  -- Unused 6: 6 Bit
  tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.unused_6, range, value)
end

-- Dissect: Flags
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.size
  local range = buffer(offset, size)
  local value = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.parse(range)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.flags, range, display)

  if show.structs then
    cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Top Trade Message: Provides information about executions of orders on the CXA book or executions
-- that occur off-exchange and reported to CXA. TOP Trade messages for on-exchange electronic
-- executions are necessary to calculate CXA execution-based data. TOP Trade messages do not alter
-- the book. A TOP Trade message is also sent whenever an execution or trade report is broken with
-- the Flags field value indicating trade break.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.top_trade_message = {}

-- Size: Top Trade Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.top_trade_message.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.execution_id.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.total_volume.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.pid.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.contra_pid.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_type.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_designation.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_report_type.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_transaction_time.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.size

-- Display: Top Trade Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.top_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Trade Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.top_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.dissect(buffer, index, packet, parent)

  -- Price: Binary Price
  index, price = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.execution_id.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.total_volume.dissect(buffer, index, packet, parent)

  -- Pid: Alphanumeric
  index, pid = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.pid.dissect(buffer, index, packet, parent)

  -- Contra Pid: Alphanumeric
  index, contra_pid = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.contra_pid.dissect(buffer, index, packet, parent)

  -- Trade Type: Alphanumeric
  index, trade_type = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_type.dissect(buffer, index, packet, parent)

  -- Trade Designation: Alphanumeric
  index, trade_designation = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_designation.dissect(buffer, index, packet, parent)

  -- Trade Report Type: Alphanumeric
  index, trade_report_type = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_report_type.dissect(buffer, index, packet, parent)

  -- Trade Transaction Time: Binary UTC Timestamp
  index, trade_transaction_time = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trade_transaction_time.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 3 fields
  index, flags = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Trade Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.top_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.top_trade_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.top_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.top_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.top_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Two Side Update Message: Provides an updated price and size for both sides of a Symbol. One Two
-- Side Update message may reflect one or more updates to the inside book that were processed at the
-- same time but will only be done so in a way that can be arbitrated between A/B feeds.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.two_side_update_message = {}

-- Size: Two Side Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.two_side_update_message.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_quantity.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_quantity.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.second_reserved_1.size

-- Display: Two Side Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.two_side_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Two Side Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.two_side_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Bid Price: Binary Price
  index, bid_price = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Quantity: Binary
  index, bid_quantity = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.bid_quantity.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  index, reserved_1 = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)

  -- Ask Price: Binary Price
  index, ask_price = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Quantity: Binary
  index, ask_quantity = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.ask_quantity.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: Binary
  index, second_reserved_1 = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.second_reserved_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Two Side Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.two_side_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.two_side_update_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.two_side_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.two_side_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.two_side_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Update Message: Provides an updated price and size for a single side of a Symbol. The
-- side is denoted by the Side field. One Single Side Update message may reflect one or more updates
-- to the inside book that were processed at the same time but will only be done so in a way that
-- can be arbitrated between A/B feeds.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.single_side_update_message = {}

-- Size: Single Side Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.single_side_update_message.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.size

-- Display: Single Side Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.single_side_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.single_side_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.side.dissect(buffer, index, packet, parent)

  -- Price: Binary Price
  index, price = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.price.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.quantity.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  index, reserved_1 = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Update Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.single_side_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.single_side_update_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.single_side_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.single_side_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.single_side_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: Indicates the current trading status of a security. A Trading Status
-- message will be sent whenever trading status changes for a security.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status_message = {}

-- Size: Trading Status Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status_message.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.market_id_code.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.size

-- Display: Trading Status Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status.dissect(buffer, index, packet, parent)

  -- Market Id Code: Alphanumeric
  index, market_id_code = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.market_id_code.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  index, reserved_1 = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: Instructs feed recipients to clear all data for the CXA book in the unit
-- specified in the Sequenced Unit Header. Distributed in rare recovery events such as a datacentre
-- fail-over.

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit_clear_message.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.size

-- Display: Unit Clear Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 4: Binary
  index, reserved_4 = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.reserved_4.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.payload = {}

-- Dissect: Payload
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x3B then
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Single Side Update Message
  if message_type == 0xE4 then
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.single_side_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Two Side Update Message
  if message_type == 0xE5 then
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.two_side_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Top Trade Message
  if message_type == 0xE6 then
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.top_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Calculated Value Message
  if message_type == 0xE3 then
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.calculated_value_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session Message
  if message_type == 0x2D then
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.end_of_session_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Update Message
  if message_type == 0x95 then
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Summary Message
  if message_type == 0x96 then
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.auction_summary_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_header = {}

-- Size: Message Header
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_header.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_length.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_type.size

-- Display: Message Header
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 9 values
  index, message_type = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_header, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message = {}

-- Read runtime size of: Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message_sequence_number, UInt64.new(cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 9 branches
  index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.message, buffer(offset, 0))
    local current = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.heartbeat = {}

-- Display: Heartbeat
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.messages = {}

-- Dispatch: Messages
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.messages.dispatch = {
  [0] = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.heartbeat.dissect,
}

-- Dissect: Messages
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_header = {}

-- Size: Packet Header
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_header.size =
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.length.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_count.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit.size + 
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sequence.size

-- Display: Packet Header
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.fields.packet_header, buffer(offset, 0))
    local index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet = {}

-- Verify required size of Udp packet
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_header.size
end

-- Dissect Packet
cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.init()
end

-- Dissector for Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10
function omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10, buffer(), omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.description, "("..buffer:len().." Bytes)")
  return cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10 (Udp)
local function omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10
  omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10
omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10:register_heuristic("udp", omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10_udp_heuristic)

-- Register Cboe CxaEquities MulticastTopOfBook Pitch 1.0.10 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_cxaequities_multicasttopofbook_pitch_v1_0_10)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.0.10
--   Date: Friday, March 21, 2025
--   Specification: CXA_Multicast_TOP_Specification.pdf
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
