-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe EdgxEquities SummaryDepth Csdp 1.0.10 Protocol
local omi_cboe_edgxequities_summarydepth_csdp_v1_0_10 = Proto("Omi.Cboe.EdgxEquities.SummaryDepth.Csdp.v1.0.10", "Cboe EdgxEquities SummaryDepth Csdp 1.0.10")

-- Protocol table
local cboe_edgxequities_summarydepth_csdp_v1_0_10 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe EdgxEquities SummaryDepth Csdp 1.0.10 Fields
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_block = ProtoField.new("Adap Block", "cboe.edgxequities.summarydepth.csdp.v1.0.10.adapblock", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_block_size = ProtoField.new("Adap Block Size", "cboe.edgxequities.summarydepth.csdp.v1.0.10.adapblocksize", ftypes.UINT8, nil, nil, nil, "Size of each ADAP Block message")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_blocks = ProtoField.new("Adap Blocks", "cboe.edgxequities.summarydepth.csdp.v1.0.10.adapblocks", ftypes.UINT8, nil, nil, nil, "Number of ADAP Blocks messages to follow")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_complete = ProtoField.new("Adap Complete", "cboe.edgxequities.summarydepth.csdp.v1.0.10.adapcomplete", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "0: The ADAP view for this symbol is complete. 1: More ADAP updates for this symbol to follow in another ADAP message.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_flags = ProtoField.new("Adap Flags", "cboe.edgxequities.summarydepth.csdp.v1.0.10.adapflags", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.block_type = ProtoField.new("Block Type", "cboe.edgxequities.summarydepth.csdp.v1.0.10.blocktype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "0: Short Update ADAP Block(s) to follow. 1: Long Update ADAP Block(s) to follow.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.cboe_cumulative_executed_volume = ProtoField.new("Cboe Cumulative Executed Volume", "cboe.edgxequities.summarydepth.csdp.v1.0.10.cboecumulativeexecutedvolume", ftypes.UINT64, nil, nil, nil, "Cumulative number of shares traded today.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.clear_adap = ProtoField.new("Clear Adap", "cboe.edgxequities.summarydepth.csdp.v1.0.10.clearadap", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "0: Keep any ADAP information for this symbol. 1: Delete any ADAP information for this symbol before applying ADAP Blocks.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.execution_id = ProtoField.new("Execution Id", "cboe.edgxequities.summarydepth.csdp.v1.0.10.executionid", ftypes.UINT64, nil, nil, nil, "Execution identifier of this trade. Execution ID is also referenced in the Trade Break message.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.halt_status = ProtoField.new("Halt Status", "cboe.edgxequities.summarydepth.csdp.v1.0.10.haltstatus", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.last_price = ProtoField.new("Last Price", "cboe.edgxequities.summarydepth.csdp.v1.0.10.lastprice", ftypes.DOUBLE, nil, nil, nil, "Last trade price.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.last_quantity = ProtoField.new("Last Quantity", "cboe.edgxequities.summarydepth.csdp.v1.0.10.lastquantity", ftypes.UINT64, nil, nil, nil, "Last trade quantity.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.last_sale_eligible = ProtoField.new("Last Sale Eligible", "cboe.edgxequities.summarydepth.csdp.v1.0.10.lastsaleeligible", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "0: Trade is not last-sale eligible. 1: Trade is last-sale eligible.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.last_update_timestamp_utc = ProtoField.new("Last Update Timestamp", "cboe.edgxequities.summarydepth.csdp.v1.0.10.lastupdatetimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp of the last matching engine message that updated the quote information for this symbol in the Cboe Summary Depth server's cache. Encoded as the number of nanoseconds since midnight (effective 11/02/26, since epoch).")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.last_update_timestamp = ProtoField.new("Last Update Timestamp", "cboe.edgxequities.summarydepth.csdp.v1.0.10.lastupdatetimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp of the last matching engine message that updated the quote information for this symbol in the Cboe Summary Depth server's cache. Encoded as the number of nanoseconds since midnight (effective 11/02/26, since epoch).")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.length = ProtoField.new("Length", "cboe.edgxequities.summarydepth.csdp.v1.0.10.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.long_update_adap_block = ProtoField.new("Long Update Adap Block", "cboe.edgxequities.summarydepth.csdp.v1.0.10.longupdateadapblock", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.market_status = ProtoField.new("Market Status", "cboe.edgxequities.summarydepth.csdp.v1.0.10.marketstatus", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_count = ProtoField.new("Message Count", "cboe.edgxequities.summarydepth.csdp.v1.0.10.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_length = ProtoField.new("Message Length", "cboe.edgxequities.summarydepth.csdp.v1.0.10.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_type = ProtoField.new("Message Type", "cboe.edgxequities.summarydepth.csdp.v1.0.10.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.price_long = ProtoField.new("Price Long", "cboe.edgxequities.summarydepth.csdp.v1.0.10.pricelong", ftypes.DOUBLE, nil, nil, nil, "Price level to add/update in the ADAP book.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.price_short = ProtoField.new("Price Short", "cboe.edgxequities.summarydepth.csdp.v1.0.10.priceshort", ftypes.DOUBLE, nil, nil, nil, "Price level to add/update in the ADAP book.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.quantity_long = ProtoField.new("Quantity Long", "cboe.edgxequities.summarydepth.csdp.v1.0.10.quantitylong", ftypes.UINT64, nil, nil, nil, "Quantity of shares at this price level in the ADAP book. A value of zero implies deletion of this ADAP level.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.edgxequities.summarydepth.csdp.v1.0.10.quantityshort", ftypes.UINT32, nil, nil, nil, "Quantity of shares at this price level in the ADAP book. A value of zero implies deletion of this ADAP level.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "cboe.edgxequities.summarydepth.csdp.v1.0.10.regshoaction", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.edgxequities.summarydepth.csdp.v1.0.10.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.reserved_8 = ProtoField.new("Reserved 8", "cboe.edgxequities.summarydepth.csdp.v1.0.10.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.retail_price_improvement = ProtoField.new("Retail Price Improvement", "cboe.edgxequities.summarydepth.csdp.v1.0.10.retailpriceimprovement", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.sequence = ProtoField.new("Sequence", "cboe.edgxequities.summarydepth.csdp.v1.0.10.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.session_indicator = ProtoField.new("Session Indicator", "cboe.edgxequities.summarydepth.csdp.v1.0.10.sessionindicator", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.short_update_adap_block = ProtoField.new("Short Update Adap Block", "cboe.edgxequities.summarydepth.csdp.v1.0.10.shortupdateadapblock", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.side = ProtoField.new("Side", "cboe.edgxequities.summarydepth.csdp.v1.0.10.side", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.spare_5 = ProtoField.new("Spare 5", "cboe.edgxequities.summarydepth.csdp.v1.0.10.spare5", ftypes.UINT8, nil, base.DEC, 0xF8, "Spare")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.spare_reserved_1 = ProtoField.new("Spare Reserved 1", "cboe.edgxequities.summarydepth.csdp.v1.0.10.sparereserved1", ftypes.BYTES, nil, nil, nil, "Spare")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.symbol = ProtoField.new("Symbol", "cboe.edgxequities.summarydepth.csdp.v1.0.10.symbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.timestamp_utc = ProtoField.new("Timestamp", "cboe.edgxequities.summarydepth.csdp.v1.0.10.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp of when the Market Status changed, encoded as the number of nanoseconds since midnight (effective 11/02/26, since epoch).")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.timestamp = ProtoField.new("Timestamp", "cboe.edgxequities.summarydepth.csdp.v1.0.10.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp of when the Market Status changed, encoded as the number of nanoseconds since midnight (effective 11/02/26, since epoch).")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.trade_break_flags = ProtoField.new("Trade Break Flags", "cboe.edgxequities.summarydepth.csdp.v1.0.10.tradebreakflags", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.trade_flags = ProtoField.new("Trade Flags", "cboe.edgxequities.summarydepth.csdp.v1.0.10.tradeflags", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.transaction_time_utc = ProtoField.new("Transaction Time", "cboe.edgxequities.summarydepth.csdp.v1.0.10.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time the trade occurred, encoded as the number of nanoseconds since midnight (effective 11/02/26, since epoch).")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.transaction_time = ProtoField.new("Transaction Time", "cboe.edgxequities.summarydepth.csdp.v1.0.10.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time the trade occurred, encoded as the number of nanoseconds since midnight (effective 11/02/26, since epoch).")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.unit = ProtoField.new("Unit", "cboe.edgxequities.summarydepth.csdp.v1.0.10.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.unused_1 = ProtoField.new("Unused 1", "cboe.edgxequities.summarydepth.csdp.v1.0.10.unused1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Reserved")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.unused_6 = ProtoField.new("Unused 6", "cboe.edgxequities.summarydepth.csdp.v1.0.10.unused6", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.unused_8 = ProtoField.new("Unused 8", "cboe.edgxequities.summarydepth.csdp.v1.0.10.unused8", ftypes.UINT8, nil, base.DEC, 0xFF, "Reserved")

-- Cboe EdgxEquities SummaryDepth Csdp 1.0.10 Framing
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message = ProtoField.new("Message", "cboe.edgxequities.summarydepth.csdp.v1.0.10.message", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_header = ProtoField.new("Message Header", "cboe.edgxequities.summarydepth.csdp.v1.0.10.messageheader", ftypes.STRING)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.packet = ProtoField.new("Packet", "cboe.edgxequities.summarydepth.csdp.v1.0.10.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.packet_header = ProtoField.new("Packet Header", "cboe.edgxequities.summarydepth.csdp.v1.0.10.packetheader", ftypes.STRING)

-- Cboe EdgxEquities SummaryDepth 1.0.10 Application Messages
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_message = ProtoField.new("Adap Message", "cboe.edgxequities.summarydepth.csdp.v1.0.10.adapmessage", ftypes.STRING, nil, nil, nil, "Each ADAP message delivers one or more updates for a Symbol's ADAP book.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.cboe_market_status_message = ProtoField.new("Cboe Market Status Message", "cboe.edgxequities.summarydepth.csdp.v1.0.10.cboemarketstatusmessage", ftypes.STRING, nil, nil, nil, "The Cboe Market Status message is disseminated to reflect a change in the status of the market.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.clear_quote_message = ProtoField.new("Clear Quote Message", "cboe.edgxequities.summarydepth.csdp.v1.0.10.clearquotemessage", ftypes.STRING, nil, nil, nil, "The Clear Quote message instructs feed recipients to clear all quotes and ADAP information for the specified symbol. This message does not affect the executed volume of the symbol.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.rpi_message = ProtoField.new("Rpi Message", "cboe.edgxequities.summarydepth.csdp.v1.0.10.rpimessage", ftypes.STRING, nil, nil, nil, "The Retail Price Improvement (RPI) message is a retail liquidity indicator that includes symbol and side, but not price and size.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.trade_break_message = ProtoField.new("Trade Break Message", "cboe.edgxequities.summarydepth.csdp.v1.0.10.tradebreakmessage", ftypes.STRING, nil, nil, nil, "The Trade Break message is sent whenever an execution on the Cboe exchange is broken.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.trade_message = ProtoField.new("Trade Message", "cboe.edgxequities.summarydepth.csdp.v1.0.10.trademessage", ftypes.STRING, nil, nil, nil, "Trade messages are sent when an order is executed in whole or in part on the Cboe exchange.")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.edgxequities.summarydepth.csdp.v1.0.10.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of a security on the Cboe exchange.")

-- Cboe EdgxEquities SummaryDepth Csdp 1.0.10 Generated Fields
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_block_index = ProtoField.new("Adap Block Index", "cboe.edgxequities.summarydepth.csdp.v1.0.10.adapblockindex", ftypes.UINT16)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_index = ProtoField.new("Message Index", "cboe.edgxequities.summarydepth.csdp.v1.0.10.messageindex", ftypes.UINT16)
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.edgxequities.summarydepth.csdp.v1.0.10.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe EdgxEquities SummaryDepth Csdp 1.0.10 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe EdgxEquities SummaryDepth Csdp 1.0.10 Element Dissection Options
show.repeating_groups = true
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Cboe EdgxEquities SummaryDepth Csdp 1.0.10 Show Options
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_application_messages then
    show.application_messages = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_headers then
    show.headers = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_headers
  end
  if show.padding ~= omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_padding then
    show.padding = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_padding
  end
  if show.repeating_groups ~= omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_repeating_groups then
    show.repeating_groups = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_structs then
    show.structs = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_indexes then
    show.indexes = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_sequences then
    show.sequences = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.show_sequences
  end
  if cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp_format ~= omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.timestamp_format then
    cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp_format = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.prefs.timestamp_format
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
-- Cboe EdgxEquities SummaryDepth Csdp 1.0.10 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Adap Block Size: Size of each ADAP Block message

cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block_size = {}

-- Size: Adap Block Size
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block_size.size = 1

-- Parse: Adap Block Size
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block_size.parse = TvbRange.uint

-- Display: Adap Block Size
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block_size.display = function(value)
  return "Adap Block Size: "..value
end

-- Dissect: Adap Block Size
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block_size.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block_size.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block_size.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Adap Blocks: Number of ADAP Blocks messages to follow

cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_blocks = {}

-- Size: Adap Blocks
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_blocks.size = 1

-- Parse: Adap Blocks
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_blocks.parse = TvbRange.uint

-- Display: Adap Blocks
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_blocks.display = function(value)
  return "Adap Blocks: "..value
end

-- Dissect: Adap Blocks
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_blocks.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_blocks.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_blocks.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_blocks.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_blocks, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cboe Cumulative Executed Volume: Cumulative number of shares traded today.

cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume = {}

-- Size: Cboe Cumulative Executed Volume
cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.size = 8

-- Parse: Cboe Cumulative Executed Volume
cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.parse = TvbRange.le_uint64

-- Display: Cboe Cumulative Executed Volume
cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.display = function(value)
  return "Cboe Cumulative Executed Volume: "..value
end

-- Dissect: Cboe Cumulative Executed Volume
cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.cboe_cumulative_executed_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Execution identifier of this trade. Execution ID is also referenced in the Trade
-- Break message.

cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id = {}

-- Size: Execution Id
cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.size = 8

-- Parse: Execution Id
cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Status

cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status = {}

-- Size: Halt Status
cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.size = 1

-- Parse: Halt Status
cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.parse = TvbRange.string

-- Display: Halt Status
cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.labels = {
  ["A"] = "Halt Status: Accepting Orders For Queuing (A)",
  ["H"] = "Halt Status: Halted (H)",
  ["L"] = "Halt Status: Late Post Market Trading (L)",
  ["O"] = "Halt Status: Overnight Trading (O)",
  ["P"] = "Halt Status: Pre Market Trading (P)",
  ["Q"] = "Halt Status: Quote Only (Q)",
  ["S"] = "Halt Status: Exchange Specific Suspension (S)",
  ["T"] = "Halt Status: Trading (T)",
}

cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.display = function(value)
  return cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.labels[value] or "Halt Status: Unknown("..value..")"
end

-- Dissect: Halt Status
cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.halt_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Price: Last trade price.

cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price = {}

-- Size: Last Price
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.size = 8

-- Parse: Last Price
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.parse = TvbRange.le_uint64

-- Display: Last Price
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.display = function(value)
  return "Last Price: "..value
end

-- Translate: Last Price
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Last Price
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.parse(range)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.translate(raw)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Quantity: Last trade quantity.

cboe_edgxequities_summarydepth_csdp_v1_0_10.last_quantity = {}

-- Size: Last Quantity
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_quantity.size = 8

-- Parse: Last Quantity
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_quantity.parse = TvbRange.le_uint64

-- Display: Last Quantity
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_quantity.display = function(value)
  return "Last Quantity: "..value
end

-- Dissect: Last Quantity
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_quantity.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_quantity.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.last_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Update Timestamp: Timestamp of the last matching engine message that updated the quote
-- information for this symbol in the Cboe Summary Depth server's cache. Encoded as the number of
-- nanoseconds since midnight (effective 11/02/26, since epoch).

cboe_edgxequities_summarydepth_csdp_v1_0_10.last_update_timestamp = {}

-- Size: Last Update Timestamp
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_update_timestamp.size = 8

-- Parse: Last Update Timestamp
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_update_timestamp.parse = TvbRange.le_uint64

-- Dissect: Last Update Timestamp
cboe_edgxequities_summarydepth_csdp_v1_0_10.last_update_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_update_timestamp.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_update_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.last_update_timestamp
  if cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp_format == 3 then field = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.last_update_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_edgxequities_summarydepth_csdp_v1_0_10.length = {}

-- Size: Length
cboe_edgxequities_summarydepth_csdp_v1_0_10.length.size = 2

-- Parse: Length
cboe_edgxequities_summarydepth_csdp_v1_0_10.length.parse = TvbRange.le_uint

-- Display: Length
cboe_edgxequities_summarydepth_csdp_v1_0_10.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_edgxequities_summarydepth_csdp_v1_0_10.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.length.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.length.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Status

cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status = {}

-- Size: Market Status
cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.size = 1

-- Parse: Market Status
cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.parse = TvbRange.string

-- Display: Market Status
cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.labels = {
  ["N"] = "Market Status: Normal (N)",
  ["E"] = "Market Status: Excluded From Adap Updates (E)",
  ["I"] = "Market Status: Incomplete (I)",
}

cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.display = function(value)
  return cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.labels[value] or "Market Status: Unknown("..value..")"
end

-- Dissect: Market Status
cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.market_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_edgxequities_summarydepth_csdp_v1_0_10.message_count = {}

-- Size: Message Count
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_count.size = 1

-- Parse: Message Count
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_count.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_count.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_edgxequities_summarydepth_csdp_v1_0_10.message_length = {}

-- Size: Message Length
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_length.size = 1

-- Parse: Message Length
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_length.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_length.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_edgxequities_summarydepth_csdp_v1_0_10.message_type = {}

-- Size: Message Type
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_type.size = 1

-- Parse: Message Type
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_type.display = function(value)
  if value == 0xA2 then
    return "Message Type: Clear Quote Message (0xA2)"
  end
  if value == 0xA6 then
    return "Message Type: Cboe Market Status Message (0xA6)"
  end
  if value == 0xA7 then
    return "Message Type: Adap Message (0xA7)"
  end
  if value == 0xA8 then
    return "Message Type: Rpi Message (0xA8)"
  end
  if value == 0xA9 then
    return "Message Type: Trade Message (0xA9)"
  end
  if value == 0xAA then
    return "Message Type: Trade Break Message (0xAA)"
  end
  if value == 0xAB then
    return "Message Type: Trading Status Message (0xAB)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_type.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_type.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: Price level to add/update in the ADAP book.

cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long = {}

-- Size: Price Long
cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.size = 8

-- Parse: Price Long
cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.parse = TvbRange.le_uint64

-- Display: Price Long
cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Long
cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.parse(range)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.translate(raw)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: Price level to add/update in the ADAP book.

cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short = {}

-- Size: Price Short
cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.size = 4

-- Parse: Price Short
cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.parse = TvbRange.le_uint

-- Display: Price Short
cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.translate = function(raw)
  return raw/10000
end

-- Dissect: Price Short
cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.parse(range)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.translate(raw)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Long: Quantity of shares at this price level in the ADAP book. A value of zero implies
-- deletion of this ADAP level.

cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_long = {}

-- Size: Quantity Long
cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_long.size = 8

-- Parse: Quantity Long
cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_long.parse = TvbRange.le_uint64

-- Display: Quantity Long
cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_long.display = function(value)
  return "Quantity Long: "..value
end

-- Dissect: Quantity Long
cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_long.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Quantity of shares at this price level in the ADAP book. A value of zero implies
-- deletion of this ADAP level.

cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_short = {}

-- Size: Quantity Short
cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_short.size = 4

-- Parse: Quantity Short
cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_short.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action

cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action = {}

-- Size: Reg Sho Action
cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.size = 1

-- Parse: Reg Sho Action
cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test In Effect (0)",
  ["1"] = "Reg Sho Action: Reg Sho Price Test Restriction In Effect (1)",
}

cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.display = function(value)
  return cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved

cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1 = {}

-- Size: Reserved 1
cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size = 1

-- Parse: Reserved 1
cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.parse(range):tohex(false, " ")
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved

cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8 = {}

-- Size: Reserved 8
cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.size = 8

-- Parse: Reserved 8
cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.parse(range):tohex(false, " ")
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Price Improvement

cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement = {}

-- Size: Retail Price Improvement
cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.size = 1

-- Parse: Retail Price Improvement
cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.parse = TvbRange.string

-- Display: Retail Price Improvement
cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.labels = {
  ["B"] = "Retail Price Improvement: Buy Side Rpi (B)",
  ["S"] = "Retail Price Improvement: Sell Side Rpi (S)",
  ["A"] = "Retail Price Improvement: Buy And Sell Rpi (A)",
  ["N"] = "Retail Price Improvement: No Rpi (N)",
}

cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.display = function(value)
  return cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.labels[value] or "Retail Price Improvement: Unknown("..value..")"
end

-- Dissect: Retail Price Improvement
cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.retail_price_improvement, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_edgxequities_summarydepth_csdp_v1_0_10.sequence = {}

-- Size: Sequence
cboe_edgxequities_summarydepth_csdp_v1_0_10.sequence.size = 4

-- Parse: Sequence
cboe_edgxequities_summarydepth_csdp_v1_0_10.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_edgxequities_summarydepth_csdp_v1_0_10.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_edgxequities_summarydepth_csdp_v1_0_10.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.sequence.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.sequence.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Indicator

cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator = {}

-- Size: Session Indicator
cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.size = 1

-- Parse: Session Indicator
cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.parse = TvbRange.string

-- Display: Session Indicator
cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.labels = {
  ["R"] = "Session Indicator: Regular Trading Session (R)",
  ["P"] = "Session Indicator: Pre Or Post Market Session (P)",
}

cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.display = function(value)
  return cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.labels[value] or "Session Indicator: Unknown("..value..")"
end

-- Dissect: Session Indicator
cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.session_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

cboe_edgxequities_summarydepth_csdp_v1_0_10.side = {}

-- Size: Side
cboe_edgxequities_summarydepth_csdp_v1_0_10.side.size = 1

-- Parse: Side
cboe_edgxequities_summarydepth_csdp_v1_0_10.side.parse = TvbRange.string

-- Display: Side
cboe_edgxequities_summarydepth_csdp_v1_0_10.side.labels = {
  ["B"] = "Side: Buy Side (B)",
  ["S"] = "Side: Sell Side (S)",
}

cboe_edgxequities_summarydepth_csdp_v1_0_10.side.display = function(value)
  return cboe_edgxequities_summarydepth_csdp_v1_0_10.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_edgxequities_summarydepth_csdp_v1_0_10.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.side.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.side.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spare Reserved 1: Spare

cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1 = {}

-- Size: Spare Reserved 1
cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1.size = 1

-- Parse: Spare Reserved 1
cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1.parse = TvbRange.bytes

-- Display: Spare Reserved 1
cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1.display = function(value)
  return "Spare Reserved 1: "..value
end

-- Dissect: Spare Reserved 1
cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1.parse(range):tohex(false, " ")
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.spare_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol right padded with spaces.

cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol = {}

-- Size: Symbol
cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.size = 8

-- Display: Symbol
cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Timestamp of when the Market Status changed, encoded as the number of nanoseconds
-- since midnight (effective 11/02/26, since epoch).

cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp = {}

-- Size: Timestamp
cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.size = 8

-- Parse: Timestamp
cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.timestamp
  if cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp_format == 3 then field = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Time: The time the trade occurred, encoded as the number of nanoseconds since
-- midnight (effective 11/02/26, since epoch).

cboe_edgxequities_summarydepth_csdp_v1_0_10.transaction_time = {}

-- Size: Transaction Time
cboe_edgxequities_summarydepth_csdp_v1_0_10.transaction_time.size = 8

-- Parse: Transaction Time
cboe_edgxequities_summarydepth_csdp_v1_0_10.transaction_time.parse = TvbRange.le_uint64

-- Dissect: Transaction Time
cboe_edgxequities_summarydepth_csdp_v1_0_10.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.transaction_time.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.transaction_time
  if cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp_format == 3 then field = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_edgxequities_summarydepth_csdp_v1_0_10.unit = {}

-- Size: Unit
cboe_edgxequities_summarydepth_csdp_v1_0_10.unit.size = 1

-- Parse: Unit
cboe_edgxequities_summarydepth_csdp_v1_0_10.unit.parse = TvbRange.uint

-- Display: Unit
cboe_edgxequities_summarydepth_csdp_v1_0_10.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_edgxequities_summarydepth_csdp_v1_0_10.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_summarydepth_csdp_v1_0_10.unit.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.unit.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.unit, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe EdgxEquities SummaryDepth Csdp 1.0.10
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of a security on the Cboe exchange.

cboe_edgxequities_summarydepth_csdp_v1_0_10.trading_status_message = {}

-- Size: Trading Status Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trading_status_message.size =
  cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.size

-- Display: Trading Status Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary
  index, timestamp = cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alphanumeric
  if show.padding then
    index, reserved_1 = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size
  end

  -- Halt Status: Alphanumeric
  index, halt_status = cboe_edgxequities_summarydepth_csdp_v1_0_10.halt_status.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alphanumeric
  index, reg_sho_action = cboe_edgxequities_summarydepth_csdp_v1_0_10.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Break Flags

cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags = {}

-- Size: Trade Break Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.size = 1

-- Parse: Trade Break Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.parse = TvbRange.le_uint

-- Display: Trade Break Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.display = function(range, value, packet, parent)
  local flags = {}


  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Break Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.bits = function(range, value, packet, parent)

  -- Unused 8: 8 Bit
  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.unused_8, range, value)
end

-- Dissect: Trade Break Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.trade_break_flags, range, display)

  if show.structs then
    cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Break Message: The Trade Break message is sent whenever an execution on the Cboe exchange
-- is broken.

cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_message = {}

-- Size: Trade Break Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_message.size =
  cboe_edgxequities_summarydepth_csdp_v1_0_10.transaction_time.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.size

-- Display: Trade Break Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: Binary
  index, transaction_time = cboe_edgxequities_summarydepth_csdp_v1_0_10.transaction_time.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alphanumeric
  if show.padding then
    index, reserved_1 = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size
  end

  -- Execution Id: Binary
  index, execution_id = cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.dissect(buffer, index, packet, parent)

  -- Cboe Cumulative Executed Volume: Binary
  index, cboe_cumulative_executed_volume = cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.dissect(buffer, index, packet, parent)

  -- Reserved 8: Binary
  if show.padding then
    index, reserved_8 = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.size
  end

  -- Trade Break Flags: Struct of 1 fields
  index, trade_break_flags = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.trade_break_message, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Flags

cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags = {}

-- Size: Trade Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.size = 1

-- Parse: Trade Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.parse = TvbRange.le_uint

-- Display: Trade Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Last Sale Eligible flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Last Sale Eligible"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.bits = function(range, value, packet, parent)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.unused_1, range, value)

  -- Last Sale Eligible: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.last_sale_eligible, range, value)

  -- Unused 6: 6 Bit
  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.unused_6, range, value)
end

-- Dissect: Trade Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.trade_flags, range, display)

  if show.structs then
    cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Message: Trade messages are sent when an order is executed in whole or in part on the Cboe
-- exchange.

cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_message = {}

-- Size: Trade Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_message.size =
  cboe_edgxequities_summarydepth_csdp_v1_0_10.transaction_time.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.last_quantity.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.size

-- Display: Trade Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: Binary
  index, transaction_time = cboe_edgxequities_summarydepth_csdp_v1_0_10.transaction_time.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alphanumeric
  if show.padding then
    index, reserved_1 = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size
  end

  -- Execution Id: Binary
  index, execution_id = cboe_edgxequities_summarydepth_csdp_v1_0_10.execution_id.dissect(buffer, index, packet, parent)

  -- Last Price: Binary 8.4 Price
  index, last_price = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_price.dissect(buffer, index, packet, parent)

  -- Last Quantity: Binary
  index, last_quantity = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_quantity.dissect(buffer, index, packet, parent)

  -- Cboe Cumulative Executed Volume: Binary
  index, cboe_cumulative_executed_volume = cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_cumulative_executed_volume.dissect(buffer, index, packet, parent)

  -- Reserved 8: Binary
  if show.padding then
    index, reserved_8 = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_8.size
  end

  -- Trade Flags: Struct of 3 fields
  index, trade_flags = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.trade_message, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rpi Message: The Retail Price Improvement (RPI) message is a retail liquidity indicator that
-- includes symbol and side, but not price and size.

cboe_edgxequities_summarydepth_csdp_v1_0_10.rpi_message = {}

-- Size: Rpi Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.rpi_message.size =
  cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.size

-- Display: Rpi Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.rpi_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rpi Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.rpi_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary
  index, timestamp = cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alphanumeric
  if show.padding then
    index, reserved_1 = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size
  end

  -- Retail Price Improvement: Alphanumeric
  index, retail_price_improvement = cboe_edgxequities_summarydepth_csdp_v1_0_10.retail_price_improvement.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rpi Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.rpi_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.rpi_message, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.rpi_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.rpi_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.rpi_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Update Adap Block

cboe_edgxequities_summarydepth_csdp_v1_0_10.long_update_adap_block = {}

-- Size: Long Update Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.long_update_adap_block.size =
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.side.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_long.size

-- Display: Long Update Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.long_update_adap_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Update Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.long_update_adap_block.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: Alphanumeric
  if show.padding then
    index, reserved_1 = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size
  end

  -- Side: Alphanumeric
  index, side = cboe_edgxequities_summarydepth_csdp_v1_0_10.side.dissect(buffer, index, packet, parent)

  -- Price Long: Binary 8.4 Price
  index, price_long = cboe_edgxequities_summarydepth_csdp_v1_0_10.price_long.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Update Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.long_update_adap_block.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.long_update_adap_block, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.long_update_adap_block.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.long_update_adap_block.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.long_update_adap_block.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Update Adap Block

cboe_edgxequities_summarydepth_csdp_v1_0_10.short_update_adap_block = {}

-- Size: Short Update Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.short_update_adap_block.size =
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.side.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_short.size

-- Display: Short Update Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.short_update_adap_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Update Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.short_update_adap_block.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: Alphanumeric
  if show.padding then
    index, reserved_1 = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size
  end

  -- Side: Alphanumeric
  index, side = cboe_edgxequities_summarydepth_csdp_v1_0_10.side.dissect(buffer, index, packet, parent)

  -- Price Short: Binary 4.4 Price
  index, price_short = cboe_edgxequities_summarydepth_csdp_v1_0_10.price_short.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_edgxequities_summarydepth_csdp_v1_0_10.quantity_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Update Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.short_update_adap_block.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.short_update_adap_block, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.short_update_adap_block.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.short_update_adap_block.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.short_update_adap_block.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Adap Update: Branch

cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_update = {}

-- Dispatch: Adap Update
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_update.dispatch = {
  [10] = cboe_edgxequities_summarydepth_csdp_v1_0_10.short_update_adap_block.dissect,
  [18] = cboe_edgxequities_summarydepth_csdp_v1_0_10.long_update_adap_block.dissect,
}

-- Dissect: Adap Update
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_update.dissect = function(buffer, offset, packet, parent, adap_block_size)
  local dissect = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_update.dispatch[adap_block_size]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Adap Block

cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block = {}

-- Size of Adap Block: not written, it needs Adap Block Size passed down from Adap Message

-- Display: Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block.fields = function(buffer, offset, packet, parent, adap_block_index, adap_block_size)
  local index = offset

  -- Implicit Adap Block Index
  if adap_block_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_block_index, adap_block_index)
    tree.set_generated(iteration)
  end

  -- Adap Update: Runtime Type with 2 branches
  index = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_update.dissect(buffer, index, packet, parent, adap_block_size)

  return index
end

-- Dissect: Adap Block
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block.dissect = function(buffer, offset, packet, parent, adap_block_index, adap_block_size)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_block, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block.fields(buffer, offset, packet, parent, adap_block_index, adap_block_size)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block.fields(buffer, offset, packet, parent, adap_block_index, adap_block_size)
  end
end

-- ***********************************************************************
-- Adap Flags

cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags = {}

-- Size: Adap Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.size = 1

-- Parse: Adap Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.parse = TvbRange.le_uint

-- Display: Adap Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Clear Adap flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Clear Adap"
  end
  -- Is Adap Complete flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Adap Complete"
  end
  -- Is Block Type flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Block Type"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Adap Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.bits = function(range, value, packet, parent)

  -- Clear Adap: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.clear_adap, range, value)

  -- Adap Complete: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_complete, range, value)

  -- Block Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.block_type, range, value)

  -- Spare 5: 5 Bit
  tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.spare_5, range, value)
end

-- Dissect: Adap Flags
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.parse(range)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_flags, range, display)

  if show.structs then
    cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Adap Message: Each ADAP message delivers one or more updates for a Symbol's ADAP book.

cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_message = {}

-- Calculate size of: Adap Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.last_update_timestamp.size

  index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.size

  index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.size

  index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1.size

  index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_blocks.size

  index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block_size.size

  -- Calculate field size from count
  local adap_block_count = buffer(offset + index - 2, 1):uint()
  for i = 1, adap_block_count do
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block.size(buffer, offset + index)
  end
  return index
end

-- Display: Adap Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Adap Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Update Timestamp: Binary
  index, last_update_timestamp = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_update_timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Adap Flags: Struct of 4 fields
  index, adap_flags = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_flags.dissect(buffer, index, packet, parent)

  -- Spare Reserved 1: Reserved
  if show.padding then
    index, spare_reserved_1 = cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.spare_reserved_1.size
  end

  -- Adap Blocks: Binary
  index, adap_blocks = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_blocks.dissect(buffer, index, packet, parent)

  -- Adap Block Size: Binary
  index, adap_block_size = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block_size.dissect(buffer, index, packet, parent)

  -- Repeating: Adap Block
  for adap_block_index = 1, adap_blocks do
    index, adap_block = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_block.dissect(buffer, index, packet, parent, adap_block_index, adap_block_size)
  end

  return index
end

-- Dissect: Adap Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.adap_message, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cboe Market Status Message: The Cboe Market Status message is disseminated to reflect a change in
-- the status of the market.

cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_market_status_message = {}

-- Size: Cboe Market Status Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_market_status_message.size =
  cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.size

-- Display: Cboe Market Status Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_market_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cboe Market Status Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_market_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary
  index, timestamp = cboe_edgxequities_summarydepth_csdp_v1_0_10.timestamp.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alphanumeric
  if show.padding then
    index, reserved_1 = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size
  end

  -- Market Status: Alphanumeric
  index, market_status = cboe_edgxequities_summarydepth_csdp_v1_0_10.market_status.dissect(buffer, index, packet, parent)

  -- Session Indicator: Alphanumeric
  index, session_indicator = cboe_edgxequities_summarydepth_csdp_v1_0_10.session_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cboe Market Status Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_market_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.cboe_market_status_message, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_market_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_market_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_market_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Clear Quote Message: The Clear Quote message instructs feed recipients to clear all quotes and
-- ADAP information for the specified symbol. This message does not affect the executed volume of
-- the symbol.

cboe_edgxequities_summarydepth_csdp_v1_0_10.clear_quote_message = {}

-- Size: Clear Quote Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.clear_quote_message.size =
  cboe_edgxequities_summarydepth_csdp_v1_0_10.last_update_timestamp.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size

-- Display: Clear Quote Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.clear_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clear Quote Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.clear_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Update Timestamp: Binary
  index, last_update_timestamp = cboe_edgxequities_summarydepth_csdp_v1_0_10.last_update_timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_edgxequities_summarydepth_csdp_v1_0_10.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alphanumeric
  if show.padding then
    index, reserved_1 = cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_summarydepth_csdp_v1_0_10.reserved_1.size
  end

  return index
end

-- Dissect: Clear Quote Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.clear_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.clear_quote_message, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.clear_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.clear_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.clear_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_edgxequities_summarydepth_csdp_v1_0_10.payload = {}

-- Dissect: Payload
cboe_edgxequities_summarydepth_csdp_v1_0_10.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Clear Quote Message
  if message_type == 0xA2 then
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.clear_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Cboe Market Status Message
  if message_type == 0xA6 then
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.cboe_market_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Adap Message
  if message_type == 0xA7 then
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.adap_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Rpi Message
  if message_type == 0xA8 then
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.rpi_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Message
  if message_type == 0xA9 then
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Break Message
  if message_type == 0xAA then
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.trade_break_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0xAB then
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.trading_status_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_edgxequities_summarydepth_csdp_v1_0_10.message_header = {}

-- Size: Message Header
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_header.size =
  cboe_edgxequities_summarydepth_csdp_v1_0_10.message_length.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.message_type.size

-- Display: Message Header
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 7 values
  index, message_type = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_edgxequities_summarydepth_csdp_v1_0_10.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_header, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_edgxequities_summarydepth_csdp_v1_0_10.message = {}

-- Read runtime size of: Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message_sequence_number, UInt64.new(cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 7 branches
  index = cboe_edgxequities_summarydepth_csdp_v1_0_10.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_edgxequities_summarydepth_csdp_v1_0_10.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_edgxequities_summarydepth_csdp_v1_0_10.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.message, buffer(offset, 0))
    local current = cboe_edgxequities_summarydepth_csdp_v1_0_10.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_summarydepth_csdp_v1_0_10.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_edgxequities_summarydepth_csdp_v1_0_10.heartbeat = {}

-- Display: Heartbeat
cboe_edgxequities_summarydepth_csdp_v1_0_10.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_edgxequities_summarydepth_csdp_v1_0_10.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_edgxequities_summarydepth_csdp_v1_0_10.messages = {}

-- Dispatch: Messages
cboe_edgxequities_summarydepth_csdp_v1_0_10.messages.dispatch = {
  [0] = cboe_edgxequities_summarydepth_csdp_v1_0_10.heartbeat.dissect,
}

-- Dissect: Messages
cboe_edgxequities_summarydepth_csdp_v1_0_10.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_edgxequities_summarydepth_csdp_v1_0_10.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_edgxequities_summarydepth_csdp_v1_0_10.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_header = {}

-- Size: Packet Header
cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_header.size =
  cboe_edgxequities_summarydepth_csdp_v1_0_10.length.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.message_count.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.unit.size + 
  cboe_edgxequities_summarydepth_csdp_v1_0_10.sequence.size

-- Display: Packet Header
cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_edgxequities_summarydepth_csdp_v1_0_10.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_edgxequities_summarydepth_csdp_v1_0_10.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_edgxequities_summarydepth_csdp_v1_0_10.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_edgxequities_summarydepth_csdp_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.fields.packet_header, buffer(offset, 0))
    local index = cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_edgxequities_summarydepth_csdp_v1_0_10.packet = {}

-- Verify required size of Udp packet
cboe_edgxequities_summarydepth_csdp_v1_0_10.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_header.size
end

-- Dissect Packet
cboe_edgxequities_summarydepth_csdp_v1_0_10.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_edgxequities_summarydepth_csdp_v1_0_10.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_edgxequities_summarydepth_csdp_v1_0_10.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.init()
end

-- Dissector for Cboe EdgxEquities SummaryDepth Csdp 1.0.10
function omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_edgxequities_summarydepth_csdp_v1_0_10, buffer(), omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.description, "("..buffer:len().." Bytes)")
  return cboe_edgxequities_summarydepth_csdp_v1_0_10.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe EdgxEquities SummaryDepth Csdp 1.0.10 (Udp)
local function omi_cboe_edgxequities_summarydepth_csdp_v1_0_10_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_edgxequities_summarydepth_csdp_v1_0_10.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_edgxequities_summarydepth_csdp_v1_0_10
  omi_cboe_edgxequities_summarydepth_csdp_v1_0_10.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe EdgxEquities SummaryDepth Csdp 1.0.10
omi_cboe_edgxequities_summarydepth_csdp_v1_0_10:register_heuristic("udp", omi_cboe_edgxequities_summarydepth_csdp_v1_0_10_udp_heuristic)

-- Register Cboe EdgxEquities SummaryDepth Csdp 1.0.10 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_edgxequities_summarydepth_csdp_v1_0_10)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.0.10
--   Date: Monday, November 2, 2026
--   Specification: technical-specifications-cboe-titanium-u-s-equities-summary-depth-feed-specification.pdf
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
