-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29 Protocol
local omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29 = Proto("Omi.Cboe.ByxEquities.MulticastDepthOfBook.Pitch.v2.41.29", "Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29")

-- Protocol table
local cboe_byxequities_multicastdepthofbook_pitch_v2_41_29 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29 Fields
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.add_flags = ProtoField.new("Add Flags", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.addflags", ftypes.STRING)
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.auction_only_price = ProtoField.new("Auction Only Price", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.auctiononlyprice", ftypes.DOUBLE, nil, nil, nil, "N/A. Populated with zero")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.auction_opening_type = ProtoField.new("Auction Opening Type", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.auctionopeningtype", ftypes.STRING)
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.auction_type = ProtoField.new("Auction Type", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.auctiontype", ftypes.STRING)
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.buy_shares = ProtoField.new("Buy Shares", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.buyshares", ftypes.UINT32, nil, nil, nil, "Paired size of eligible periodic auction orders at the Reference Price")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.canceled_quantity = ProtoField.new("Canceled Quantity", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.canceledquantity", ftypes.UINT32, nil, nil, nil, "Instrument quantity canceled")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.canceled_quantity_short = ProtoField.new("Canceled Quantity Short", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.canceledquantityshort", ftypes.UINT16, nil, nil, nil, "Instrument quantity canceled")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.customer_indicator = ProtoField.new("Customer Indicator", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.customerindicator", ftypes.STRING)
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.display = ProtoField.new("Display", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.display", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Order is displayed in the Cboe SIP quote")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.executed_quantity = ProtoField.new("Executed Quantity", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts executed")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.execution_id = ProtoField.new("Execution Id", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.executionid", ftypes.UINT64, nil, nil, nil, "Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break message")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "N/A. Populated with zero")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.length = ProtoField.new("Length", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_count = ProtoField.new("Message Count", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_length = ProtoField.new("Message Length", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_type = ProtoField.new("Message Type", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.modify_flags = ProtoField.new("Modify Flags", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.modifyflags", ftypes.STRING, nil, nil, nil, "Order Modify Flags")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.order_id = ProtoField.new("Order Id", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.padding = ProtoField.new("Padding", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.padding", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.participant_id = ProtoField.new("Participant Id", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.participantid", ftypes.STRING, nil, nil, nil, "Optionally specified. If specified the Executing Broker of firm attributed to this quote.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.price = ProtoField.new("Price", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.price", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.price_short = ProtoField.new("Price Short", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.priceshort", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.priority = ProtoField.new("Priority", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.priority", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Maintain Priority")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.quantity = ProtoField.new("Quantity", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.quantity", ftypes.UINT32, nil, nil, nil, "Instrument quantity added to the complex book (may be less than the number entered).")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.quantityshort", ftypes.UINT16, nil, nil, nil, "Instrument quantity being added to the complex book (may be less than the number entered).")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.reference_price = ProtoField.new("Reference Price", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Collared price at which the periodic auction would trade")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.regshoaction", ftypes.STRING, nil, nil, nil, "Reg SHO Action Values")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.remaining_quantity = ProtoField.new("Remaining Quantity", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.remainingquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts remaining after the execution")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.retail_price_improvement = ProtoField.new("Retail Price Improvement", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.retailpriceimprovement", ftypes.STRING)
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.sell_shares = ProtoField.new("Sell Shares", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.sellshares", ftypes.UINT32, nil, nil, nil, "Paired size of eligible periodic auction orders at the Reference Price.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.sequence = ProtoField.new("Sequence", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.shares_contracts = ProtoField.new("Shares Contracts", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.sharescontracts", ftypes.UINT32, nil, nil, nil, "Cumulative number of shares/contracts executed during the auction or CMC match")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.sideindicator", ftypes.STRING, nil, nil, nil, "Order Side")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.symbol_long = ProtoField.new("Symbol Long", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.symbollong", ftypes.STRING, nil, nil, nil, "Symbol")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.symbol_short = ProtoField.new("Symbol Short", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.symbolshort", ftypes.STRING, nil, nil, nil, "Symbol")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.time = ProtoField.new("Time", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds from midnight Eastern Time")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.time_offset = ProtoField.new("Time Offset", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trading_status = ProtoField.new("Trading Status", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.tradingstatus", ftypes.STRING)
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.unit = ProtoField.new("Unit", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.unused_6 = ProtoField.new("Unused 6", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.unused6", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved 2-7 Bits")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.unused_7 = ProtoField.new("Unused 7", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.unused7", ftypes.UINT8, nil, base.DEC, 0xFE, "Reserved 1-7 Bits")

-- Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29 Framing
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message = ProtoField.new("Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.message", ftypes.STRING)
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_header = ProtoField.new("Message Header", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.messageheader", ftypes.STRING)
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.packet = ProtoField.new("Packet", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.packet_header = ProtoField.new("Packet Header", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.packetheader", ftypes.STRING)

-- Cboe ByxEquities MulticastDepthOfBook 2.41.29 Application Messages
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.add_order_expanded_message = ProtoField.new("Add Order Expanded Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.addorderexpandedmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book. Expanded version accommodates larger symbol sizes possible through the ISRA plan.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.add_order_long_message = ProtoField.new("Add Order Long Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.addorderlongmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.add_order_short_message = ProtoField.new("Add Order Short Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.addordershortmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Auction Summary messages are used to disseminate the results of an auction of a complex instrument. An Opening or Re-Opening Auction Summary message for each complex instrument is sent at the conclusion of its Opening or Re-Opening auction and represents Cboe opening price.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.auction_update_message = ProtoField.new("Auction Update Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.auctionupdatemessage", ftypes.STRING, nil, nil, nil, "On the BYX Exchange, Auction Update messages will be sent out at a randomized time between the start of an auction period and the end of the auction period minus 1 millisecond to inform participants that a Periodic Auction is taking place")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.delete_order_message = ProtoField.new("Delete Order Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.deleteordermessage", ftypes.STRING, nil, nil, nil, "The Delete Order message is sent whenever an open order is completely canceled. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.end_of_session = ProtoField.new("End Of Session", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.endofsession", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.modify_order_long_message = ProtoField.new("Modify Order Long Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.modifyorderlongmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.modify_order_short_message = ProtoField.new("Modify Order Short Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.modifyordershortmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.order_executed_at_price_size_message = ProtoField.new("Order Executed At Price Size Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.orderexecutedatpricesizemessage", ftypes.STRING, nil, nil, nil, "Order Executed at Price/Size messages are sent when a visible order on the Cboe book is executed in whole or in part at a different price than the limit price on the original Add Order message or the limit order price in the latest Modify Order message referencing the Order Id.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.order_executed_message = ProtoField.new("Order Executed Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed messages are sent when a visible order on the Cboe book is executed in whole or in part")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.reduce_size_long_message = ProtoField.new("Reduce Size Long Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.reducesizelongmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.reduce_size_short_message = ProtoField.new("Reduce Size Short Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.reducesizeshortmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.retail_price_improvement_message = ProtoField.new("Retail Price Improvement Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.retailpriceimprovementmessage", ftypes.STRING, nil, nil, nil, "This message is a Retail Liquidity Indicator (RLI) that includes symbol and side, but not price and size")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.time_message = ProtoField.new("Time Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a PITCH event for a given clock second")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trade_break_message = ProtoField.new("Trade Break Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.tradebreakmessage", ftypes.STRING, nil, nil, nil, "The Trade Break message is sent whenever an execution on Cboe is broken.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trade_expanded_message = ProtoField.new("Trade Expanded Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.tradeexpandedmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of complex order auctions on the Cboe complex book.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trade_long_message = ProtoField.new("Trade Long Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.tradelongmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of complex order auctions on the Cboe complex book.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trade_short_message = ProtoField.new("Trade Short Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.tradeshortmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of a complex instrument.")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.unitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the Cboe book in the unit specified in the Sequenced Unit Header")

-- Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29 Generated Fields
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_index = ProtoField.new("Message Index", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.messageindex", ftypes.UINT16)
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.messagesequencenumber", ftypes.UINT64)
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.timestamp = ProtoField.new("Timestamp", "cboe.byxequities.multicastdepthofbook.pitch.v2.41.29.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29 Show Options
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_application_messages then
    show.application_messages = omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_headers then
    show.headers = omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_headers
  end
  if show.padding ~= omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_padding then
    show.padding = omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_padding
  end
  if show.structs ~= omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_structs then
    show.structs = omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_indexes then
    show.indexes = omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_sequences then
    show.sequences = omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.show_sequences
  end
  if cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp_format ~= omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.timestamp_format then
    cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp_format = omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.prefs.timestamp_format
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
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation = {}
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.data = function(packet)
  local key = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.key(packet)
  local data = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.flows[key]
  if data == nil then
    data = { time = { last = nil, frames = {} } }
    cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.current = nil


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
-- Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Only Price: N/A. Populated with zero

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price = {}

-- Size: Auction Only Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.size = 8

-- Parse: Auction Only Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.parse = TvbRange.le_uint64

-- Display: Auction Only Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.display = function(value)
  return "Auction Only Price: "..value
end

-- Translate: Auction Only Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auction Only Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.size
  local range = buffer(offset, length)
  local raw = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.parse(range)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.translate(raw)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.auction_only_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Opening Type

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_opening_type = {}

-- Size: Auction Opening Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.size = 1

-- Parse: Auction Opening Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.parse = TvbRange.string

-- Display: Auction Opening Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.display = function(value)
  return "Auction Opening Type: "..value
end

-- Dissect: Auction Opening Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.auction_opening_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type = {}

-- Size: Auction Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.size = 1

-- Parse: Auction Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.labels = {
  ["O"] = "Auction Type: Opening Auction (O)",
  ["C"] = "Auction Type: Closing Auction (C)",
  ["H"] = "Auction Type: Halt Auction (H)",
  ["I"] = "Auction Type: Ipo Auction (I)",
  ["M"] = "Auction Type: Cboe Market Close (M)",
  ["V"] = "Auction Type: Volatility Auction (V)",
  ["P"] = "Auction Type: Periodic Auction (P)",
}

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.display = function(value)
  return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Shares: Paired size of eligible periodic auction orders at the Reference Price

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.buy_shares = {}

-- Size: Buy Shares
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.buy_shares.size = 4

-- Parse: Buy Shares
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.buy_shares.parse = TvbRange.le_uint

-- Display: Buy Shares
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.buy_shares.display = function(value)
  return "Buy Shares: "..value
end

-- Dissect: Buy Shares
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.buy_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.buy_shares.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.buy_shares.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.buy_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.buy_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity: Instrument quantity canceled

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity = {}

-- Size: Canceled Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.size = 4

-- Parse: Canceled Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.parse = TvbRange.le_uint

-- Display: Canceled Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.display = function(value)
  return "Canceled Quantity: "..value
end

-- Dissect: Canceled Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.canceled_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity Short: Instrument quantity canceled

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short = {}

-- Size: Canceled Quantity Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.size = 2

-- Parse: Canceled Quantity Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.parse = TvbRange.le_uint

-- Display: Canceled Quantity Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.display = function(value)
  return "Canceled Quantity Short: "..value
end

-- Dissect: Canceled Quantity Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.canceled_quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Indicator

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.customer_indicator = {}

-- Size: Customer Indicator
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.customer_indicator.size = 1

-- Display: Customer Indicator
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.customer_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Customer Indicator: No Value"
  end

  return "Customer Indicator: "..value
end

-- Dissect: Customer Indicator
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.customer_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.customer_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.customer_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Customer Indicator: No Value"
  end

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.customer_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of shares/contracts executed

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity = {}

-- Size: Executed Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.size = 4

-- Parse: Executed Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.parse = TvbRange.le_uint

-- Display: Executed Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Cboe generated day-unique execution identifier of this execution. Execution Id is
-- also referenced in the Trade Break message

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id = {}

-- Size: Execution Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.size = 8

-- Parse: Execution Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: N/A. Populated with zero

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price = {}

-- Size: Indicative Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.size = 8

-- Parse: Indicative Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.parse(range)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.translate(raw)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.length = {}

-- Size: Length
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.length.size = 2

-- Parse: Length
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.length.parse = TvbRange.le_uint

-- Display: Length
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.length.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.length.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_count = {}

-- Size: Message Count
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_count.size = 1

-- Parse: Message Count
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_count.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_count.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_length = {}

-- Size: Message Length
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_length.size = 1

-- Parse: Message Length
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_length.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_length.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_type = {}

-- Size: Message Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_type.size = 1

-- Parse: Message Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_type.display = function(value)
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0x21 then
    return "Message Type: Add Order Long Message (0x21)"
  end
  if value == 0x22 then
    return "Message Type: Add Order Short Message (0x22)"
  end
  if value == 0x2F then
    return "Message Type: Add Order Expanded Message (0x2F)"
  end
  if value == 0x23 then
    return "Message Type: Order Executed Message (0x23)"
  end
  if value == 0x24 then
    return "Message Type: Order Executed At Price Size Message (0x24)"
  end
  if value == 0x25 then
    return "Message Type: Reduce Size Long Message (0x25)"
  end
  if value == 0x26 then
    return "Message Type: Reduce Size Short Message (0x26)"
  end
  if value == 0x27 then
    return "Message Type: Modify Order Long Message (0x27)"
  end
  if value == 0x28 then
    return "Message Type: Modify Order Short Message (0x28)"
  end
  if value == 0x29 then
    return "Message Type: Delete Order Message (0x29)"
  end
  if value == 0x2A then
    return "Message Type: Trade Long Message (0x2A)"
  end
  if value == 0x2B then
    return "Message Type: Trade Short Message (0x2B)"
  end
  if value == 0x30 then
    return "Message Type: Trade Expanded Message (0x30)"
  end
  if value == 0x2C then
    return "Message Type: Trade Break Message (0x2C)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session (0x2D)"
  end
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end
  if value == 0x95 then
    return "Message Type: Auction Update Message (0x95)"
  end
  if value == 0x96 then
    return "Message Type: Auction Summary Message (0x96)"
  end
  if value == 0x98 then
    return "Message Type: Retail Price Improvement Message (0x98)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_type.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_type.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id = {}

-- Size: Order Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size = 8

-- Parse: Order Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding: Reserved

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding = {}

-- Size: Padding
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding.size = 2

-- Parse: Padding
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding.parse = TvbRange.bytes

-- Display: Padding
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding.display = function(value)
  return "Padding: "..value
end

-- Dissect: Padding
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding.parse(range):tohex(false, " ")
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.padding, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Optionally specified. If specified the Executing Broker of firm attributed to
-- this quote.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.participant_id = {}

-- Size: Participant Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.participant_id.size = 4

-- Display: Participant Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.participant_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id: No Value"
  end

  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.participant_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant Id: No Value"
  end

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The limit order price

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price = {}

-- Size: Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.size = 8

-- Parse: Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.parse = TvbRange.le_uint64

-- Display: Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.size
  local range = buffer(offset, length)
  local raw = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.parse(range)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.translate(raw)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The limit order price

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short = {}

-- Size: Price Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.size = 2

-- Parse: Price Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.parse = TvbRange.le_uint

-- Display: Price Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.parse(range)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.translate(raw)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Instrument quantity added to the complex book (may be less than the number entered).

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity = {}

-- Size: Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.size = 4

-- Parse: Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.parse = TvbRange.le_uint

-- Display: Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Instrument quantity being added to the complex book (may be less than the number
-- entered).

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short = {}

-- Size: Quantity Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.size = 2

-- Parse: Quantity Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Collared price at which the periodic auction would trade

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price = {}

-- Size: Reference Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.size = 8

-- Parse: Reference Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.parse = TvbRange.le_uint64

-- Display: Reference Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.size
  local range = buffer(offset, length)
  local raw = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.parse(range)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.translate(raw)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Reg SHO Action Values

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action = {}

-- Size: Reg Sho Action
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.size = 1

-- Parse: Reg Sho Action
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test In Effect (0)",
  ["1"] = "Reg Sho Action: Reg Sho Price Test Restriction In Effect (1)",
}

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.display = function(value)
  return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Quantity: Number of shares/contracts remaining after the execution

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.remaining_quantity = {}

-- Size: Remaining Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.size = 4

-- Parse: Remaining Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.parse = TvbRange.le_uint

-- Display: Remaining Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.display = function(value)
  return "Remaining Quantity: "..value
end

-- Dissect: Remaining Quantity
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.remaining_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Price Improvement

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement = {}

-- Size: Retail Price Improvement
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.size = 1

-- Parse: Retail Price Improvement
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.parse = TvbRange.string

-- Display: Retail Price Improvement
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.labels = {
  ["B"] = "Retail Price Improvement: Buy Side Rpi (B)",
  ["S"] = "Retail Price Improvement: Sell Side Rpi (S)",
  ["A"] = "Retail Price Improvement: Buy And Sell Rpi (A)",
  ["N"] = "Retail Price Improvement: No Rpi (N)",
}

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.display = function(value)
  return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.labels[value] or "Retail Price Improvement: Unknown("..value..")"
end

-- Dissect: Retail Price Improvement
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.retail_price_improvement, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Shares: Paired size of eligible periodic auction orders at the Reference Price.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sell_shares = {}

-- Size: Sell Shares
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sell_shares.size = 4

-- Parse: Sell Shares
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sell_shares.parse = TvbRange.le_uint

-- Display: Sell Shares
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sell_shares.display = function(value)
  return "Sell Shares: "..value
end

-- Dissect: Sell Shares
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sell_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sell_shares.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sell_shares.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sell_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.sell_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sequence = {}

-- Size: Sequence
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sequence.size = 4

-- Parse: Sequence
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sequence.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sequence.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Contracts: Cumulative number of shares/contracts executed during the auction or CMC match

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.shares_contracts = {}

-- Size: Shares Contracts
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.shares_contracts.size = 4

-- Parse: Shares Contracts
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.shares_contracts.parse = TvbRange.le_uint

-- Display: Shares Contracts
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.shares_contracts.display = function(value)
  return "Shares Contracts: "..value
end

-- Dissect: Shares Contracts
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.shares_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.shares_contracts.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.shares_contracts.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.shares_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.shares_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: Order Side

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator = {}

-- Size: Side Indicator
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.size = 1

-- Parse: Side Indicator
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.display = function(value)
  return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Long: Symbol

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long = {}

-- Size: Symbol Long
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.size = 8

-- Display: Symbol Long
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.display = function(value)
  return "Symbol Long: "..value
end

-- Dissect: Symbol Long
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.symbol_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Short: Symbol

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short = {}

-- Size: Symbol Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.size = 6

-- Display: Symbol Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.display = function(value)
  return "Symbol Short: "..value
end

-- Dissect: Symbol Short
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds from midnight Eastern Time

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time = {}

-- Size: Time
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.size = 4

-- Parse: Time
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.parse = TvbRange.le_uint

-- Store: Time
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.current = nil

-- Generated: Time
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.generated = function(value, range, packet, parent)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.display(value)
  local time = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset = {}

-- Size: Time Offset
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size = 4

-- Parse: Time Offset
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status = {}

-- Size: Trading Status
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.size = 1

-- Parse: Trading Status
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.labels = {
  ["A"] = "Trading Status: Accepting Orders For Queuing (A)",
  ["H"] = "Trading Status: Halted (H)",
  ["Q"] = "Trading Status: Quote Only (Q)",
  ["S"] = "Trading Status: Exchange Specific Suspension (S)",
  ["T"] = "Trading Status: Trading (T)",
}

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.display = function(value)
  return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit = {}

-- Size: Unit
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit.size = 1

-- Parse: Unit
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit.parse = TvbRange.uint

-- Display: Unit
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit.size
  local range = buffer(offset, length)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp = {}

-- Translate: Timestamp
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.translate = function(time_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.display = function(time_offset, stored_time, packet)
  -- Raw display mode
  if cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp_format == 0 then
    return "Timestamp: "..(stored_time * 1000000000 + time_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.translate(time_offset, stored_time)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.display(time_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.timestamp, range, value, display)

  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.generated(stored_time, range, packet, parent)

  display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect = function(buffer, offset, packet, parent)
  if cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp_format ~= 0 then
    local stored_time = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.current

    if stored_time ~= nil then
      return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29
-----------------------------------------------------------------------

-- ***********************************************************************
-- Retail Price Improvement Message: This message is a Retail Liquidity Indicator (RLI) that
-- includes symbol and side, but not price and size

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement_message = {}

-- Size: Retail Price Improvement Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.size

-- Display: Retail Price Improvement Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retail Price Improvement Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Printable ASCII
  index, symbol_long = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.dissect(buffer, index, packet, parent)

  -- Retail Price Improvement: Alpha
  index, retail_price_improvement = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retail Price Improvement Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.retail_price_improvement_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary Message: Auction Summary messages are used to disseminate the results of an
-- auction of a complex instrument. An Opening or Re-Opening Auction Summary message for each
-- complex instrument is sent at the conclusion of its Opening or Re-Opening auction and represents
-- Cboe opening price.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.shares_contracts.size

-- Display: Auction Summary Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Printable ASCII
  index, symbol_long = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.dissect(buffer, index, packet, parent)

  -- Auction Opening Type: Alphanumeric
  index, auction_opening_type = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Shares Contracts: Binary
  index, shares_contracts = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.shares_contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Update Message: On the BYX Exchange, Auction Update messages will be sent out at a
-- randomized time between the start of an auction period and the end of the auction period minus 1
-- millisecond to inform participants that a Periodic Auction is taking place

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_update_message = {}

-- Size: Auction Update Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_update_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.buy_shares.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sell_shares.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.size

-- Display: Auction Update Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Update Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Printable ASCII
  index, symbol_long = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary
  index, reference_price = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reference_price.dissect(buffer, index, packet, parent)

  -- Buy Shares: Binary
  index, buy_shares = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.buy_shares.dissect(buffer, index, packet, parent)

  -- Sell Shares: Binary
  index, sell_shares = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sell_shares.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary
  index, indicative_price = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.indicative_price.dissect(buffer, index, packet, parent)

  -- Auction Only Price: Binary
  index, auction_only_price = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_only_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Update Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.auction_update_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of a complex instrument.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status_message = {}

-- Size: Trading Status Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding.size

-- Display: Trading Status Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Printable ASCII
  index, symbol_long = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.dissect(buffer, index, packet, parent)

  -- Trading Status: Alpha
  index, trading_status = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alphanumeric
  index, reg_sho_action = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reg_sho_action.dissect(buffer, index, packet, parent)

  -- Padding: Reserved
  if show.padding then
    index, padding = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.padding.size
  end

  return index
end

-- Dissect: Trading Status Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session: The End of Session message is sent for each unit when the unit shuts down

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.end_of_session = {}

-- Size: End Of Session
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.end_of_session.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size

-- Display: End Of Session
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.end_of_session.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.end_of_session.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.end_of_session.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.end_of_session, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.end_of_session.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.end_of_session.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.end_of_session.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Break Message: The Trade Break message is sent whenever an execution on Cboe is broken.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_break_message = {}

-- Size: Trade Break Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_break_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.size

-- Display: Trade Break Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trade_break_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Expanded Message: The Trade message provides information about executions of complex order
-- auctions on the Cboe complex book.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message = {}

-- Size: Trade Expanded Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.size

-- Display: Trade Expanded Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Expanded Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.dissect(buffer, index, packet, parent)

  -- Symbol Long: Printable ASCII
  index, symbol_long = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Expanded Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trade_expanded_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Short Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_short_message = {}

-- Size: Trade Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_short_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.size

-- Display: Trade Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol Short: Printable ASCII
  index, symbol_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trade_short_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Long Message: The Trade message provides information about executions of complex order
-- auctions on the Cboe complex book.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_long_message = {}

-- Size: Trade Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_long_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.size

-- Display: Trade Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.dissect(buffer, index, packet, parent)

  -- Symbol Short: Printable ASCII
  index, symbol_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.trade_long_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: The Delete Order message is sent whenever an open order is completely
-- canceled. The Order Id refers to the Order Id of the original Add Order message.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.delete_order_message = {}

-- Size: Delete Order Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.delete_order_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size

-- Display: Delete Order Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.delete_order_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Flags: Order Modify Flags

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags = {}

-- Size: Modify Flags
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.size = 1

-- Parse: Modify Flags
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.parse = TvbRange.le_uint

-- Display: Modify Flags
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Display flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Display"
  end
  -- Is Priority flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Priority"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Flags
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.bits = function(range, value, packet, parent)

  -- Display: 1 Bit
  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.display, range, value)

  -- Priority: 1 Bit
  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.priority, range, value)

  -- Unused 6: 6 Bit
  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.unused_6, range, value)
end

-- Dissect: Modify Flags
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.size
  local range = buffer(offset, size)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.modify_flags, range, display)

  if show.structs then
    cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Modify Order Short Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message = {}

-- Size: Modify Order Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.size

-- Display: Modify Order Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.dissect(buffer, index, packet, parent)

  -- Modify Flags: Struct of 3 fields
  index, modify_flags = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.modify_order_short_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Long Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message = {}

-- Size: Modify Order Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.size

-- Display: Modify Order Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Modify Flags: Struct of 3 fields
  index, modify_flags = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.modify_order_long_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Short Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message = {}

-- Size: Reduce Size Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.size

-- Display: Reduce Size Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Quantity Short: Binary
  index, canceled_quantity_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.reduce_size_short_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Long Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message = {}

-- Size: Reduce Size Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.size

-- Display: Reduce Size Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Quantity: Binary
  index, canceled_quantity = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.reduce_size_long_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed At Price Size Message: Order Executed at Price/Size messages are sent when a
-- visible order on the Cboe book is executed in whole or in part at a different price than the
-- limit price on the original Add Order message or the limit order price in the latest Modify Order
-- message referencing the Order Id.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message = {}

-- Size: Order Executed At Price Size Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.size

-- Display: Order Executed At Price Size Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed At Price Size Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.dissect(buffer, index, packet, parent)

  -- Remaining Quantity: Binary
  index, remaining_quantity = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed At Price Size Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.order_executed_at_price_size_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Order Executed messages are sent when a visible order on the Cboe book is
-- executed in whole or in part

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_message = {}

-- Size: Order Executed Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.size

-- Display: Order Executed Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.executed_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.order_executed_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Flags

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags = {}

-- Size: Add Flags
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.size = 1

-- Parse: Add Flags
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.parse = TvbRange.le_uint

-- Display: Add Flags
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Display flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Display"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Add Flags
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.bits = function(range, value, packet, parent)

  -- Display: 1 Bit
  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.display, range, value)

  -- Unused 7: 7 Bit
  tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.unused_7, range, value)
end

-- Dissect: Add Flags
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.size
  local range = buffer(offset, size)
  local value = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.parse(range)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.add_flags, range, display)

  if show.structs then
    cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Order Expanded Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book. Expanded version accommodates larger symbol sizes possible through the ISRA plan.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message = {}

-- Size: Add Order Expanded Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.participant_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.customer_indicator.size

-- Display: Add Order Expanded Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Expanded Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.dissect(buffer, index, packet, parent)

  -- Symbol Long: Printable ASCII
  index, symbol_long = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_long.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 2 fields
  index, add_flags = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.participant_id.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.customer_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Expanded Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.add_order_expanded_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book.

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_short_message = {}

-- Size: Add Order Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.size

-- Display: Add Order Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol Short: Printable ASCII
  index, symbol_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price_short.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 2 fields
  index, add_flags = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Short Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.add_order_short_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_long_message = {}

-- Size: Add Order Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.size

-- Display: Add Order Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.quantity.dissect(buffer, index, packet, parent)

  -- Symbol Short: Printable ASCII
  index, symbol_short = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.symbol_short.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 2 fields
  index, add_flags = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Long Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.add_order_long_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: The Unit Clear message instructs feed recipients to clear all orders for the
-- Cboe book in the unit specified in the Sequenced Unit Header

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_offset.size

-- Display: Unit Clear Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is immediately generated and sent when there is a PITCH event for a
-- given clock second

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_message = {}

-- Size: Time Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_message.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.size

-- Display: Time Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.current = time

  if not packet.visited then
    cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.current.time.last = time
  end

  return index
end

-- Dissect: Time Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.time_message, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.payload = {}

-- Dissect: Payload
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Long Message
  if message_type == 0x21 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Short Message
  if message_type == 0x22 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Expanded Message
  if message_type == 0x2F then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed Message
  if message_type == 0x23 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed At Price Size Message
  if message_type == 0x24 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Long Message
  if message_type == 0x25 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Short Message
  if message_type == 0x26 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Long Message
  if message_type == 0x27 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Short Message
  if message_type == 0x28 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Order Message
  if message_type == 0x29 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.delete_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Long Message
  if message_type == 0x2A then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Short Message
  if message_type == 0x2B then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Expanded Message
  if message_type == 0x30 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Break Message
  if message_type == 0x2C then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trade_break_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session
  if message_type == 0x2D then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.end_of_session.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Update Message
  if message_type == 0x95 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Summary Message
  if message_type == 0x96 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Retail Price Improvement Message
  if message_type == 0x98 then
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.retail_price_improvement_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_header = {}

-- Size: Message Header
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_header.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_length.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_type.size

-- Display: Message Header
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 21 values
  index, message_type = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_header, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message = {}

-- Read runtime size of: Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message_sequence_number, UInt64.new(cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 21 branches
  index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.message, buffer(offset, 0))
    local current = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.heartbeat = {}

-- Display: Heartbeat
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.messages = {}

-- Dispatch: Messages
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.messages.dispatch = {
  [0] = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.heartbeat.dissect,
}

-- Dissect: Messages
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_header = {}

-- Size: Packet Header
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_header.size =
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.length.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_count.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit.size + 
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sequence.size

-- Display: Packet Header
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.fields.packet_header, buffer(offset, 0))
    local index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet = {}

-- Verify required size of Udp packet
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_header.size
end

-- Dissect Packet
cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.data(packet)
  if not packet.visited then
    data.time.frames[packet.number] = data.time.last
  end
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.current = data.time.frames[packet.number]
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.init()
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.time.current = nil
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.current = nil
  cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.conversation.flows = {}
end

-- Dissector for Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29
function omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29, buffer(), omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.description, "("..buffer:len().." Bytes)")
  return cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29 (Udp)
local function omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29
  omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29
omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29:register_heuristic("udp", omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29_udp_heuristic)

-- Register Cboe ByxEquities MulticastDepthOfBook Pitch 2.41.29 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_byxequities_multicastdepthofbook_pitch_v2_41_29)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 2.41.29
--   Date: Wednesday, April 20, 2022
--   Specification: US Equities Options Multicast PITCH Specification.pdf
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
