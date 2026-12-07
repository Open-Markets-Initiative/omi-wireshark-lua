-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22 Protocol
local omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22 = Proto("Omi.Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.22", "Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22")

-- Protocol table
local cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22 Fields
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.accrued_day_variance = ProtoField.new("Accrued Day Variance", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.accrueddayvariance", ftypes.DOUBLE, nil, nil, nil, "Accrued day variance as of the start of the trading day (signed 64-bit decimal with twelve implied decimal places).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.block_volume = ProtoField.new("Block Volume", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.blockvolume", ftypes.UINT32, nil, nil, nil, "Total number of block and derived contracts traded for the day.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.canceled_quantity_long = ProtoField.new("Canceled Quantity Long", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.canceledquantitylong", ftypes.UINT32, nil, nil, nil, "Number of contracts canceled.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.canceled_quantity_short = ProtoField.new("Canceled Quantity Short", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.canceledquantityshort", ftypes.UINT16, nil, nil, nil, "Number of contracts canceled.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.close_price = ProtoField.new("Close Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.closeprice", ftypes.DOUBLE, nil, nil, nil, "The last trade on the day (in any session) will set the Close Price for the day (valid only if Total Volume > 0). Block and ECRP trades (Trade Condition=B or E) do not update Close Price.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.contract_date = ProtoField.new("Contract Date", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.contractdate", ftypes.UINT32, nil, nil, nil, "Populated for single leg instruments only. Zero-filled for spread instruments. The date that should be used in describing the future's third party symbol and the measurement period of the contract.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.contract_size = ProtoField.new("Contract Size", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.contractsize", ftypes.UINT16, nil, nil, nil, "Contract size of Instrument. Contract sizes less than 1 are represented with a 0 value; refer to the product specification for the contract size.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.ecrp_volume = ProtoField.new("Ecrp Volume", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.ecrpvolume", ftypes.UINT32, nil, nil, nil, "Total number of contracts traded for the day.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.epoch_time_utc = ProtoField.new("Epoch Time", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.epochtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.epoch_time = ProtoField.new("Epoch Time", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.epochtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.executed_quantity = ProtoField.new("Executed Quantity", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of contracts executed.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.execution_id = ProtoField.new("Execution Id", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.executionid", ftypes.UINT64, nil, nil, nil, "CFE generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break message.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.expiration_date = ProtoField.new("Expiration Date", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.expirationdate", ftypes.UINT32, nil, nil, nil, "Expiration Date of Instrument.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.feedsymbol", ftypes.STRING, nil, nil, nil, "Six character, base 62 symbol.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.future_leg = ProtoField.new("Future Leg", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.futureleg", ftypes.STRING)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.futures_flags = ProtoField.new("Futures Flags", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.futuresflags", ftypes.STRING, nil, nil, nil, "Futures Flags bitfields")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.futures_symbol = ProtoField.new("Futures Symbol", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.futuressymbol", ftypes.STRING, nil, nil, nil, "Twelve character textual definition of the symbol where the first six characters contain the product symbol, left justified, and padded on the right with spaces, and the right most six characters are the expiration date in YYMMDD format.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.high_price = ProtoField.new("High Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.highprice", ftypes.DOUBLE, nil, nil, nil, "The higher of highest bid price and highest trade price for the day. Block and ECRP trades (Trade Condition=B or E) do not update High Price.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.high_price_is_bid = ProtoField.new("High Price Is Bid", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.highpriceisbid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set if High Price was set by the highest bid (rather than a trade)")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.high_price_valid = ProtoField.new("High Price Valid", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.highpricevalid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set if High Price is a valid value")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.issue = ProtoField.new("Issue", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.issue", ftypes.STRING, nil, nil, nil, "Issue Values")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.leg_count = ProtoField.new("Leg Count", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.legcount", ftypes.UINT8, nil, nil, nil, "Values greater than 0 indicate this is a spread instrument.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.leg_offset = ProtoField.new("Leg Offset", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.legoffset", ftypes.UINT8, nil, nil, nil, "Leg definitions, if any, begin at this offset from the beginning of the message. Possible values are 0 (no legs present) or 45 (spread instrument).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.leg_ratio = ProtoField.new("Leg Ratio", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.legratio", ftypes.INT32, nil, nil, nil, "Leg ratio (positive for buy, negative for sell).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.leg_symbol = ProtoField.new("Leg Symbol", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.legsymbol", ftypes.STRING, nil, nil, nil, "Symbol of leg.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.length = ProtoField.new("Length", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.listing_state = ProtoField.new("Listing State", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.listingstate", ftypes.STRING, nil, nil, nil, "Listing State Values")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.low_price = ProtoField.new("Low Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.lowprice", ftypes.DOUBLE, nil, nil, nil, "The lower of lowest offer price and lowest trade price for the day. Block and ECRP trades (Trade Condition=B or E) do not update Low Price.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.low_price_is_offer = ProtoField.new("Low Price Is Offer", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.lowpriceisoffer", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Set if Low Price was set by the lowest offer (rather than a trade)")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.low_price_valid = ProtoField.new("Low Price Valid", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.lowpricevalid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set if Low Price is a valid value")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.lower_price_limit = ProtoField.new("Lower Price Limit", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.lowerpricelimit", ftypes.DOUBLE)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_count = ProtoField.new("Message Count", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_length = ProtoField.new("Message Length", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_type = ProtoField.new("Message Type", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.midnight_reference_utc = ProtoField.new("Midnight Reference", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.midnightreference.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Midnight Central Time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.midnight_reference = ProtoField.new("Midnight Reference", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.midnightreference", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Midnight Central Time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.num_elapsed_returns = ProtoField.new("Num Elapsed Returns", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.numelapsedreturns", ftypes.UINT16, nil, nil, nil, "Number of elapsed S&P 500 Index returns including the current day.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.num_final_returns = ProtoField.new("Num Final Returns", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.numfinalreturns", ftypes.UINT16, nil, nil, nil, "Number of S&P 500 Index returns used in the Final Settlement Value calculation.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.open_close_valid = ProtoField.new("Open Close Valid", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.openclosevalid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Set if both Open Price and Close Price fields contain valid values")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.open_interest = ProtoField.new("Open Interest", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.openinterest", ftypes.UINT32, nil, nil, nil, "Open Interest for this symbol.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.open_price = ProtoField.new("Open Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.openprice", ftypes.DOUBLE, nil, nil, nil, "The first trade on the day (in any session) will set the Open Price for the day (valid only if Total Volume > 0). Block and ECRP trades (Trade Condition=B or E) do not update Open Price.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.order_id = ProtoField.new("Order Id", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.price_increment = ProtoField.new("Price Increment", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.priceincrement", ftypes.DOUBLE, nil, nil, nil, "Minimum Price Increment.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.price_long = ProtoField.new("Price Long", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.pricelong", ftypes.DOUBLE, nil, nil, nil, "The limit order price.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.price_short = ProtoField.new("Price Short", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.priceshort", ftypes.DOUBLE, nil, nil, nil, "The limit order price.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.quantity_long = ProtoField.new("Quantity Long", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.quantitylong", ftypes.UINT32, nil, nil, nil, "Number of contracts being added to the book (may be less than the number entered).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.quantityshort", ftypes.UINT16, nil, nil, nil, "Number of contracts being added to the book (may be less than the number entered).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.report_symbol = ProtoField.new("Report Symbol", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.reportsymbol", ftypes.STRING, nil, nil, nil, "Symbol for product or underlying security.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.reserved1", ftypes.UINT8, nil, nil, nil, "Reserved. Value will always be zero.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reserved_2 = ProtoField.new("Reserved 2", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.reserved2", ftypes.STRING, nil, nil, nil, "Reserved")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reserved_3 = ProtoField.new("Reserved 3", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.reserved3", ftypes.STRING, nil, nil, nil, "Reserved")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reserved_flags_3 = ProtoField.new("Reserved Flags 3", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.reservedflags3", ftypes.UINT8, nil, base.DEC, 0xE0, "Reserved 5-7 Bits")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reserved_flags_7 = ProtoField.new("Reserved Flags 7", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.reservedflags7", ftypes.UINT8, nil, base.DEC, 0xFE, "Reserved 1-7 Bits")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.sequence = ProtoField.new("Sequence", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.settlement_price = ProtoField.new("Settlement Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.settlementprice", ftypes.DOUBLE)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.sideindicator", ftypes.STRING, nil, nil, nil, "Side Indicator Values")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.summary_flags = ProtoField.new("Summary Flags", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.summaryflags", ftypes.STRING, nil, nil, nil, "Summary Flags bitfields")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.symbol = ProtoField.new("Symbol", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.symbol", ftypes.STRING, nil, nil, nil, "Six character, base 62 symbol.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.time_offset = ProtoField.new("Time Offset", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.time_reference = ProtoField.new("Time Reference", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.timereference", ftypes.UINT32, nil, nil, nil, "Number of whole seconds from midnight Central Time.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.total_volume = ProtoField.new("Total Volume", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.totalvolume", ftypes.UINT32, nil, nil, nil, "Total number of contracts traded for the day, including block and ECRP trades.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trade_condition = ProtoField.new("Trade Condition", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.tradecondition", ftypes.STRING, nil, nil, nil, "Trade Condition Values")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trade_date = ProtoField.new("Trade Date", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.tradedate", ftypes.UINT32, nil, nil, nil, "Current Trade Date")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trading_status = ProtoField.new("Trading Status", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.tradingstatus", ftypes.STRING, nil, nil, nil, "Trading Status Values")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.unit = ProtoField.new("Unit", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.unit_timestamp_utc = ProtoField.new("Unit Timestamp", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.unittimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Unit timestamp expressed as number of whole seconds since the Epoch (Midnight, January 1, 1970 UTC).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.unit_timestamp = ProtoField.new("Unit Timestamp", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.unittimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Unit timestamp expressed as number of whole seconds since the Epoch (Midnight, January 1, 1970 UTC).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.upper_price_limit = ProtoField.new("Upper Price Limit", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.upperpricelimit", ftypes.DOUBLE)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.variance = ProtoField.new("Variance", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.variance", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set for a Variance Future, clear for a Standard Future")

-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22 Framing
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message = ProtoField.new("Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.message", ftypes.STRING)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_header = ProtoField.new("Message Header", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.messageheader", ftypes.STRING)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.packet = ProtoField.new("Packet", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.packet_header = ProtoField.new("Packet Header", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.packetheader", ftypes.STRING)

-- Cboe CfeFutures MulticastDepthOfBook 1.2.22 Application Messages
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.add_order_long_message = ProtoField.new("Add Order Long Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.addorderlongmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the CFE book.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.add_order_short_message = ProtoField.new("Add Order Short Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.addordershortmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the CFE book.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.delete_order_message = ProtoField.new("Delete Order Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.deleteordermessage", ftypes.STRING, nil, nil, nil, "The Delete Order message is sent whenever a booked order is cancelled or leaves the order book.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.end_of_day_summary_message = ProtoField.new("End Of Day Summary Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.endofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The End of Day Summary message is sent immediately after trading ends for a symbol. No more Market Update messages will follow an End of Day Summary message for a particular symbol.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.end_of_session_message = ProtoField.new("End Of Session Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.endofsessionmessage", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down. No more sequenced messages will be delivered for this unit, but heartbeats from the unit may be received.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.futures_instrument_definition_message = ProtoField.new("Futures Instrument Definition Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.futuresinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "The Futures Instrument Definition message can be sent as a sequenced message or an un-sequenced message. It is sent as a sequenced message when the system starts up at the beginning of a trading session or an the instrument is created or modified during a trading day.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.futures_variance_symbol_mapping_message = ProtoField.new("Futures Variance Symbol Mapping Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.futuresvariancesymbolmappingmessage", ftypes.STRING, nil, nil, nil, "The Futures Variance Symbol Mapping message is used to disseminate symbol reference data for S&P 500 Variance Futures (VA Futures) symbols.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.modify_order_long_message = ProtoField.new("Modify Order Long Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.modifyorderlongmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.modify_order_short_message = ProtoField.new("Modify Order Short Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.modifyordershortmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.open_interest_message = ProtoField.new("Open Interest Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.openinterestmessage", ftypes.STRING, nil, nil, nil, "The Open Interest message is sent to communicate a symbol's open interest, usually for the prior trading date.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.order_executed_message = ProtoField.new("Order Executed Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed messages are sent when an order on the CFE book is executed in whole or in part.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.price_limits_message = ProtoField.new("Price Limits Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.pricelimitsmessage", ftypes.STRING, nil, nil, nil, "The Price Limits message is sent out at the start of a session for products subject to price limits per the contract specifications.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reduce_size_long_message = ProtoField.new("Reduce Size Long Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.reducesizelongmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the CFE book is partially reduced.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reduce_size_short_message = ProtoField.new("Reduce Size Short Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.reducesizeshortmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the CFE book is partially reduced.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.settlement_message = ProtoField.new("Settlement Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.settlementmessage", ftypes.STRING, nil, nil, nil, "Settlement messages are used to provide information concerning indicative, approved, or corrected daily and final settlement prices for CFE products.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.time_message = ProtoField.new("Time Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a PITCH event for a given clock second.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.time_reference_message = ProtoField.new("Time Reference Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.timereferencemessage", ftypes.STRING, nil, nil, nil, "The Time Reference message is used to provide a midnight reference point for recipients of the feed. It is sent whenever the system starts up and when the system crosses a midnight boundary.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trade_break_message = ProtoField.new("Trade Break Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.tradebreakmessage", ftypes.STRING, nil, nil, nil, "The Trade Break message is sent whenever an execution on CFE is broken.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trade_long_message = ProtoField.new("Trade Long Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.tradelongmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions that occur off of the CFE book (such as ECRP/Block trades). Trade messages are necessary to calculate CFE execution data.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trade_short_message = ProtoField.new("Trade Short Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.tradeshortmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions that occur off of the CFE book (such as ECRP/Block trades). Trade messages are necessary to calculate CFE execution data.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of a Futures contract.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.transaction_begin_message = ProtoField.new("Transaction Begin Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.transactionbeginmessage", ftypes.STRING, nil, nil, nil, "The Transaction Begin message indicates any subsequent messages, up to the accompanying Transaction End message, are all part of the same transaction block.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.transaction_end_message = ProtoField.new("Transaction End Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.transactionendmessage", ftypes.STRING, nil, nil, nil, "The Transaction End message indicates that a transaction indicated by a previous Transaction Begin message has completed.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.unitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the CFE book in the unit specified in the Sequenced Unit Header message header.")

-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22 Generated Fields
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.future_leg_index = ProtoField.new("Future Leg Index", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.futurelegindex", ftypes.UINT16)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_index = ProtoField.new("Message Index", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.messageindex", ftypes.UINT16)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.messagesequencenumber", ftypes.UINT64)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.timestamp = ProtoField.new("Timestamp", "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.22.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 },
  { 4, "DateTime America/Chicago", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22 Show Options
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.zone_offset = Pref.string("America/Chicago Utc Offset", "", "Offset of America/Chicago from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_application_messages then
    show.application_messages = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_headers then
    show.headers = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_headers
  end
  if show.repeating_groups ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_repeating_groups then
    show.repeating_groups = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_structs then
    show.structs = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_indexes then
    show.indexes = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_sequences then
    show.sequences = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.show_sequences
  end
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp_format ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.timestamp_format then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp_format = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.zone_offset = 0

  if hours then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.zone_offset = -cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.zone_offset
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
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation = {}
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.data = function(packet)
  local key = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.key(packet)
  local data = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.flows[key]
  if data == nil then
    data = { midnight_reference = { last = nil, frames = {} }, time_reference = { last = nil, frames = {} } }
    cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.current = nil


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
-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accrued Day Variance: Accrued day variance as of the start of the trading day (signed 64-bit
-- decimal with twelve implied decimal places).

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance = {}

-- Size: Accrued Day Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.size = 8

-- Parse: Accrued Day Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.parse = TvbRange.le_int64

-- Display: Accrued Day Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.display = function(value)
  return "Accrued Day Variance: "..value
end

-- Translate: Accrued Day Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.translate = function(raw)
  return raw:tonumber()/1000000000000
end

-- Dissect: Accrued Day Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.accrued_day_variance, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Volume: Total number of block and derived contracts traded for the day.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.block_volume = {}

-- Size: Block Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.block_volume.size = 4

-- Parse: Block Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.block_volume.parse = TvbRange.le_uint

-- Display: Block Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.block_volume.display = function(value)
  return "Block Volume: "..value
end

-- Dissect: Block Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.block_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.block_volume.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.block_volume.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.block_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.block_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity Long: Number of contracts canceled.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_long = {}

-- Size: Canceled Quantity Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_long.size = 4

-- Parse: Canceled Quantity Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_long.parse = TvbRange.le_uint

-- Display: Canceled Quantity Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_long.display = function(value)
  return "Canceled Quantity Long: "..value
end

-- Dissect: Canceled Quantity Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_long.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.canceled_quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity Short: Number of contracts canceled.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_short = {}

-- Size: Canceled Quantity Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_short.size = 2

-- Parse: Canceled Quantity Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_short.parse = TvbRange.le_uint

-- Display: Canceled Quantity Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_short.display = function(value)
  return "Canceled Quantity Short: "..value
end

-- Dissect: Canceled Quantity Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_short.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.canceled_quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Close Price: The last trade on the day (in any session) will set the Close Price for the day
-- (valid only if Total Volume > 0). Block and ECRP trades (Trade Condition=B or E) do not update
-- Close Price.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price = {}

-- Size: Close Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.size = 8

-- Parse: Close Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.parse = TvbRange.le_int64

-- Display: Close Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.display = function(value)
  return "Close Price: "..value
end

-- Translate: Close Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Close Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.close_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Date: Populated for single leg instruments only. Zero-filled for spread instruments. The
-- date that should be used in describing the future's third party symbol and the measurement period
-- of the contract.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_date = {}

-- Size: Contract Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_date.size = 4

-- Parse: Contract Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_date.parse = TvbRange.le_uint

-- Display: Contract Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Contract Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Contract Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_date.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_date.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.contract_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Size: Contract size of Instrument. Contract sizes less than 1 are represented with a 0
-- value; refer to the product specification for the contract size.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_size = {}

-- Size: Contract Size
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_size.size = 2

-- Parse: Contract Size
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_size.parse = TvbRange.le_uint

-- Display: Contract Size
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_size.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_size.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ecrp Volume: Total number of contracts traded for the day.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.ecrp_volume = {}

-- Size: Ecrp Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.ecrp_volume.size = 4

-- Parse: Ecrp Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.ecrp_volume.parse = TvbRange.le_uint

-- Display: Ecrp Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.ecrp_volume.display = function(value)
  return "Ecrp Volume: "..value
end

-- Dissect: Ecrp Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.ecrp_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.ecrp_volume.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.ecrp_volume.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.ecrp_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.ecrp_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Epoch Time: Number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.epoch_time = {}

-- Size: Epoch Time
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.epoch_time.size = 4

-- Parse: Epoch Time
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.epoch_time.parse = TvbRange.le_uint

-- Dissect: Epoch Time
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.epoch_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.epoch_time.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.epoch_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.epoch_time
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp_format == 3 then field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.epoch_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of contracts executed.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.executed_quantity = {}

-- Size: Executed Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.executed_quantity.size = 4

-- Parse: Executed Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.executed_quantity.parse = TvbRange.le_uint

-- Display: Executed Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.executed_quantity.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.executed_quantity.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: CFE generated day-unique execution identifier of this execution. Execution Id is
-- also referenced in the Trade Break message.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id = {}

-- Size: Execution Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.size = 8

-- Parse: Execution Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Expiration Date of Instrument.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.expiration_date = {}

-- Size: Expiration Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.expiration_date.size = 4

-- Parse: Expiration Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.expiration_date.parse = TvbRange.le_uint

-- Display: Expiration Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.expiration_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Expiration Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Expiration Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.expiration_date.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.expiration_date.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Symbol: Six character, base 62 symbol.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.feed_symbol = {}

-- Size: Feed Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Futures Symbol: Twelve character textual definition of the symbol where the first six characters
-- contain the product symbol, left justified, and padded on the right with spaces, and the right
-- most six characters are the expiration date in YYMMDD format.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_symbol = {}

-- Size: Futures Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_symbol.size = 12

-- Display: Futures Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_symbol.display = function(value)
  return "Futures Symbol: "..value
end

-- Dissect: Futures Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.futures_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price: The higher of highest bid price and highest trade price for the day. Block and ECRP
-- trades (Trade Condition=B or E) do not update High Price.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price = {}

-- Size: High Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.size = 8

-- Parse: High Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.parse = TvbRange.le_int64

-- Display: High Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: High Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue: Issue Values

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue = {}

-- Size: Issue
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.size = 1

-- Parse: Issue
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.parse = TvbRange.string

-- Display: Issue
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.labels = {
  ["i"] = "Issue: Periodic Indicative Settlement (i)",
  ["I"] = "Issue: Indicative Settlement (I)",
  ["S"] = "Issue: Initial Settlement (S)",
  ["R"] = "Issue: Reissued Settlement (R)",
}

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.display = function(value)
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.labels[value] or "Issue: Unknown("..value..")"
end

-- Dissect: Issue
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.issue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Count: Values greater than 0 indicate this is a spread instrument.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_count = {}

-- Size: Leg Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_count.size = 1

-- Parse: Leg Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_count.parse = TvbRange.uint

-- Display: Leg Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_count.display = function(value)
  return "Leg Count: "..value
end

-- Dissect: Leg Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_count.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_count.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.leg_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Offset: Leg definitions, if any, begin at this offset from the beginning of the message.
-- Possible values are 0 (no legs present) or 45 (spread instrument).

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_offset = {}

-- Size: Leg Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_offset.size = 1

-- Parse: Leg Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_offset.parse = TvbRange.uint

-- Display: Leg Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_offset.display = function(value)
  return "Leg Offset: "..value
end

-- Dissect: Leg Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_offset.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_offset.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.leg_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: Leg ratio (positive for buy, negative for sell).

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_ratio = {}

-- Size: Leg Ratio
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_ratio.size = 4

-- Parse: Leg Ratio
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_ratio.parse = TvbRange.le_int

-- Display: Leg Ratio
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_ratio.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_ratio.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Symbol: Symbol of leg.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_symbol = {}

-- Size: Leg Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_symbol.size = 6

-- Display: Leg Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_symbol.display = function(value)
  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.length = {}

-- Size: Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.length.size = 2

-- Parse: Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.length.parse = TvbRange.le_uint

-- Display: Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.length.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.length.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Listing State: Listing State Values

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state = {}

-- Size: Listing State
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.size = 1

-- Parse: Listing State
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.parse = TvbRange.string

-- Display: Listing State
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.labels = {
  ["A"] = "Listing State: Active (A)",
  ["I"] = "Listing State: Inactive (I)",
  ["T"] = "Listing State: Test (T)",
}

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.display = function(value)
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.labels[value] or "Listing State: Unknown("..value..")"
end

-- Dissect: Listing State
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.listing_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price: The lower of lowest offer price and lowest trade price for the day. Block and ECRP
-- trades (Trade Condition=B or E) do not update Low Price.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price = {}

-- Size: Low Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.size = 8

-- Parse: Low Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.parse = TvbRange.le_int64

-- Display: Low Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Low Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Price Limit

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit = {}

-- Size: Lower Price Limit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.size = 8

-- Parse: Lower Price Limit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.parse = TvbRange.le_int64

-- Display: Lower Price Limit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.display = function(value)
  return "Lower Price Limit: "..value
end

-- Translate: Lower Price Limit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Lower Price Limit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.lower_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_count = {}

-- Size: Message Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_count.size = 1

-- Parse: Message Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_count.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_count.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_length = {}

-- Size: Message Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_length.size = 1

-- Parse: Message Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_length.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_length.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_type = {}

-- Size: Message Type
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_type.size = 1

-- Parse: Message Type
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_type.display = function(value)
  if value == 0xB1 then
    return "Message Type: Time Reference Message (0xB1)"
  end
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0xBB then
    return "Message Type: Futures Instrument Definition Message (0xBB)"
  end
  if value == 0xFA then
    return "Message Type: Futures Variance Symbol Mapping Message (0xFA)"
  end
  if value == 0xBE then
    return "Message Type: Price Limits Message (0xBE)"
  end
  if value == 0x21 then
    return "Message Type: Add Order Long Message (0x21)"
  end
  if value == 0x22 then
    return "Message Type: Add Order Short Message (0x22)"
  end
  if value == 0x23 then
    return "Message Type: Order Executed Message (0x23)"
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
  if value == 0xBC then
    return "Message Type: Transaction Begin Message (0xBC)"
  end
  if value == 0xBD then
    return "Message Type: Transaction End Message (0xBD)"
  end
  if value == 0x2C then
    return "Message Type: Trade Break Message (0x2C)"
  end
  if value == 0xB9 then
    return "Message Type: Settlement Message (0xB9)"
  end
  if value == 0xD3 then
    return "Message Type: Open Interest Message (0xD3)"
  end
  if value == 0xBA then
    return "Message Type: End Of Day Summary Message (0xBA)"
  end
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session Message (0x2D)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_type.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_type.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Midnight Reference: Midnight Central Time reference time for subsequent Time messages, expressed
-- as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference = {}

-- Size: Midnight Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.size = 4

-- Parse: Midnight Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.parse = TvbRange.le_uint

-- Store: Midnight Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.current = nil

-- Generated: Midnight Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.midnight_reference
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp_format == 3 then field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.midnight_reference_utc end
  local midnight_reference = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(midnight_reference)
end

-- Dissect: Midnight Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.midnight_reference
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp_format == 3 then field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.midnight_reference_utc end

  local seconds = value

  -- Read on America/Chicago's clock: the instant moved by the offset the reader states for it
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp_format == 4 and cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.zone_offset ~= 0 then
    local clock = seconds + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.zone_offset
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Midnight Reference: "..os.date("!%Y-%m-%d %H:%M:%S", clock).." America/Chicago")
    return offset + length, value
  end

  tree.add(parent, field, range, NSTime.new(seconds, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Num Elapsed Returns: Number of elapsed S&P 500 Index returns including the current day.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_elapsed_returns = {}

-- Size: Num Elapsed Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_elapsed_returns.size = 2

-- Parse: Num Elapsed Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_elapsed_returns.parse = TvbRange.le_uint

-- Display: Num Elapsed Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_elapsed_returns.display = function(value)
  return "Num Elapsed Returns: "..value
end

-- Dissect: Num Elapsed Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_elapsed_returns.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_elapsed_returns.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_elapsed_returns.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_elapsed_returns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.num_elapsed_returns, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Final Returns: Number of S&P 500 Index returns used in the Final Settlement Value
-- calculation.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_final_returns = {}

-- Size: Num Final Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_final_returns.size = 2

-- Parse: Num Final Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_final_returns.parse = TvbRange.le_uint

-- Display: Num Final Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_final_returns.display = function(value)
  return "Num Final Returns: "..value
end

-- Dissect: Num Final Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_final_returns.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_final_returns.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_final_returns.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_final_returns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.num_final_returns, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest: Open Interest for this symbol.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest = {}

-- Size: Open Interest
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.size = 4

-- Parse: Open Interest
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.parse = TvbRange.le_uint

-- Display: Open Interest
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.display = function(value)
  return "Open Interest: "..value
end

-- Dissect: Open Interest
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.open_interest, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Price: The first trade on the day (in any session) will set the Open Price for the day
-- (valid only if Total Volume > 0). Block and ECRP trades (Trade Condition=B or E) do not update
-- Open Price.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price = {}

-- Size: Open Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.size = 8

-- Parse: Open Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.parse = TvbRange.le_int64

-- Display: Open Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Open Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id = {}

-- Size: Order Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size = 8

-- Parse: Order Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Increment: Minimum Price Increment.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment = {}

-- Size: Price Increment
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.size = 8

-- Parse: Price Increment
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.parse = TvbRange.le_int64

-- Display: Price Increment
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.display = function(value)
  return "Price Increment: "..value
end

-- Translate: Price Increment
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Increment
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.price_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: The limit order price.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long = {}

-- Size: Price Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.size = 8

-- Parse: Price Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.parse = TvbRange.le_int64

-- Display: Price Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The limit order price.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short = {}

-- Size: Price Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.size = 2

-- Parse: Price Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.parse = TvbRange.le_int

-- Display: Price Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Long: Number of contracts being added to the book (may be less than the number entered).

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long = {}

-- Size: Quantity Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.size = 4

-- Parse: Quantity Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.parse = TvbRange.le_uint

-- Display: Quantity Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.display = function(value)
  return "Quantity Long: "..value
end

-- Dissect: Quantity Long
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Number of contracts being added to the book (may be less than the number
-- entered).

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short = {}

-- Size: Quantity Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.size = 2

-- Parse: Quantity Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Report Symbol: Symbol for product or underlying security.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.report_symbol = {}

-- Size: Report Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.report_symbol.size = 6

-- Display: Report Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.report_symbol.display = function(value)
  return "Report Symbol: "..value
end

-- Dissect: Report Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.report_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.report_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.report_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.report_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved. Value will always be zero.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_1 = {}

-- Size: Reserved 1
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_1.size = 1

-- Parse: Reserved 1
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_1.parse = TvbRange.uint

-- Display: Reserved 1
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_1.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reserved_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_2 = {}

-- Size: Reserved 2
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_2.size = 2

-- Display: Reserved 2
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reserved_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_3 = {}

-- Size: Reserved 3
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_3.size = 3

-- Display: Reserved 3
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_3.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reserved_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.sequence = {}

-- Size: Sequence
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.sequence.size = 4

-- Parse: Sequence
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.sequence.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.sequence.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price = {}

-- Size: Settlement Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.size = 8

-- Parse: Settlement Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.parse = TvbRange.le_int64

-- Display: Settlement Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.display = function(value)
  return "Settlement Price: "..value
end

-- Translate: Settlement Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Settlement Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: Side Indicator Values

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator = {}

-- Size: Side Indicator
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.size = 1

-- Parse: Side Indicator
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.display = function(value)
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Six character, base 62 symbol.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol = {}

-- Size: Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size = 6

-- Display: Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset = {}

-- Size: Time Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size = 4

-- Parse: Time Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Reference: Number of whole seconds from midnight Central Time.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference = {}

-- Size: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.size = 4

-- Parse: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.parse = TvbRange.le_uint

-- Store: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.current = nil

-- Generated: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.generated = function(value, range, packet, parent)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.display(value)
  local time_reference = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.time_reference, range, value, display)
  tree.set_generated(time_reference)
end

-- Display: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.display = function(value)
  return "Time Reference: "..value
end

-- Dissect: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.time_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: Total number of contracts traded for the day, including block and ECRP trades.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.total_volume = {}

-- Size: Total Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.total_volume.size = 4

-- Parse: Total Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.total_volume.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.total_volume.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Trade Condition Values

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition = {}

-- Size: Trade Condition
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.size = 1

-- Parse: Trade Condition
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.display = function(value)
  if value == " " then
    return "Trade Condition: Normal Trade (<whitespace>)"
  end
  if value == "O" then
    return "Trade Condition: Opening Trade (O)"
  end
  if value == "S" then
    return "Trade Condition: Spread Trade (S)"
  end
  if value == "B" then
    return "Trade Condition: Block Trade (B)"
  end
  if value == "E" then
    return "Trade Condition: Ecrp Trade (E)"
  end
  if value == "D" then
    return "Trade Condition: Derived (D)"
  end
  if value == "I" then
    return "Trade Condition: Inter Market Spread Trade (I)"
  end

  return "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Current Trade Date

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date = {}

-- Size: Trade Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.size = 4

-- Parse: Trade Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Trading Status Values

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status = {}

-- Size: Trading Status
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.size = 1

-- Parse: Trading Status
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.labels = {
  ["S"] = "Trading Status: Suspended (S)",
  ["Q"] = "Trading Status: Queuing (Q)",
  ["T"] = "Trading Status: Trading (T)",
  ["H"] = "Trading Status: Halted (H)",
}

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.display = function(value)
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit = {}

-- Size: Unit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit.size = 1

-- Parse: Unit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit.parse = TvbRange.uint

-- Display: Unit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Timestamp: Unit timestamp expressed as number of whole seconds since the Epoch (Midnight,
-- January 1, 1970 UTC).

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_timestamp = {}

-- Size: Unit Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_timestamp.size = 4

-- Parse: Unit Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_timestamp.parse = TvbRange.le_uint

-- Dissect: Unit Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_timestamp.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.unit_timestamp
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp_format == 3 then field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.unit_timestamp_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Upper Price Limit

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit = {}

-- Size: Upper Price Limit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.size = 8

-- Parse: Upper Price Limit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.parse = TvbRange.le_int64

-- Display: Upper Price Limit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.display = function(value)
  return "Upper Price Limit: "..value
end

-- Translate: Upper Price Limit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Upper Price Limit
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.upper_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp = {}

-- Translate: Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.translate = function(time_offset, stored_midnight_reference, stored_time_reference)
  return (UInt64.new(stored_midnight_reference) + stored_time_reference) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.display = function(time_offset, stored_midnight_reference, stored_time_reference)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time_reference + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  local format = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.composite = function(buffer, offset, stored_midnight_reference, stored_time_reference, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.translate(time_offset, stored_midnight_reference, stored_time_reference)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.display(time_offset, stored_midnight_reference, stored_time_reference)
  parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.timestamp, range, value, display)

  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.generated(stored_time_reference, range, packet, parent)

  display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.current
  local stored_time_reference = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.current

  if stored_midnight_reference ~= nil and stored_time_reference ~= nil then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.composite(buffer, offset, stored_midnight_reference, stored_time_reference, packet, parent)
  end

  return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session Message: The End of Session message is sent for each unit when the unit shuts
-- down. No more sequenced messages will be delivered for this unit, but heartbeats from the unit
-- may be received.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_session_message = {}

-- Size: End Of Session Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_session_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size

-- Display: End Of Session Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.end_of_session_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of a Futures contract.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status_message = {}

-- Size: Trading Status Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_2.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_3.size

-- Display: Trading Status Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 2: Alpha
  index, reserved_2 = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_2.dissect(buffer, index, packet, parent)

  -- Trading Status: Alpha
  index, trading_status = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 3: Alphanumeric
  index, reserved_3 = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Summary Flags: Summary Flags bitfields

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags = {}

-- Size: Summary Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.size = 1

-- Parse: Summary Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.parse = TvbRange.le_uint

-- Display: Summary Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is High Price Valid flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "High Price Valid"
  end
  -- Is High Price Is Bid flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "High Price Is Bid"
  end
  -- Is Low Price Valid flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Low Price Valid"
  end
  -- Is Low Price Is Offer flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Low Price Is Offer"
  end
  -- Is Open Close Valid flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Open Close Valid"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Summary Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.bits = function(range, value, packet, parent)

  -- High Price Valid: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.high_price_valid, range, value)

  -- High Price Is Bid: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.high_price_is_bid, range, value)

  -- Low Price Valid: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.low_price_valid, range, value)

  -- Low Price Is Offer: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.low_price_is_offer, range, value)

  -- Open Close Valid: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.open_close_valid, range, value)

  -- Reserved Flags 3: 3 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reserved_flags_3, range, value)
end

-- Dissect: Summary Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.size
  local range = buffer(offset, size)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.summary_flags, range, display)

  if show.structs then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- End Of Day Summary Message: The End of Day Summary message is sent immediately after trading ends
-- for a symbol. No more Market Update messages will follow an End of Day Summary message for a
-- particular symbol.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_day_summary_message = {}

-- Size: End Of Day Summary Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_day_summary_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.total_volume.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.block_volume.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.ecrp_volume.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.size

-- Display: End Of Day Summary Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Summary Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.dissect(buffer, index, packet, parent)

  -- Open Interest: Binary
  index, open_interest = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.dissect(buffer, index, packet, parent)

  -- High Price: Binary Price
  index, high_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Binary Price
  index, low_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.low_price.dissect(buffer, index, packet, parent)

  -- Open Price: Binary Price
  index, open_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_price.dissect(buffer, index, packet, parent)

  -- Close Price: Binary Price
  index, close_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.close_price.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.total_volume.dissect(buffer, index, packet, parent)

  -- Block Volume: Binary
  index, block_volume = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.block_volume.dissect(buffer, index, packet, parent)

  -- Ecrp Volume: Binary
  index, ecrp_volume = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.ecrp_volume.dissect(buffer, index, packet, parent)

  -- Summary Flags: Struct of 6 fields
  index, summary_flags = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.summary_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Summary Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.end_of_day_summary_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Open Interest Message: The Open Interest message is sent to communicate a symbol's open interest,
-- usually for the prior trading date.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest_message = {}

-- Size: Open Interest Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.size

-- Display: Open Interest Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open Interest Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.dissect(buffer, index, packet, parent)

  -- Open Interest: Binary
  index, open_interest = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open Interest Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.open_interest_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settlement Message: Settlement messages are used to provide information concerning indicative,
-- approved, or corrected daily and final settlement prices for CFE products.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_message = {}

-- Size: Settlement Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.size

-- Display: Settlement Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Settlement Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.dissect(buffer, index, packet, parent)

  -- Settlement Price: Binary Price
  index, settlement_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_price.dissect(buffer, index, packet, parent)

  -- Issue: Alphanumeric
  index, issue = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.issue.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Settlement Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.settlement_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Break Message: The Trade Break message is sent whenever an execution on CFE is broken.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_break_message = {}

-- Size: Trade Break Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_break_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.size

-- Display: Trade Break Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trade_break_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction End Message: The Transaction End message indicates that a transaction indicated by a
-- previous Transaction Begin message has completed.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_end_message = {}

-- Size: Transaction End Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_end_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size

-- Display: Transaction End Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_end_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction End Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_end_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction End Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_end_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.transaction_end_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_end_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_end_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_end_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction Begin Message: The Transaction Begin message indicates any subsequent messages, up to
-- the accompanying Transaction End message, are all part of the same transaction block.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_begin_message = {}

-- Size: Transaction Begin Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_begin_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size

-- Display: Transaction Begin Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction Begin Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction Begin Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.transaction_begin_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_begin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Short Message: The Trade message provides information about executions that occur off of
-- the CFE book (such as ECRP/Block trades). Trade messages are necessary to calculate CFE execution
-- data.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_short_message = {}

-- Size: Trade Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_short_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.size

-- Display: Trade Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trade_short_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Long Message: The Trade message provides information about executions that occur off of the
-- CFE book (such as ECRP/Block trades). Trade messages are necessary to calculate CFE execution
-- data.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_long_message = {}

-- Size: Trade Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_long_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.size

-- Display: Trade Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Price
  index, price_long = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.trade_long_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: The Delete Order message is sent whenever a booked order is cancelled or
-- leaves the order book.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.delete_order_message = {}

-- Size: Delete Order Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.delete_order_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size

-- Display: Delete Order Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.delete_order_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Short Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_short_message = {}

-- Size: Modify Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_short_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.size

-- Display: Modify Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.modify_order_short_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Long Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_long_message = {}

-- Size: Modify Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_long_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.size

-- Display: Modify Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Price
  index, price_long = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.modify_order_long_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Short Message: Reduce Size messages are sent when a visible order on the CFE book is
-- partially reduced.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_short_message = {}

-- Size: Reduce Size Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_short_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_short.size

-- Display: Reduce Size Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Quantity Short: Binary
  index, canceled_quantity_short = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reduce_size_short_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Long Message: Reduce Size messages are sent when a visible order on the CFE book is
-- partially reduced.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_long_message = {}

-- Size: Reduce Size Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_long_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_long.size

-- Display: Reduce Size Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Quantity Long: Binary
  index, canceled_quantity_long = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.canceled_quantity_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reduce_size_long_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Order Executed messages are sent when an order on the CFE book is
-- executed in whole or in part.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_executed_message = {}

-- Size: Order Executed Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_executed_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.executed_quantity.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.size

-- Display: Order Executed Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.executed_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.order_executed_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Message: An Add Order message represents a newly accepted visible order on the
-- CFE book.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_short_message = {}

-- Size: Add Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_short_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.size

-- Display: Add Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.add_order_short_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Message: An Add Order message represents a newly accepted visible order on the CFE
-- book.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_long_message = {}

-- Size: Add Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_long_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.size

-- Display: Add Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.quantity_long.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Price
  index, price_long = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.add_order_long_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Limits Message: The Price Limits message is sent out at the start of a session for products
-- subject to price limits per the contract specifications.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_limits_message = {}

-- Size: Price Limits Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_limits_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.size

-- Display: Price Limits Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_limits_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Limits Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_limits_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect(buffer, index, packet, parent)

  -- Upper Price Limit: Binary Price
  index, upper_price_limit = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.upper_price_limit.dissect(buffer, index, packet, parent)

  -- Lower Price Limit: Binary Price
  index, lower_price_limit = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.lower_price_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Limits Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_limits_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.price_limits_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_limits_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_limits_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_limits_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Futures Variance Symbol Mapping Message: The Futures Variance Symbol Mapping message is used to
-- disseminate symbol reference data for S&P 500 Variance Futures (VA Futures) symbols.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_variance_symbol_mapping_message = {}

-- Size: Futures Variance Symbol Mapping Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_variance_symbol_mapping_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_timestamp.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.feed_symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_final_returns.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_elapsed_returns.size

-- Display: Futures Variance Symbol Mapping Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_variance_symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Futures Variance Symbol Mapping Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_variance_symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Unit Timestamp: Binary
  index, unit_timestamp = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_timestamp.dissect(buffer, index, packet, parent)

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.feed_symbol.dissect(buffer, index, packet, parent)

  -- Futures Symbol: Alphanumeric
  index, futures_symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_symbol.dissect(buffer, index, packet, parent)

  -- Accrued Day Variance: Signed Binary
  index, accrued_day_variance = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.accrued_day_variance.dissect(buffer, index, packet, parent)

  -- Num Final Returns: Binary
  index, num_final_returns = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_final_returns.dissect(buffer, index, packet, parent)

  -- Num Elapsed Returns: Binary
  index, num_elapsed_returns = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.num_elapsed_returns.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Futures Variance Symbol Mapping Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_variance_symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.futures_variance_symbol_mapping_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_variance_symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_variance_symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_variance_symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Future Leg

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.future_leg = {}

-- Size: Future Leg
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.future_leg.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_ratio.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_symbol.size

-- Display: Future Leg
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.future_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Future Leg
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.future_leg.fields = function(buffer, offset, packet, parent, future_leg_index)
  local index = offset

  -- Implicit Future Leg Index
  if future_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.future_leg_index, future_leg_index)
    tree.set_generated(iteration)
  end

  -- Leg Ratio: Signed Binary
  index, leg_ratio = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_ratio.dissect(buffer, index, packet, parent)

  -- Leg Symbol: Alphanumeric
  index, leg_symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Future Leg
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.future_leg.dissect = function(buffer, offset, packet, parent, future_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.future_leg, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.future_leg.fields(buffer, offset, packet, parent, future_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.future_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.future_leg.fields(buffer, offset, packet, parent, future_leg_index)
  end
end

-- ***********************************************************************
-- Futures Flags: Futures Flags bitfields

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags = {}

-- Size: Futures Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.size = 1

-- Parse: Futures Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.parse = TvbRange.le_uint

-- Display: Futures Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Variance flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Variance"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Futures Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.bits = function(range, value, packet, parent)

  -- Variance: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.variance, range, value)

  -- Reserved Flags 7: 7 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.reserved_flags_7, range, value)
end

-- Dissect: Futures Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.size
  local range = buffer(offset, size)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.futures_flags, range, display)

  if show.structs then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Futures Instrument Definition Message: The Futures Instrument Definition message can be sent as a
-- sequenced message or an un-sequenced message. It is sent as a sequenced message when the system
-- starts up at the beginning of a trading session or an the instrument is created or modified
-- during a trading day.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_instrument_definition_message = {}

-- Calculate size of: Futures Instrument Definition Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_instrument_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_timestamp.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.report_symbol.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.expiration_date.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_size.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_count.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_offset.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_1.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_date.size

  -- Calculate field size from count
  local future_leg_count = buffer(offset + index - 7, 1):uint()
  index = index + future_leg_count * 10

  return index
end

-- Display: Futures Instrument Definition Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Futures Instrument Definition Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.symbol.dissect(buffer, index, packet, parent)

  -- Unit Timestamp: Binary
  index, unit_timestamp = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_timestamp.dissect(buffer, index, packet, parent)

  -- Report Symbol: Alphanumeric
  index, report_symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.report_symbol.dissect(buffer, index, packet, parent)

  -- Futures Flags: Struct of 2 fields
  index, futures_flags = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_flags.dissect(buffer, index, packet, parent)

  -- Expiration Date: Binary Date
  index, expiration_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.expiration_date.dissect(buffer, index, packet, parent)

  -- Contract Size: Binary
  index, contract_size = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_size.dissect(buffer, index, packet, parent)

  -- Listing State: Alphanumeric
  index, listing_state = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.listing_state.dissect(buffer, index, packet, parent)

  -- Price Increment: Binary Price
  index, price_increment = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_increment.dissect(buffer, index, packet, parent)

  -- Leg Count: Binary
  index, leg_count = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_count.dissect(buffer, index, packet, parent)

  -- Leg Offset: Binary
  index, leg_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.leg_offset.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  index, reserved_1 = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reserved_1.dissect(buffer, index, packet, parent)

  -- Contract Date: Binary Date
  index, contract_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.contract_date.dissect(buffer, index, packet, parent)

  -- Repeating: Future Leg
  for future_leg_index = 1, leg_count do
    index, future_leg = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.future_leg.dissect(buffer, index, packet, parent, future_leg_index)
  end

  return index
end

-- Dissect: Futures Instrument Definition Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.futures_instrument_definition_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: The Unit Clear message instructs feed recipients to clear all orders for the
-- CFE book in the unit specified in the Sequenced Unit Header message header.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_clear_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size

-- Display: Unit Clear Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is immediately generated and sent when there is a PITCH event for a
-- given clock second.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_message = {}

-- Size: Time Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.epoch_time.size

-- Display: Time Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Reference: Binary
  index, time_reference = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.dissect(buffer, index, packet, parent)

  -- Store Time Reference Value
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.current = time_reference

  if not packet.visited then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.current.time_reference.last = time_reference
  end

  -- Epoch Time: Binary
  index, epoch_time = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.epoch_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.time_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Reference Message: The Time Reference message is used to provide a midnight reference point
-- for recipients of the feed. It is sent whenever the system starts up and when the system crosses
-- a midnight boundary.

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference_message = {}

-- Size: Time Reference Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.size

-- Display: Time Reference Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Reference Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Midnight Reference: Binary
  index, midnight_reference = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.dissect(buffer, index, packet, parent)

  -- Store Midnight Reference Value
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.current = midnight_reference

  if not packet.visited then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.current.midnight_reference.last = midnight_reference
  end

  -- Time Reference: Binary
  index, time_reference = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.dissect(buffer, index, packet, parent)

  -- Store Time Reference Value
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.current = time_reference

  if not packet.visited then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.current.time_reference.last = time_reference
  end

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Reference Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.time_reference_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.payload = {}

-- Dissect: Payload
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Reference Message
  if message_type == 0xB1 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Futures Instrument Definition Message
  if message_type == 0xBB then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_instrument_definition_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Futures Variance Symbol Mapping Message
  if message_type == 0xFA then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.futures_variance_symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Price Limits Message
  if message_type == 0xBE then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.price_limits_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Long Message
  if message_type == 0x21 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Short Message
  if message_type == 0x22 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.add_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed Message
  if message_type == 0x23 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Long Message
  if message_type == 0x25 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Short Message
  if message_type == 0x26 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.reduce_size_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Long Message
  if message_type == 0x27 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Short Message
  if message_type == 0x28 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.modify_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Order Message
  if message_type == 0x29 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.delete_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Long Message
  if message_type == 0x2A then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Short Message
  if message_type == 0x2B then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction Begin Message
  if message_type == 0xBC then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_begin_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction End Message
  if message_type == 0xBD then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.transaction_end_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Break Message
  if message_type == 0x2C then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trade_break_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Settlement Message
  if message_type == 0xB9 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.settlement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Open Interest Message
  if message_type == 0xD3 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.open_interest_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Day Summary Message
  if message_type == 0xBA then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_day_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session Message
  if message_type == 0x2D then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.end_of_session_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_header = {}

-- Size: Message Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_header.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_length.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_type.size

-- Display: Message Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 24 values
  index, message_type = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_header, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message = {}

-- Read runtime size of: Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message_sequence_number, UInt64.new(cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 24 branches
  index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.message, buffer(offset, 0))
    local current = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.heartbeat = {}

-- Display: Heartbeat
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.messages = {}

-- Dispatch: Messages
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.messages.dispatch = {
  [0] = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.heartbeat.dissect,
}

-- Dissect: Messages
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_header = {}

-- Size: Packet Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_header.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.length.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_count.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.sequence.size

-- Display: Packet Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.fields.packet_header, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet = {}

-- Verify required size of Udp packet
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_header.size
end

-- Dissect Packet
cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.data(packet)
  if not packet.visited then
    data.midnight_reference.frames[packet.number] = data.midnight_reference.last
    data.time_reference.frames[packet.number] = data.time_reference.last
    data.time_reference.frames[packet.number] = data.time_reference.last
  end
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.current = data.midnight_reference.frames[packet.number]
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.current = data.time_reference.frames[packet.number]
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.current = data.time_reference.frames[packet.number]
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.init()
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.midnight_reference.current = nil
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.time_reference.current = nil
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.current = nil
  cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.conversation.flows = {}
end

-- Dissector for Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22
function omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22, buffer(), omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.description, "("..buffer:len().." Bytes)")
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22 (Udp)
local function omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22
  omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22:register_heuristic("udp", omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22_udp_heuristic)

-- Register Cboe CfeFutures MulticastDepthOfBook Pitch 1.2.22 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_2_22)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.2.22
--   Since: 1.2.21
--   Date: Monday, September 28, 2026
--   Specification: technical-specifications-cboe-titanium-cboe-futures-exchange-multicast-depth-of-book-pitch-specification.pdf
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
