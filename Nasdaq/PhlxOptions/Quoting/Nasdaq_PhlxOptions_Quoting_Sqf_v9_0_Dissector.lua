-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions Quoting Sqf 9.0 Protocol
local omi_nasdaq_phlxoptions_quoting_sqf_v9_0 = Proto("Omi.Nasdaq.PhlxOptions.Quoting.Sqf.v9.0", "Nasdaq PhlxOptions Quoting Sqf 9.0")

-- Protocol table
local nasdaq_phlxoptions_quoting_sqf_v9_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions Quoting Sqf 9.0 Fields
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.phlxoptions.quoting.sqf.v9.0.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.phlxoptions.quoting.sqf.v9.0.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_counter_value = ProtoField.new("Active Counter Value", "nasdaq.phlxoptions.quoting.sqf.v9.0.activecountervalue", ftypes.UINT32, nil, nil, nil, "Risk counter value after processing replenishment request.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.ask_price = ProtoField.new("Ask Price", "nasdaq.phlxoptions.quoting.sqf.v9.0.askprice", ftypes.DOUBLE)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.ask_sequence = ProtoField.new("Ask Sequence", "nasdaq.phlxoptions.quoting.sqf.v9.0.asksequence", ftypes.UINT64, nil, nil, nil, "Day-unique order reference number assigned by NASDAQ to the Sell side of the quote")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.ask_size = ProtoField.new("Ask Size", "nasdaq.phlxoptions.quoting.sqf.v9.0.asksize", ftypes.UINT32)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.auction_duration = ProtoField.new("Auction Duration", "nasdaq.phlxoptions.quoting.sqf.v9.0.auctionduration", ftypes.UINT32, nil, nil, nil, "Duration of the auction")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.auction_event = ProtoField.new("Auction Event", "nasdaq.phlxoptions.quoting.sqf.v9.0.auctionevent", ftypes.STRING, nil, nil, nil, "S=Start, U=Auction Update, E=End of Auction")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.auction_id = ProtoField.new("Auction Id", "nasdaq.phlxoptions.quoting.sqf.v9.0.auctionid", ftypes.UINT32, nil, nil, nil, "The exchange assigned Auction ID as provided in the Auction Notification message if applicable.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.auction_type = ProtoField.new("Auction Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.auctiontype", ftypes.STRING, nil, nil, nil, "Auction Type Field")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.badge = ProtoField.new("Badge", "nasdaq.phlxoptions.quoting.sqf.v9.0.badge", ftypes.STRING, nil, nil, nil, "Participant identifier")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.best_response_price = ProtoField.new("Best Response Price", "nasdaq.phlxoptions.quoting.sqf.v9.0.bestresponseprice", ftypes.DOUBLE, nil, nil, nil, "Best response price; 0 if not disclosed")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.best_response_size = ProtoField.new("Best Response Size", "nasdaq.phlxoptions.quoting.sqf.v9.0.bestresponsesize", ftypes.UINT32, nil, nil, nil, "Aggregated quantity at best response price; 0 if not disclosed")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.bid_price = ProtoField.new("Bid Price", "nasdaq.phlxoptions.quoting.sqf.v9.0.bidprice", ftypes.DOUBLE)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.bid_sequence = ProtoField.new("Bid Sequence", "nasdaq.phlxoptions.quoting.sqf.v9.0.bidsequence", ftypes.UINT64, nil, nil, nil, "Day-unique order reference number assigned by NASDAQ to the Bid side of the quote")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.bid_size = ProtoField.new("Bid Size", "nasdaq.phlxoptions.quoting.sqf.v9.0.bidsize", ftypes.UINT32)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.block_status_code = ProtoField.new("Block Status Code", "nasdaq.phlxoptions.quoting.sqf.v9.0.blockstatuscode", ftypes.STRING, nil, nil, nil, "See Status Code Appendix")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.closing_type = ProtoField.new("Closing Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.closingtype", ftypes.STRING, nil, nil, nil, "N=Normal Hours, L=Late Hours, W=WCO Early Closing 12:00 Noon, E=Extended Close (extended trading hours edition)")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.cmta = ProtoField.new("Cmta", "nasdaq.phlxoptions.quoting.sqf.v9.0.cmta", ftypes.UINT32, nil, nil, nil, "0 when auction not flagged Attributable")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_legs = ProtoField.new("Complex Legs", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexlegs", ftypes.STRING, nil, nil, nil, "Leg Definitions, Repeated Number Of Legs times")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quotes = ProtoField.new("Complex Quotes", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexquotes", ftypes.STRING, nil, nil, nil, "Quotes of a Complex Quote Block")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.contracts = ProtoField.new("Contracts", "nasdaq.phlxoptions.quoting.sqf.v9.0.contracts", ftypes.UINT32, nil, nil, nil, "Volume of contracts to sweep")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.cross_id = ProtoField.new("Cross Id", "nasdaq.phlxoptions.quoting.sqf.v9.0.crossid", ftypes.UINT32, nil, nil, nil, "Identifies the execution. Can be matched with the Cross Id in the Clearing Trade Interface (CTI) messages")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.cum_qty = ProtoField.new("Cum Qty", "nasdaq.phlxoptions.quoting.sqf.v9.0.cumqty", ftypes.UINT32, nil, nil, nil, "Total execution volume that will trigger a rapid fire within the interval 1 <= n <= MAX_INT")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.debit_credit = ProtoField.new("Debit Credit", "nasdaq.phlxoptions.quoting.sqf.v9.0.debitcredit", ftypes.STRING, nil, nil, nil, "Indicates whether the specified sweep price is debit or credit: D=Sweep Price is Debit, C=Sweep Price is Credit, space=Sweep Price is 0.0")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.phlxoptions.quoting.sqf.v9.0.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.delta = ProtoField.new("Delta", "nasdaq.phlxoptions.quoting.sqf.v9.0.delta", ftypes.UINT32, nil, nil, nil, "1 <= n <= MAX_INT")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.detailed_quote_responses = ProtoField.new("Detailed Quote Responses", "nasdaq.phlxoptions.quoting.sqf.v9.0.detailedquoteresponses", ftypes.STRING, nil, nil, nil, "1-200 quote responses of a Detailed Quote Block Reply, one per quote of the submitted block")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.event_code = ProtoField.new("Event Code", "nasdaq.phlxoptions.quoting.sqf.v9.0.eventcode", ftypes.STRING, nil, nil, nil, "See System Event Codes")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.exec_flag = ProtoField.new("Exec Flag", "nasdaq.phlxoptions.quoting.sqf.v9.0.execflag", ftypes.STRING, nil, nil, nil, "0=None, 1=AON")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.expiration = ProtoField.new("Expiration", "nasdaq.phlxoptions.quoting.sqf.v9.0.expiration", ftypes.UINT16, nil, nil, nil, "Expiration Field: year (bits 0-6, 0-99), month (bits 7-10) and day (bits 11-15) encoded into a 2 byte integer; bit 15 is the least significant bit")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.firm_id = ProtoField.new("Firm Id", "nasdaq.phlxoptions.quoting.sqf.v9.0.firmid", ftypes.STRING, nil, nil, nil, "Spaces when auction not flagged Attributable")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.flex_dac_legs = ProtoField.new("Flex Dac Legs", "nasdaq.phlxoptions.quoting.sqf.v9.0.flexdaclegs", ftypes.STRING, nil, nil, nil, "Auction Notification leg definitions, to be used in future to support Delta-Adjusted at Close functionality on Flex")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.heartbeat_timeout = ProtoField.new("Heartbeat Timeout", "nasdaq.phlxoptions.quoting.sqf.v9.0.heartbeattimeout", ftypes.UINT24, nil, nil, nil, "Client Heartbeat Timeout in milliseconds, in ASCII. Failure to receive a message or a heartbeat for the specified duration causes the server socket to close")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.instrument_id = ProtoField.new("Instrument Id", "nasdaq.phlxoptions.quoting.sqf.v9.0.instrumentid", ftypes.UINT32, nil, nil, nil, "Simple Instrument ID")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.instrument_type = ProtoField.new("Instrument Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.instrumenttype", ftypes.STRING, nil, nil, nil, "S=Simple Instruments, C=Complex Instruments")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.interval = ProtoField.new("Interval", "nasdaq.phlxoptions.quoting.sqf.v9.0.interval", ftypes.UINT16, nil, nil, nil, "Time interval (in milliseconds) 100 <= n <= 30,000")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.leg_id = ProtoField.new("Leg Id", "nasdaq.phlxoptions.quoting.sqf.v9.0.legid", ftypes.UINT8, nil, nil, nil, "Leg reference of the strategy involved in the execution: the index of the leg, starting at zero, in the Complex Instrument Directory message")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.leg_instrument_id = ProtoField.new("Leg Instrument Id", "nasdaq.phlxoptions.quoting.sqf.v9.0.leginstrumentid", ftypes.UINT32, nil, nil, nil, "Leg Instrument ID, 0 (zero) for stock leg")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.leg_ratio = ProtoField.new("Leg Ratio", "nasdaq.phlxoptions.quoting.sqf.v9.0.legratio", ftypes.UINT32, nil, nil, nil, "Strategy Leg Ratio")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.leg_side = ProtoField.new("Leg Side", "nasdaq.phlxoptions.quoting.sqf.v9.0.legside", ftypes.STRING, nil, nil, nil, "B=Buy side sweep (Leg), S=Sell side sweep (Leg)")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.liquidity_indicator = ProtoField.new("Liquidity Indicator", "nasdaq.phlxoptions.quoting.sqf.v9.0.liquidityindicator", ftypes.UINT8)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.match_id = ProtoField.new("Match Id", "nasdaq.phlxoptions.quoting.sqf.v9.0.matchid", ftypes.UINT32, nil, nil, nil, "Identifies the component of an execution")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.matched_volume = ProtoField.new("Matched Volume", "nasdaq.phlxoptions.quoting.sqf.v9.0.matchedvolume", ftypes.UINT32, nil, nil, nil, "For Opening Auction indicates matched volume at the specified price; for all other auction types set to 0")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.message_id = ProtoField.new("Message Id", "nasdaq.phlxoptions.quoting.sqf.v9.0.messageid", ftypes.UINT64, nil, nil, nil, "Message ID. Binary data type: any combination of bits.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.mpv = ProtoField.new("Mpv", "nasdaq.phlxoptions.quoting.sqf.v9.0.mpv", ftypes.STRING, nil, nil, nil, "See MPV")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.msar_type = ProtoField.new("Msar Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.msartype", ftypes.STRING, nil, nil, nil, "A=Auction Response, M=SQF Market Sweep")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.multiplier = ProtoField.new("Multiplier", "nasdaq.phlxoptions.quoting.sqf.v9.0.multiplier", ftypes.UINT8, nil, nil, nil, "Spread Multiplier")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.nanoseconds = ProtoField.new("Nanoseconds", "nasdaq.phlxoptions.quoting.sqf.v9.0.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds portion of the timestamp (0 to 999999999)")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.notification_type = ProtoField.new("Notification Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.notificationtype", ftypes.STRING, nil, nil, nil, "E=Executed, C=Cancelled")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.number_of_flex_dac_legs = ProtoField.new("Number Of Flex Dac Legs", "nasdaq.phlxoptions.quoting.sqf.v9.0.numberofflexdaclegs", ftypes.UINT8, nil, nil, nil, "To be used in future to support Delta-Adjusted at Close functionality on Flex.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.number_of_legs = ProtoField.new("Number Of Legs", "nasdaq.phlxoptions.quoting.sqf.v9.0.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs in the combo.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.occ_account = ProtoField.new("Occ Account", "nasdaq.phlxoptions.quoting.sqf.v9.0.occaccount", ftypes.UINT32, nil, nil, nil, "Account number used for clearing give up. 0 when auction not flagged Attributable")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.option_type = ProtoField.new("Option Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.optiontype", ftypes.STRING, nil, nil, nil, "C=Call, P=Put")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.order_capacity = ProtoField.new("Order Capacity", "nasdaq.phlxoptions.quoting.sqf.v9.0.ordercapacity", ftypes.STRING, nil, nil, nil, "Capacity Indicator. Not displayed for NOM and NTX Options")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.order_type = ProtoField.new("Order Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.ordertype", ftypes.STRING, nil, nil, nil, "L=Limit, M=Market, N=Not Disclosed")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.phlxoptions.quoting.sqf.v9.0.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.password = ProtoField.new("Password", "nasdaq.phlxoptions.quoting.sqf.v9.0.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.percentage = ProtoField.new("Percentage", "nasdaq.phlxoptions.quoting.sqf.v9.0.percentage", ftypes.UINT16, nil, nil, nil, "Displayed size percentage 1 <= n <= MAX INT")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.permitted = ProtoField.new("Permitted", "nasdaq.phlxoptions.quoting.sqf.v9.0.permitted", ftypes.STRING, nil, nil, nil, "Y=Permitted, N=Not Permitted")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.price = ProtoField.new("Price", "nasdaq.phlxoptions.quoting.sqf.v9.0.price", ftypes.DOUBLE, nil, nil, nil, "Price at which to sweep")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.price_6 = ProtoField.new("Price 6", "nasdaq.phlxoptions.quoting.sqf.v9.0.price6", ftypes.DOUBLE, nil, nil, nil, "Execution Price (6.6 format)")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.price_protection = ProtoField.new("Price Protection", "nasdaq.phlxoptions.quoting.sqf.v9.0.priceprotection", ftypes.STRING, nil, nil, nil, "L=Local Market, N=National Market")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.purge_reason = ProtoField.new("Purge Reason", "nasdaq.phlxoptions.quoting.sqf.v9.0.purgereason", ftypes.STRING, nil, nil, nil, "S=System initiated, Q=Anti-Internalize")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_count = ProtoField.new("Quote Count", "nasdaq.phlxoptions.quoting.sqf.v9.0.quotecount", ftypes.UINT16, nil, nil, nil, "Number of quotes in the message (1 to 200)")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_id = ProtoField.new("Quote Id", "nasdaq.phlxoptions.quoting.sqf.v9.0.quoteid", ftypes.UINT64, nil, nil, nil, "Firm defined quote identifier reported on clearing executions. Overrides the message identifier on clearing executions. Binary data type.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_responses = ProtoField.new("Quote Responses", "nasdaq.phlxoptions.quoting.sqf.v9.0.quoteresponses", ftypes.STRING, nil, nil, nil, "1-200 quote responses of a Quote Block Reply, one per quote of the submitted block")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_status_code = ProtoField.new("Quote Status Code", "nasdaq.phlxoptions.quoting.sqf.v9.0.quotestatuscode", ftypes.STRING, nil, nil, nil, "See Status Code Appendix")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reentry_indicator = ProtoField.new("Reentry Indicator", "nasdaq.phlxoptions.quoting.sqf.v9.0.reentryindicator", ftypes.STRING, nil, nil, nil, "N=Normal, R=Re-entry")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reentry_scope = ProtoField.new("Reentry Scope", "nasdaq.phlxoptions.quoting.sqf.v9.0.reentryscope", ftypes.STRING, nil, nil, nil, "N=User requested (Simple Instruments), n=User requested (Complex Instruments), K=Post-Killswitch (All Instruments)")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.phlxoptions.quoting.sqf.v9.0.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.replenishment_value = ProtoField.new("Replenishment Value", "nasdaq.phlxoptions.quoting.sqf.v9.0.replenishmentvalue", ftypes.UINT32, nil, nil, nil, "Number of contracts for replenishment or 0 for full replenishment. Full replenishment is required after underlying purge")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.requested_replenishment_value = ProtoField.new("Requested Replenishment Value", "nasdaq.phlxoptions.quoting.sqf.v9.0.requestedreplenishmentvalue", ftypes.UINT32, nil, nil, nil, "Echo requested replenishment value")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.phlxoptions.quoting.sqf.v9.0.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.phlxoptions.quoting.sqf.v9.0.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_1 = ProtoField.new("Reserved 1", "nasdaq.phlxoptions.quoting.sqf.v9.0.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved field with value zero")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_16 = ProtoField.new("Reserved 16", "nasdaq.phlxoptions.quoting.sqf.v9.0.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_32 = ProtoField.new("Reserved 32", "nasdaq.phlxoptions.quoting.sqf.v9.0.reserved32", ftypes.BYTES, nil, nil, nil, "Reserved for future enhancements")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_4 = ProtoField.new("Reserved 4", "nasdaq.phlxoptions.quoting.sqf.v9.0.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future enhancements")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_8 = ProtoField.new("Reserved 8", "nasdaq.phlxoptions.quoting.sqf.v9.0.reserved8", ftypes.BYTES, nil, nil, nil, "Unused")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_9 = ProtoField.new("Reserved 9", "nasdaq.phlxoptions.quoting.sqf.v9.0.reserved9", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.seconds = ProtoField.new("Seconds", "nasdaq.phlxoptions.quoting.sqf.v9.0.seconds", ftypes.UINT32, nil, nil, nil, "Seconds portion of the timestamp: whole seconds after midnight, US Eastern Time (0 to 86399)")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.phlxoptions.quoting.sqf.v9.0.securitysymbol", ftypes.STRING, nil, nil, nil, "Industry assigned security symbol for the option contract")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sent_timestamp_utc = ProtoField.new("Sent Timestamp", "nasdaq.phlxoptions.quoting.sqf.v9.0.senttimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UNIX epoch time in nanoseconds. Time the message is sent to the Exchange; passed to CAT")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sent_timestamp = ProtoField.new("Sent Timestamp", "nasdaq.phlxoptions.quoting.sqf.v9.0.senttimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UNIX epoch time in nanoseconds. Time the message is sent to the Exchange; passed to CAT")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sequence = ProtoField.new("Sequence", "nasdaq.phlxoptions.quoting.sqf.v9.0.sequence", ftypes.UINT64, nil, nil, nil, "Relative sequence of the underlying purge processed by the matching engine. Quotes/purges with higher sequence number occur after quotes/purges with lower sequence number")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Two character SQF Message Type (Type/Subtype) of the sequenced message")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_unsequenced_message_type = ProtoField.new("Server Unsequenced Message Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.serverunsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Two character SQF Message Type (Type/Subtype) of the unsequenced message sent by the server")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.set_contract_limit = ProtoField.new("Set Contract Limit", "nasdaq.phlxoptions.quoting.sqf.v9.0.setcontractlimit", ftypes.UINT32, nil, nil, nil, "Current Set Contract limit for triggering purge")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.set_value = ProtoField.new("Set Value", "nasdaq.phlxoptions.quoting.sqf.v9.0.setvalue", ftypes.UINT32, nil, nil, nil, "Absolute value of new contract limit for self-replenishment purge")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.side = ProtoField.new("Side", "nasdaq.phlxoptions.quoting.sqf.v9.0.side", ftypes.STRING, nil, nil, nil, "B=Buy side sweep, S=Sell side sweep")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quotes = ProtoField.new("Simple Quotes", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplequotes", ftypes.STRING, nil, nil, nil, "Quotes of a Simple Quote Block (short form)")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quotes_long_form = ProtoField.new("Simple Quotes Long Form", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplequoteslongform", ftypes.STRING, nil, nil, nil, "Quotes of a Simple Quote Block (long form)")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.status_code = ProtoField.new("Status Code", "nasdaq.phlxoptions.quoting.sqf.v9.0.statuscode", ftypes.STRING, nil, nil, nil, "See Status Code Appendix")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.stock_leg_short_sale = ProtoField.new("Stock Leg Short Sale", "nasdaq.phlxoptions.quoting.sqf.v9.0.stocklegshortsale", ftypes.STRING, nil, nil, nil, "N=Not Applicable, H=Sell Short, E=Sell Short Exempt. If this is a quote for a stock combo StockLegShortSale may be set to H or E. In all other cases value N should be used")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.strike_price = ProtoField.new("Strike Price", "nasdaq.phlxoptions.quoting.sqf.v9.0.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the explicit strike price of the option.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sub_version = ProtoField.new("Sub Version", "nasdaq.phlxoptions.quoting.sqf.v9.0.subversion", ftypes.UINT8, nil, nil, nil, "Sub-version of the SQF Quote Interface. Currently set to 0")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.subscription = ProtoField.new("Subscription", "nasdaq.phlxoptions.quoting.sqf.v9.0.subscription", ftypes.STRING, nil, nil, nil, "A list of notification types to be included in the current session, 0 or more types padded with spaces on the right: U=Underlying Permission Notification, M=Opening Spread Multiplier Notification, F=MM Parameter Definition Notification, f=ActiveQP/Self-Replenishment Parameter Definition Notification, R=Rapid-Fire Configuration Notification (to be deprecated), H=Simple Instrument Trading Action, h=Complex Instrument Trading Action, A=Auction Notification, Z=Underlying and Instrument Purge Notifications (NU/ND), E=Market Reentry Notification, Q=Simple Quote Execution Notification, q=Complex Quote Execution Notification, e=Complex Quote Leg Execution Notification, O=Simple MSAR Notification, o=Complex MSAR Notification, L=Complex MSAR Leg Notification, I=Order Exposure Notification (Auction Notification for Order Exposure only)")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.tradable = ProtoField.new("Tradable", "nasdaq.phlxoptions.quoting.sqf.v9.0.tradable", ftypes.STRING, nil, nil, nil, "Y=Option is tradable, N=Option is not tradable")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.trading_state = ProtoField.new("Trading State", "nasdaq.phlxoptions.quoting.sqf.v9.0.tradingstate", ftypes.STRING, nil, nil, nil, "H=Halt in effect, T=Trading Resumed")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying = ProtoField.new("Underlying", "nasdaq.phlxoptions.quoting.sqf.v9.0.underlying", ftypes.STRING, nil, nil, nil, "Underlying Stock Symbol")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.phlxoptions.quoting.sqf.v9.0.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Denotes the unique underlying stock symbol for the option symbol. Normally matches the stock symbol.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.phlxoptions.quoting.sqf.v9.0.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Two character SQF Message Type (Type/Subtype) of the unsequenced message sent by the client")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.username = ProtoField.new("Username", "nasdaq.phlxoptions.quoting.sqf.v9.0.username", ftypes.STRING, nil, nil, nil, "Session username")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.valid_quote_count = ProtoField.new("Valid Quote Count", "nasdaq.phlxoptions.quoting.sqf.v9.0.validquotecount", ftypes.UINT16, nil, nil, nil, "The number of valid quotes in the submitted quote block. A valid quote is a quote or purge (0 x 0 quote) that has a Quote Status Code of space")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.vega = ProtoField.new("Vega", "nasdaq.phlxoptions.quoting.sqf.v9.0.vega", ftypes.UINT32, nil, nil, nil, "1 <= n <= MAX_INT")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.version = ProtoField.new("Version", "nasdaq.phlxoptions.quoting.sqf.v9.0.version", ftypes.UINT8, nil, nil, nil, "Version of the SQF Quote Interface. Currently set to 9")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.volume = ProtoField.new("Volume", "nasdaq.phlxoptions.quoting.sqf.v9.0.volume", ftypes.UINT32, nil, nil, nil, "Total execution volume that will trigger a rapid fire interval within the interval")

-- Nasdaq PhlxOptions Quoting Sqf 9.0 Framing
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.client_packet = ProtoField.new("Tcp Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.clientpacket", ftypes.STRING, nil, nil, nil, "Sqf Packet sent by the client")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.client_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.phlxoptions.quoting.sqf.v9.0.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_packet = ProtoField.new("Tcp Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.serverpacket", ftypes.STRING, nil, nil, nil, "Sqf Packet sent by the server")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.phlxoptions.quoting.sqf.v9.0.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq PhlxOptions Quoting 9.0 Application Messages
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_qp_self_replenishment_parameter_definition_notification_message = ProtoField.new("Active Qp Self Replenishment Parameter Definition Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.activeqpselfreplenishmentparameterdefinitionnotificationmessage", ftypes.STRING, nil, nil, nil, "Optionally delivered contract limit on the badges configured for ActiveQP. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_qp_self_replenishment_request_reentry_message = ProtoField.new("Active Qp Self Replenishment Request Reentry Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.activeqpselfreplenishmentrequestreentrymessage", ftypes.STRING, nil, nil, nil, "ActiveQP/Self-Replenishment Request/Reentry Message: partial replenishment (removes a number of contracts from the Active QP counter) or full replenishment/reentry (value 0).")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_qp_self_replenishment_request_reentry_reply_message = ProtoField.new("Active Qp Self Replenishment Request Reentry Reply Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.activeqpselfreplenishmentrequestreentryreplymessage", ftypes.STRING, nil, nil, nil, "Acknowledgement for the ActiveQP Request/Reentry Message. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_qp_self_replenishment_set_limit_message = ProtoField.new("Active Qp Self Replenishment Set Limit Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.activeqpselfreplenishmentsetlimitmessage", ftypes.STRING, nil, nil, nil, "ActiveQP/Self-Replenishment Set Limit Message: sets the contract limit for self-replenishment purge.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_qp_self_replenishment_set_limit_reply_message = ProtoField.new("Active Qp Self Replenishment Set Limit Reply Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.activeqpselfreplenishmentsetlimitreplymessage", ftypes.STRING, nil, nil, nil, "Acknowledgement message for Set Limit Message. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.add_complex_instrument_reply_message = ProtoField.new("Add Complex Instrument Reply Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.addcomplexinstrumentreplymessage", ftypes.STRING, nil, nil, nil, "Response to the Add Complex Instrument Request (AC) indicating the validity of the request. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.add_complex_instrument_request_message = ProtoField.new("Add Complex Instrument Request Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.addcomplexinstrumentrequestmessage", ftypes.STRING, nil, nil, nil, "Defines a new complex instrument. A valid request results in an Add Complex Instrument Reply with Status Code space and a Complex Instrument Directory message.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.auction_notification_message = ProtoField.new("Auction Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.auctionnotificationmessage", ftypes.STRING, nil, nil, nil, "Announces start, update or end of an Auction (Block, Exposure, Flash, Facilitation, Solicitation, PIM) for simple, complex and stock combo instruments. An end of auction notification has all fields after Auction ID zeroed and blanked out. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_instrument_directory_message = ProtoField.new("Complex Instrument Directory Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexinstrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "Sent when a new complex strategy is created for the first time. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_instrument_trading_action_message = ProtoField.new("Complex Instrument Trading Action Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexinstrumenttradingactionmessage", ftypes.STRING, nil, nil, nil, "Relays changes in trading status for a complex strategy. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_msar_accept_message = ProtoField.new("Complex Msar Accept Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexmsaracceptmessage", ftypes.STRING, nil, nil, nil, "The Complex MSAR Request was accepted by the matching engine. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_msar_leg_notification_message = ProtoField.new("Complex Msar Leg Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexmsarlegnotificationmessage", ftypes.STRING, nil, nil, nil, "Leg-level information on the execution/out of an MSAR for a complex instrument. Precedes the corresponding Complex MSAR Notification. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_msar_notification_message = ProtoField.new("Complex Msar Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexmsarnotificationmessage", ftypes.STRING, nil, nil, nil, "Complex MSAR Execution Notification: the Complex MSAR Request has been executed or cancelled. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_msar_reject_message = ProtoField.new("Complex Msar Reject Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexmsarrejectmessage", ftypes.STRING, nil, nil, nil, "The Complex MSAR Request is invalid and therefore rejected. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_msar_request_message = ProtoField.new("Complex Msar Request Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexmsarrequestmessage", ftypes.STRING, nil, nil, nil, "MSAR request for a complex instrument. Price cannot be negative; the Debit/Credit indicator gives the sign.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quote_block_detailed_message = ProtoField.new("Complex Quote Block Detailed Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexquoteblockdetailedmessage", ftypes.STRING, nil, nil, nil, "Complex Quote Block including SentTimestamp, results in a Detailed Quote Block Reply (Qs).")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quote_block_message = ProtoField.new("Complex Quote Block Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexquoteblockmessage", ftypes.STRING, nil, nil, nil, "Complex Quote Block including SentTimestamp, results in a regular Quote Block Reply (QS). Bid/Ask prices for complex instruments can be zero or negative.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quote_execution_notification_message = ProtoField.new("Complex Quote Execution Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexquoteexecutionnotificationmessage", ftypes.STRING, nil, nil, nil, "Informs the participant that its quote for a given complex instrument has been executed. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quote_leg_execution_notification_message = ProtoField.new("Complex Quote Leg Execution Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexquotelegexecutionnotificationmessage", ftypes.STRING, nil, nil, nil, "Leg level execution of a quote in a complex instrument. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.detailed_quote_block_reply_message = ProtoField.new("Detailed Quote Block Reply Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.detailedquoteblockreplymessage", ftypes.STRING, nil, nil, nil, "Detailed Quote Reply Message including SentTimestamp. Response to Qa, Qm and Qd; adds individual Bid/Ask sequence numbers. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.instrument_purge_notification_message = ProtoField.new("Instrument Purge Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.instrumentpurgenotificationmessage", ftypes.STRING, nil, nil, nil, "Informs the firm that its quotes for a given simple or complex instrument have been purged. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.market_reentry_notification_message = ProtoField.new("Market Reentry Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.marketreentrynotificationmessage", ftypes.STRING, nil, nil, nil, "Informs that risk protection triggered by rapid fire/purge has been reset for the specified scope. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.market_reentry_reply_message = ProtoField.new("Market Reentry Reply Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.marketreentryreplymessage", ftypes.STRING, nil, nil, nil, "Market Reentry Reply Message. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.market_reentry_request_message = ProtoField.new("Market Reentry Request Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.marketreentryrequestmessage", ftypes.STRING, nil, nil, nil, "Market Reentry Message: resets risk protection previously triggered by a Rapid Fire/Curtailment event or a user Purge request.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.mm_parameter_definition_notification_message = ProtoField.new("Mm Parameter Definition Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.mmparameterdefinitionnotificationmessage", ftypes.STRING, nil, nil, nil, "Optionally delivered participant per-underlying/instrument type configuration settings. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.mm_parameter_definition_reply_message = ProtoField.new("Mm Parameter Definition Reply Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.mmparameterdefinitionreplymessage", ftypes.STRING, nil, nil, nil, "Response to the MM Parameter Definition Request (AE) indicating the validity of the request. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.mm_parameter_definition_request_message = ProtoField.new("Mm Parameter Definition Request Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.mmparameterdefinitionrequestmessage", ftypes.STRING, nil, nil, nil, "Sets the Rapid Fire/Curtailment parameters (CumQty, Percentage, Delta, Vega and Interval) per underlying and instrument type. Rejected if the badge is configured for ActiveQP.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.msar_accept_message = ProtoField.new("Msar Accept Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.msaracceptmessage", ftypes.STRING, nil, nil, nil, "The MSAR Request was accepted by the matching engine. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.msar_reject_message = ProtoField.new("Msar Reject Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.msarrejectmessage", ftypes.STRING, nil, nil, nil, "The MSAR Request is invalid and therefore rejected. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.notification_subscription_reply_message = ProtoField.new("Notification Subscription Reply Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.notificationsubscriptionreplymessage", ftypes.STRING, nil, nil, nil, "Reply to a Notification Subscription Request. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.notification_subscription_request_message = ProtoField.new("Notification Subscription Request Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.notificationsubscriptionrequestmessage", ftypes.STRING, nil, nil, nil, "Modifies the set of optional notification types delivered on the current session.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.opening_rotation_quote_spread_multiplier_notification_message = ProtoField.new("Opening Rotation Quote Spread Multiplier Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.openingrotationquotespreadmultipliernotificationmessage", ftypes.STRING, nil, nil, nil, "Quote Spread Multiplier Message: sent once per underlying permitted on the port and whenever the effective multiplier changes intraday. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_block_reply_message = ProtoField.new("Quote Block Reply Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.quoteblockreplymessage", ftypes.STRING, nil, nil, nil, "Quote Block Reply Message including SentTimestamp. Response to QA, QM and QD. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.rapid_fire_config_notification_message = ProtoField.new("Rapid Fire Config Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.rapidfireconfignotificationmessage", ftypes.STRING, nil, nil, nil, "Rapid Fire/Curtailment Config Notification, Phlx, NOM and NTX only (replaced by MM Parameter Definition Notification for ISE, GEMX and MRX). Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.rapid_fire_config_reply_message = ProtoField.new("Rapid Fire Config Reply Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.rapidfireconfigreplymessage", ftypes.STRING, nil, nil, nil, "Rapid-Fire Config Reply Message. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.rapid_fire_config_request_message = ProtoField.new("Rapid Fire Config Request Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.rapidfireconfigrequestmessage", ftypes.STRING, nil, nil, nil, "Rapid Fire/Curtailment Config Request. Supported on Phlx, NOM and NTX; replaced by the MM Parameter Definition messages.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_instrument_directory_message = ProtoField.new("Simple Instrument Directory Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.simpleinstrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "Disseminated at the start of each trading day for all symbols trading on the system, and intra-day when attributes change. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_instrument_trading_action_message = ProtoField.new("Simple Instrument Trading Action Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.simpleinstrumenttradingactionmessage", ftypes.STRING, nil, nil, nil, "Relays changes in trading status for a simple instrument. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_msar_notification_message = ProtoField.new("Simple Msar Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplemsarnotificationmessage", ftypes.STRING, nil, nil, nil, "Execution Notification Message: the MSAR Request for a given simple instrument has been executed or cancelled. The Side field reflects the side being swept. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_msar_request_message = ProtoField.new("Simple Msar Request Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplemsarrequestmessage", ftypes.STRING, nil, nil, nil, "SQF Market Sweep and Auction Response (MSAR) request for a simple instrument. A size of zero cancels a prior auction response for the same instrument/price/side.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quote_block_long_form_detailed_message = ProtoField.new("Simple Quote Block Long Form Detailed Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplequoteblocklongformdetailedmessage", ftypes.STRING, nil, nil, nil, "Simple Quote Block (long form) including SentTimestamp, results in a Detailed Quote Block Reply (Qs).")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quote_block_long_form_message = ProtoField.new("Simple Quote Block Long Form Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplequoteblocklongformmessage", ftypes.STRING, nil, nil, nil, "Simple Quote Block (long form) including SentTimestamp, results in a regular Quote Block Reply (QS). Adds a per quote QuoteID.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quote_block_short_form_detailed_message = ProtoField.new("Simple Quote Block Short Form Detailed Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplequoteblockshortformdetailedmessage", ftypes.STRING, nil, nil, nil, "Simple Quote Block (short form) including SentTimestamp, results in a Detailed Quote Block Reply (Qs).")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quote_block_short_form_message = ProtoField.new("Simple Quote Block Short Form Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplequoteblockshortformmessage", ftypes.STRING, nil, nil, nil, "Simple Quote Block (short form) including SentTimestamp, results in a regular Quote Block Reply (QS). Up to 200 quotes for simple instruments; the MessageID identifies the whole block.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quote_execution_notification_message = ProtoField.new("Simple Quote Execution Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplequoteexecutionnotificationmessage", ftypes.STRING, nil, nil, nil, "Informs the firm that its quote for a given simple instrument has been executed. Only sent if subscribed. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "Signals a market or data feed handler event. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying_permission_notification_message = ProtoField.new("Underlying Permission Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.underlyingpermissionnotificationmessage", ftypes.STRING, nil, nil, nil, "Sent once per badge/underlying pair, typically right after the instrument directory messages, and intra-day when permissions change. Sequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying_purge_notification_message = ProtoField.new("Underlying Purge Notification Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.underlyingpurgenotificationmessage", ftypes.STRING, nil, nil, nil, "Informs the firm that all the quotes for instruments associated with the given underlying have been purged (user request, Rapid Fire/ActiveQP risk protection or Kill-Switch). Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying_purge_reply_message = ProtoField.new("Underlying Purge Reply Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.underlyingpurgereplymessage", ftypes.STRING, nil, nil, nil, "Underlying Purge Reply Message including SentTimestamp. Unsequenced.")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying_purge_request_message = ProtoField.new("Underlying Purge Request Message", "nasdaq.phlxoptions.quoting.sqf.v9.0.underlyingpurgerequestmessage", ftypes.STRING, nil, nil, nil, "Underlying Purge Message including SentTimestamp: pulls all quotes for all options contracts of the specified underlying and inhibits new quotes until reentry.")

-- Nasdaq PhlxOptions Quoting 9.0 Session Messages
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.client_heartbeat_packet = ProtoField.new("Client Heartbeat Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.clientheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.end_of_session_packet = ProtoField.new("End Of Session Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.endofsessionpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.logout_request_packet = ProtoField.new("Logout Request Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.logoutrequestpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_heartbeat_packet = ProtoField.new("Server Heartbeat Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.serverheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_unsequenced_data_packet = ProtoField.new("Server Unsequenced Data Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.serverunsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets sent by the server carry unsequenced messages from the server to the client. They are delivered on a best-effort basis and do not advance the sequence number")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.phlxoptions.quoting.sqf.v9.0.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq PhlxOptions Quoting Sqf 9.0 Generated Fields
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_legs_index = ProtoField.new("Complex Legs Index", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexlegsindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quotes_index = ProtoField.new("Complex Quotes Index", "nasdaq.phlxoptions.quoting.sqf.v9.0.complexquotesindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.detailed_quote_responses_index = ProtoField.new("Detailed Quote Responses Index", "nasdaq.phlxoptions.quoting.sqf.v9.0.detailedquoteresponsesindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.flex_dac_legs_index = ProtoField.new("Flex Dac Legs Index", "nasdaq.phlxoptions.quoting.sqf.v9.0.flexdaclegsindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_responses_index = ProtoField.new("Quote Responses Index", "nasdaq.phlxoptions.quoting.sqf.v9.0.quoteresponsesindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quotes_index = ProtoField.new("Simple Quotes Index", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplequotesindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quotes_long_form_index = ProtoField.new("Simple Quotes Long Form Index", "nasdaq.phlxoptions.quoting.sqf.v9.0.simplequoteslongformindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.phlxoptions.quoting.sqf.v9.0.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.not_a_number = ProtoExpert.new("nasdaq.phlxoptions.quoting.sqf.v9.0.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.undecoded = ProtoExpert.new("nasdaq.phlxoptions.quoting.sqf.v9.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.trailing_bytes = ProtoExpert.new("nasdaq.phlxoptions.quoting.sqf.v9.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.packet_length_too_small = ProtoExpert.new("nasdaq.phlxoptions.quoting.sqf.v9.0.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq PhlxOptions Quoting Sqf 9.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_phlxoptions_quoting_sqf_v9_0.timestamp_format = 3

-- assumed connection role
local role_enum = {
  { 1, "Resolve from the conversation", 0 },
  { 2, "Initiator", 1 },
  { 3, "Acceptor", 2 }
}


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq PhlxOptions Quoting Sqf 9.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.repeating_groups = true
show.session_messages = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Nasdaq PhlxOptions Quoting Sqf 9.0 Show Options
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_headers then
    show.headers = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_padding then
    show.padding = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_repeating_groups then
    show.repeating_groups = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_structs then
    show.structs = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_indexes then
    show.indexes = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_sequences then
    show.sequences = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.show_sequences
  end
  if nasdaq_phlxoptions_quoting_sqf_v9_0.timestamp_format ~= omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.timestamp_format then
    nasdaq_phlxoptions_quoting_sqf_v9_0.timestamp_format = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.timestamp_format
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
nasdaq_phlxoptions_quoting_sqf_v9_0.conversation = {}
nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_phlxoptions_quoting_sqf_v9_0.stream_frame = nil
nasdaq_phlxoptions_quoting_sqf_v9_0.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.data = function(packet)
  local key = nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.key(packet)
  local data = nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.current = nil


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

-- ascii digits as an unsigned 64 bit value, nil when the run is no number
ascii_to_uint64 = function(str)
  -- UInt64.new reads a leading zero as octal, so "0045296" would read as 298
  local significant = str:match("^%s*0*(%d+)%s*$")

  if significant == nil then
    return nil
  end

  local value = UInt64.new(significant)

  -- UInt64.new stops at its maximum rather than failing, so a wider run is read back
  if #significant > 19 and tostring(value) ~= significant then
    return nil
  end

  return value
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Nasdaq PhlxOptions Quoting Sqf 9.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_session = {}

-- Size: Accepted Session
nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Active Counter Value: Risk counter value after processing replenishment request.

nasdaq_phlxoptions_quoting_sqf_v9_0.active_counter_value = {}

-- Size: Active Counter Value
nasdaq_phlxoptions_quoting_sqf_v9_0.active_counter_value.size = 4

-- Parse: Active Counter Value
nasdaq_phlxoptions_quoting_sqf_v9_0.active_counter_value.parse = TvbRange.uint

-- Display: Active Counter Value
nasdaq_phlxoptions_quoting_sqf_v9_0.active_counter_value.display = function(value)
  return "Active Counter Value: "..value
end

-- Dissect: Active Counter Value
nasdaq_phlxoptions_quoting_sqf_v9_0.active_counter_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.active_counter_value.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.active_counter_value.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.active_counter_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_counter_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price

nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price = {}

-- Size: Ask Price
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.size = 4

-- Parse: Ask Price
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.parse = TvbRange.int

-- Display: Ask Price
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Ask Price
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.parse(range)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.translate(raw)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Sequence: Day-unique order reference number assigned by NASDAQ to the Sell side of the quote

nasdaq_phlxoptions_quoting_sqf_v9_0.ask_sequence = {}

-- Size: Ask Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_sequence.size = 8

-- Parse: Ask Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_sequence.parse = TvbRange.uint64

-- Display: Ask Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_sequence.display = function(value)
  return "Ask Sequence: "..value
end

-- Dissect: Ask Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_sequence.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_sequence.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_sequence.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.ask_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size

nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size = {}

-- Size: Ask Size
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.size = 4

-- Parse: Ask Size
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.parse = TvbRange.uint

-- Display: Ask Size
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.display = function(value)
  return "Ask Size: "..value
end

-- Dissect: Ask Size
nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.ask_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Duration: Duration of the auction

nasdaq_phlxoptions_quoting_sqf_v9_0.auction_duration = {}

-- Size: Auction Duration
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_duration.size = 4

-- Parse: Auction Duration
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_duration.parse = TvbRange.uint

-- Display: Auction Duration
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_duration.display = function(value)
  return "Auction Duration: "..value
end

-- Dissect: Auction Duration
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_duration.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_duration.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_duration.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_duration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.auction_duration, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Event: S=Start, U=Auction Update, E=End of Auction

nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event = {}

-- Size: Auction Event
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.size = 1

-- Parse: Auction Event
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.parse = TvbRange.string

-- Display: Auction Event
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.labels = {
  ["S"] = "Auction Event: Start (S)",
  ["U"] = "Auction Event: Auction Update (U)",
  ["E"] = "Auction Event: End Of Auction (E)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.labels[value] or "Auction Event: Unknown("..value..")"
end

-- Dissect: Auction Event
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.auction_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: The exchange assigned Auction ID as provided in the Auction Notification message if
-- applicable.

nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id = {}

-- Size: Auction Id
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size = 4

-- Parse: Auction Id
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.parse = TvbRange.uint

-- Display: Auction Id
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Auction Type Field

nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type = {}

-- Size: Auction Type
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.size = 1

-- Parse: Auction Type
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.parse = TvbRange.string

-- Display: Auction Type
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.labels = {
  ["B"] = "Auction Type: Block Order Auction (B)",
  ["C"] = "Auction Type: Combo Exposure Auction (C)",
  ["I"] = "Auction Type: Order Exposure (I)",
  ["O"] = "Auction Type: Opening Auction (O)",
  ["P"] = "Auction Type: Pim Auction (P)",
  ["H"] = "Auction Type: Facilitation Auction (H)",
  ["S"] = "Auction Type: Solicitation Auction (S)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Badge: Participant identifier

nasdaq_phlxoptions_quoting_sqf_v9_0.badge = {}

-- Size: Badge
nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size = 4

-- Display: Badge
nasdaq_phlxoptions_quoting_sqf_v9_0.badge.display = function(value)
  return "Badge: "..value
end

-- Dissect: Badge
nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.badge, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Response Price: Best response price; 0 if not disclosed

nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price = {}

-- Size: Best Response Price
nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.size = 4

-- Parse: Best Response Price
nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.parse = TvbRange.int

-- Display: Best Response Price
nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.display = function(value)
  return "Best Response Price: "..value
end

-- Translate: Best Response Price
nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Best Response Price
nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.parse(range)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.translate(raw)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.best_response_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Response Size: Aggregated quantity at best response price; 0 if not disclosed

nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_size = {}

-- Size: Best Response Size
nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_size.size = 4

-- Parse: Best Response Size
nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_size.parse = TvbRange.uint

-- Display: Best Response Size
nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_size.display = function(value)
  return "Best Response Size: "..value
end

-- Dissect: Best Response Size
nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_size.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.best_response_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price

nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price = {}

-- Size: Bid Price
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.size = 4

-- Parse: Bid Price
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.parse = TvbRange.int

-- Display: Bid Price
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Bid Price
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.parse(range)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.translate(raw)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Sequence: Day-unique order reference number assigned by NASDAQ to the Bid side of the quote

nasdaq_phlxoptions_quoting_sqf_v9_0.bid_sequence = {}

-- Size: Bid Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_sequence.size = 8

-- Parse: Bid Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_sequence.parse = TvbRange.uint64

-- Display: Bid Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_sequence.display = function(value)
  return "Bid Sequence: "..value
end

-- Dissect: Bid Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_sequence.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_sequence.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_sequence.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.bid_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size

nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size = {}

-- Size: Bid Size
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.size = 4

-- Parse: Bid Size
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.parse = TvbRange.uint

-- Display: Bid Size
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Status Code: See Status Code Appendix

nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code = {}

-- Size: Block Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.size = 1

-- Parse: Block Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.parse = TvbRange.string

-- Display: Block Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.display = function(value)
  if value == " " then
    return "Block Status Code: Valid Request (<whitespace>)"
  end
  if value == "A" then
    return "Block Status Code: Invalid Badge (A)"
  end
  if value == "B" then
    return "Block Status Code: Invalid Instrument Underlying (B)"
  end
  if value == "C" then
    return "Block Status Code: Not Permitted (C)"
  end
  if value == "D" then
    return "Block Status Code: Invalid Side (D)"
  end
  if value == "E" then
    return "Block Status Code: Invalid Size (E)"
  end
  if value == "F" then
    return "Block Status Code: Invalid Price (F)"
  end
  if value == "G" then
    return "Block Status Code: Invalid Spread (G)"
  end
  if value == "H" then
    return "Block Status Code: Invalid Indicator Attribute (H)"
  end
  if value == "I" then
    return "Block Status Code: Reentry Required (I)"
  end
  if value == "J" then
    return "Block Status Code: Opening Rotation In Progress (J)"
  end
  if value == "K" then
    return "Block Status Code: Kill Switch Reentry Required (K)"
  end
  if value == "L" then
    return "Block Status Code: Full Replenishment Required (L)"
  end
  if value == "M" then
    return "Block Status Code: Active Counter Exceeded (M)"
  end
  if value == "N" then
    return "Block Status Code: Too Late To Act (N)"
  end
  if value == "P" then
    return "Block Status Code: Not In Free Trading (P)"
  end
  if value == "Q" then
    return "Block Status Code: Invalid Auction Information (Q)"
  end
  if value == "R" then
    return "Block Status Code: Market Closed (R)"
  end
  if value == "S" then
    return "Block Status Code: Post Only Reprice (S)"
  end
  if value == "T" then
    return "Block Status Code: Request Pending (T)"
  end
  if value == "Y" then
    return "Block Status Code: Invalid Format Bad Block (Y)"
  end
  if value == "Z" then
    return "Block Status Code: System Error (Z)"
  end

  return "Block Status Code: Unknown("..value..")"
end

-- Dissect: Block Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.block_status_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Type: N=Normal Hours, L=Late Hours, W=WCO Early Closing 12:00 Noon, E=Extended Close
-- (extended trading hours edition)

nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type = {}

-- Size: Closing Type
nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.size = 1

-- Parse: Closing Type
nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.parse = TvbRange.string

-- Display: Closing Type
nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.labels = {
  ["N"] = "Closing Type: Normal Hours (N)",
  ["L"] = "Closing Type: Late Hours (L)",
  ["W"] = "Closing Type: Wco Early Closing (W)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.labels[value] or "Closing Type: Unknown("..value..")"
end

-- Dissect: Closing Type
nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.closing_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cmta: 0 when auction not flagged Attributable

nasdaq_phlxoptions_quoting_sqf_v9_0.cmta = {}

-- Size: Cmta
nasdaq_phlxoptions_quoting_sqf_v9_0.cmta.size = 4

-- Parse: Cmta
nasdaq_phlxoptions_quoting_sqf_v9_0.cmta.parse = TvbRange.uint

-- Display: Cmta
nasdaq_phlxoptions_quoting_sqf_v9_0.cmta.display = function(value)
  return "Cmta: "..value
end

-- Dissect: Cmta
nasdaq_phlxoptions_quoting_sqf_v9_0.cmta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.cmta.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.cmta.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.cmta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.cmta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts: Volume of contracts to sweep

nasdaq_phlxoptions_quoting_sqf_v9_0.contracts = {}

-- Size: Contracts
nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size = 4

-- Parse: Contracts
nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.parse = TvbRange.uint

-- Display: Contracts
nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.display = function(value)
  return "Contracts: "..value
end

-- Dissect: Contracts
nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Id: Identifies the execution. Can be matched with the Cross Id in the Clearing Trade
-- Interface (CTI) messages

nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id = {}

-- Size: Cross Id
nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.size = 4

-- Parse: Cross Id
nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.parse = TvbRange.uint

-- Display: Cross Id
nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.display = function(value)
  return "Cross Id: "..value
end

-- Dissect: Cross Id
nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.cross_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cum Qty: Total execution volume that will trigger a rapid fire within the interval 1 <= n <=
-- MAX_INT

nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty = {}

-- Size: Cum Qty
nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.size = 4

-- Parse: Cum Qty
nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.parse = TvbRange.uint

-- Display: Cum Qty
nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.display = function(value)
  return "Cum Qty: "..value
end

-- Dissect: Cum Qty
nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.cum_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debit Credit: Indicates whether the specified sweep price is debit or credit: D=Sweep Price is
-- Debit, C=Sweep Price is Credit, space=Sweep Price is 0.0

nasdaq_phlxoptions_quoting_sqf_v9_0.debit_credit = {}

-- Size: Debit Credit
nasdaq_phlxoptions_quoting_sqf_v9_0.debit_credit.size = 1

-- Parse: Debit Credit
nasdaq_phlxoptions_quoting_sqf_v9_0.debit_credit.parse = TvbRange.string

-- Display: Debit Credit
nasdaq_phlxoptions_quoting_sqf_v9_0.debit_credit.display = function(value)
  if value == "D" then
    return "Debit Credit: Debit (D)"
  end
  if value == "C" then
    return "Debit Credit: Credit (C)"
  end
  if value == " " then
    return "Debit Credit: Zero (<whitespace>)"
  end

  return "Debit Credit: Unknown("..value..")"
end

-- Dissect: Debit Credit
nasdaq_phlxoptions_quoting_sqf_v9_0.debit_credit.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.debit_credit.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.debit_credit.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.debit_credit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.debit_credit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_phlxoptions_quoting_sqf_v9_0.debug_text = {}

-- Display: Debug Text
nasdaq_phlxoptions_quoting_sqf_v9_0.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_phlxoptions_quoting_sqf_v9_0.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Delta: 1 <= n <= MAX_INT

nasdaq_phlxoptions_quoting_sqf_v9_0.delta = {}

-- Size: Delta
nasdaq_phlxoptions_quoting_sqf_v9_0.delta.size = 4

-- Parse: Delta
nasdaq_phlxoptions_quoting_sqf_v9_0.delta.parse = TvbRange.uint

-- Display: Delta
nasdaq_phlxoptions_quoting_sqf_v9_0.delta.display = function(value)
  return "Delta: "..value
end

-- Dissect: Delta
nasdaq_phlxoptions_quoting_sqf_v9_0.delta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.delta.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.delta.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See System Event Codes

nasdaq_phlxoptions_quoting_sqf_v9_0.event_code = {}

-- Size: Event Code
nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.size = 1

-- Parse: Event Code
nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["B"] = "Event Code: Start Of Quote (B)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["W"] = "Event Code: End Of Wco Early Closing (W)",
  ["N"] = "Event Code: End Of Normal Hours Processing (N)",
  ["L"] = "Event Code: End Of Late Hours Processing (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Flag: 0=None, 1=AON

nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag = {}

-- Size: Exec Flag
nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.size = 1

-- Parse: Exec Flag
nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.parse = TvbRange.string

-- Display: Exec Flag
nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.labels = {
  ["0"] = "Exec Flag: None (0)",
  ["1"] = "Exec Flag: Aon (1)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.labels[value] or "Exec Flag: Unknown("..value..")"
end

-- Dissect: Exec Flag
nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.exec_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration: Expiration Field: year (bits 0-6, 0-99), month (bits 7-10) and day (bits 11-15)
-- encoded into a 2 byte integer; bit 15 is the least significant bit

nasdaq_phlxoptions_quoting_sqf_v9_0.expiration = {}

-- Size: Expiration
nasdaq_phlxoptions_quoting_sqf_v9_0.expiration.size = 2

-- Parse: Expiration
nasdaq_phlxoptions_quoting_sqf_v9_0.expiration.parse = TvbRange.uint

-- Display: Expiration
nasdaq_phlxoptions_quoting_sqf_v9_0.expiration.display = function(value)
  return "Expiration: "..value
end

-- Dissect: Expiration
nasdaq_phlxoptions_quoting_sqf_v9_0.expiration.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.expiration.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.expiration.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.expiration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.expiration, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Id: Spaces when auction not flagged Attributable

nasdaq_phlxoptions_quoting_sqf_v9_0.firm_id = {}

-- Size: Firm Id
nasdaq_phlxoptions_quoting_sqf_v9_0.firm_id.size = 4

-- Display: Firm Id
nasdaq_phlxoptions_quoting_sqf_v9_0.firm_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Firm Id: No Value"
  end

  return "Firm Id: "..value
end

-- Dissect: Firm Id
nasdaq_phlxoptions_quoting_sqf_v9_0.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.firm_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.firm_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Firm Id: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.firm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heartbeat Timeout: Client Heartbeat Timeout in milliseconds, in ASCII. Failure to receive a
-- message or a heartbeat for the specified duration causes the server socket to close

nasdaq_phlxoptions_quoting_sqf_v9_0.heartbeat_timeout = {}

-- Size: Heartbeat Timeout
nasdaq_phlxoptions_quoting_sqf_v9_0.heartbeat_timeout.size = 5

-- Display: Heartbeat Timeout
nasdaq_phlxoptions_quoting_sqf_v9_0.heartbeat_timeout.display = function(value)
  return "Heartbeat Timeout: "..value
end

-- Dissect: Heartbeat Timeout
nasdaq_phlxoptions_quoting_sqf_v9_0.heartbeat_timeout.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.heartbeat_timeout.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.heartbeat_timeout, range, value, "Heartbeat Timeout: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.heartbeat_timeout, range, value, "Heartbeat Timeout: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.not_a_number, "Heartbeat Timeout is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.heartbeat_timeout.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.heartbeat_timeout, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Simple Instrument ID

nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id = {}

-- Size: Instrument Id
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size = 4

-- Parse: Instrument Id
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.parse = TvbRange.uint

-- Display: Instrument Id
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: S=Simple Instruments, C=Complex Instruments

nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type = {}

-- Size: Instrument Type
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.size = 1

-- Parse: Instrument Type
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.labels = {
  ["S"] = "Instrument Type: Simple Instruments (S)",
  ["C"] = "Instrument Type: Complex Instruments (C)",
  ["O"] = "Instrument Type: Simple Instrument (O)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interval: Time interval (in milliseconds) 100 <= n <= 30,000

nasdaq_phlxoptions_quoting_sqf_v9_0.interval = {}

-- Size: Interval
nasdaq_phlxoptions_quoting_sqf_v9_0.interval.size = 2

-- Parse: Interval
nasdaq_phlxoptions_quoting_sqf_v9_0.interval.parse = TvbRange.uint

-- Display: Interval
nasdaq_phlxoptions_quoting_sqf_v9_0.interval.display = function(value)
  return "Interval: "..value
end

-- Dissect: Interval
nasdaq_phlxoptions_quoting_sqf_v9_0.interval.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.interval.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.interval.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.interval, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Id: Leg reference of the strategy involved in the execution: the index of the leg, starting
-- at zero, in the Complex Instrument Directory message

nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id = {}

-- Size: Leg Id
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.size = 1

-- Parse: Leg Id
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.parse = TvbRange.uint

-- Display: Leg Id
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.display = function(value)
  return "Leg Id: "..value
end

-- Dissect: Leg Id
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.leg_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Instrument Id: Leg Instrument ID, 0 (zero) for stock leg

nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id = {}

-- Size: Leg Instrument Id
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.size = 4

-- Parse: Leg Instrument Id
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.parse = TvbRange.uint

-- Display: Leg Instrument Id
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.display = function(value)
  return "Leg Instrument Id: "..value
end

-- Dissect: Leg Instrument Id
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.leg_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: Strategy Leg Ratio

nasdaq_phlxoptions_quoting_sqf_v9_0.leg_ratio = {}

-- Size: Leg Ratio
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_ratio.size = 4

-- Parse: Leg Ratio
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_ratio.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side: B=Buy side sweep (Leg), S=Sell side sweep (Leg)

nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side = {}

-- Size: Leg Side
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.size = 1

-- Parse: Leg Side
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.parse = TvbRange.string

-- Display: Leg Side
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.labels = {
  ["B"] = "Leg Side: Buy (B)",
  ["S"] = "Leg Side: Sell (S)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Indicator

nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator = {}

-- Size: Liquidity Indicator
nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.size = 1

-- Parse: Liquidity Indicator
nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.parse = TvbRange.uint

-- Display: Liquidity Indicator
nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.labels = {
  [0] = "Liquidity Indicator: None (0)",
  [1] = "Liquidity Indicator: Maker (1)",
  [2] = "Liquidity Indicator: Taker (2)",
  [4] = "Liquidity Indicator: Response (4)",
  [5] = "Liquidity Indicator: Hidden (5)",
  [6] = "Liquidity Indicator: Opening Rotation (6)",
  [7] = "Liquidity Indicator: Cross (7)",
  [8] = "Liquidity Indicator: Flashed Order (8)",
  [9] = "Liquidity Indicator: Flash Response (9)",
  [10] = "Liquidity Indicator: Routed Out (10)",
  [11] = "Liquidity Indicator: Trade Report (11)",
  [12] = "Liquidity Indicator: Combo Maker Against Combo (12)",
  [13] = "Liquidity Indicator: Combo Taker Against Combo (13)",
  [14] = "Liquidity Indicator: Combo Response Against Combo (14)",
  [15] = "Liquidity Indicator: Combo Hidden Against Combo (15)",
  [16] = "Liquidity Indicator: Combo Opening Rotation (16)",
  [17] = "Liquidity Indicator: Combo Cross (17)",
  [18] = "Liquidity Indicator: Combo Taker Against Regular (18)",
  [19] = "Liquidity Indicator: Regular Maker Against Combo (19)",
  [20] = "Liquidity Indicator: Combo Taker Against Io (20)",
  [21] = "Liquidity Indicator: Regular Incl Pim Taker Against Io (21)",
  [22] = "Liquidity Indicator: Io Maker Against Combo (22)",
  [23] = "Liquidity Indicator: Io Maker Against Regular (23)",
  [24] = "Liquidity Indicator: Regular Maker Against Io Participant (24)",
  [25] = "Liquidity Indicator: Io Participant Taker Against Regular (25)",
  [26] = "Liquidity Indicator: Broken Price Improvement (26)",
  [27] = "Liquidity Indicator: Broken Facilitation (27)",
  [28] = "Liquidity Indicator: Broken Solicitation (28)",
  [29] = "Liquidity Indicator: Combo Broken Price Improvement (29)",
  [30] = "Liquidity Indicator: Combo Broken Facilitation (30)",
  [31] = "Liquidity Indicator: Combo Broken Solicitation (31)",
  [32] = "Liquidity Indicator: Block (32)",
  [33] = "Liquidity Indicator: Block Response (33)",
  [34] = "Liquidity Indicator: Directed Response (34)",
  [35] = "Liquidity Indicator: Facilitation (35)",
  [36] = "Liquidity Indicator: Facilitation Response (36)",
  [37] = "Liquidity Indicator: Price Improvement (37)",
  [38] = "Liquidity Indicator: Price Improvement Response (38)",
  [39] = "Liquidity Indicator: Solicitation (39)",
  [40] = "Liquidity Indicator: Solicitation Response (40)",
  [41] = "Liquidity Indicator: Qualified Contingent Cross (41)",
  [42] = "Liquidity Indicator: Customer To Customer (42)",
  [43] = "Liquidity Indicator: Combo Facilitation (43)",
  [44] = "Liquidity Indicator: Combo Facilitation Response (44)",
  [45] = "Liquidity Indicator: Combo Price Improvement (45)",
  [46] = "Liquidity Indicator: Combo Price Improvement Response (46)",
  [47] = "Liquidity Indicator: Combo Solicitation (47)",
  [48] = "Liquidity Indicator: Combo Solicitation Response (48)",
  [49] = "Liquidity Indicator: Combo Qualified Contingent Cross (49)",
  [50] = "Liquidity Indicator: Combo Customer To Customer (50)",
  [51] = "Liquidity Indicator: Sweep Routed Out (51)",
  [52] = "Liquidity Indicator: Sweep Trade Report (52)",
  [53] = "Liquidity Indicator: Combo Taker Against Regular Thru Nbbo (53)",
  [54] = "Liquidity Indicator: Combo Taker Against Io Thru Nbbo (54)",
  [55] = "Liquidity Indicator: Simple Exposure Order Upon Receipt (55)",
  [56] = "Liquidity Indicator: Simple Exposure Order Subsequent (56)",
  [57] = "Liquidity Indicator: Simple Exposure Order Responder (57)",
  [58] = "Liquidity Indicator: Flex Auction (58)",
  [59] = "Liquidity Indicator: Flex Auction Responder (59)",
  [60] = "Liquidity Indicator: Flex Price Improvement (60)",
  [61] = "Liquidity Indicator: Flex Price Improvement Responder (61)",
  [62] = "Liquidity Indicator: Flex Broken Price Improvement (62)",
  [63] = "Liquidity Indicator: Flex Solicitation (63)",
  [64] = "Liquidity Indicator: Flex Solicitation Responder (64)",
  [65] = "Liquidity Indicator: Flex Broken Solicitation (65)",
  [66] = "Liquidity Indicator: Combo Flex Auction (66)",
  [67] = "Liquidity Indicator: Combo Flex Auction Responder (67)",
  [68] = "Liquidity Indicator: Combo Flex Price Improvement (68)",
  [69] = "Liquidity Indicator: Combo Flex Price Improvement Responder (69)",
  [70] = "Liquidity Indicator: Combo Flex Broken Price Improvement (70)",
  [71] = "Liquidity Indicator: Combo Flex Solicitation (71)",
  [72] = "Liquidity Indicator: Combo Flex Solicitation Responder (72)",
  [73] = "Liquidity Indicator: Combo Flex Broken Solicitation (73)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.labels[value] or "Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Liquidity Indicator
nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.liquidity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: Identifies the component of an execution

nasdaq_phlxoptions_quoting_sqf_v9_0.match_id = {}

-- Size: Match Id
nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.size = 4

-- Parse: Match Id
nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.parse = TvbRange.uint

-- Display: Match Id
nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Matched Volume: For Opening Auction indicates matched volume at the specified price; for all
-- other auction types set to 0

nasdaq_phlxoptions_quoting_sqf_v9_0.matched_volume = {}

-- Size: Matched Volume
nasdaq_phlxoptions_quoting_sqf_v9_0.matched_volume.size = 4

-- Parse: Matched Volume
nasdaq_phlxoptions_quoting_sqf_v9_0.matched_volume.parse = TvbRange.uint

-- Display: Matched Volume
nasdaq_phlxoptions_quoting_sqf_v9_0.matched_volume.display = function(value)
  return "Matched Volume: "..value
end

-- Dissect: Matched Volume
nasdaq_phlxoptions_quoting_sqf_v9_0.matched_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.matched_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.matched_volume.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.matched_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.matched_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Id: Message ID. Binary data type: any combination of bits.

nasdaq_phlxoptions_quoting_sqf_v9_0.message_id = {}

-- Size: Message Id
nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size = 8

-- Parse: Message Id
nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.parse = TvbRange.uint64

-- Display: Message Id
nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.display = function(value)
  return "Message Id: "..value
end

-- Dissect: Message Id
nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.message_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv: See MPV

nasdaq_phlxoptions_quoting_sqf_v9_0.mpv = {}

-- Size: Mpv
nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.size = 1

-- Parse: Mpv
nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.parse = TvbRange.string

-- Display: Mpv
nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.labels = {
  ["E"] = "Mpv: Penny Everywhere (E)",
  ["S"] = "Mpv: Scaled (S)",
  ["P"] = "Mpv: Penny Pilot (P)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.labels[value] or "Mpv: Unknown("..value..")"
end

-- Dissect: Mpv
nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msar Type: A=Auction Response, M=SQF Market Sweep

nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type = {}

-- Size: Msar Type
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.size = 1

-- Parse: Msar Type
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.parse = TvbRange.string

-- Display: Msar Type
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.labels = {
  ["A"] = "Msar Type: Auction Response (A)",
  ["M"] = "Msar Type: Market Sweep (M)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.labels[value] or "Msar Type: Unknown("..value..")"
end

-- Dissect: Msar Type
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.msar_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier: Spread Multiplier

nasdaq_phlxoptions_quoting_sqf_v9_0.multiplier = {}

-- Size: Multiplier
nasdaq_phlxoptions_quoting_sqf_v9_0.multiplier.size = 1

-- Parse: Multiplier
nasdaq_phlxoptions_quoting_sqf_v9_0.multiplier.parse = TvbRange.uint

-- Display: Multiplier
nasdaq_phlxoptions_quoting_sqf_v9_0.multiplier.display = function(value)
  return "Multiplier: "..value
end

-- Dissect: Multiplier
nasdaq_phlxoptions_quoting_sqf_v9_0.multiplier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.multiplier.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.multiplier.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanoseconds portion of the timestamp (0 to 999999999)

nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds = {}

-- Size: Nanoseconds
nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size = 4

-- Parse: Nanoseconds
nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notification Type: E=Executed, C=Cancelled

nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type = {}

-- Size: Notification Type
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.size = 1

-- Parse: Notification Type
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.parse = TvbRange.string

-- Display: Notification Type
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.labels = {
  ["E"] = "Notification Type: Executed (E)",
  ["C"] = "Notification Type: Cancelled (C)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.labels[value] or "Notification Type: Unknown("..value..")"
end

-- Dissect: Notification Type
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.notification_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Flex Dac Legs: To be used in future to support Delta-Adjusted at Close functionality on
-- Flex.

nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_flex_dac_legs = {}

-- Size: Number Of Flex Dac Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_flex_dac_legs.size = 1

-- Parse: Number Of Flex Dac Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_flex_dac_legs.parse = TvbRange.uint

-- Display: Number Of Flex Dac Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_flex_dac_legs.display = function(value)
  return "Number Of Flex Dac Legs: "..value
end

-- Dissect: Number Of Flex Dac Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_flex_dac_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_flex_dac_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_flex_dac_legs.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_flex_dac_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.number_of_flex_dac_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of legs in the combo.

nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs = {}

-- Size: Number Of Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.size = 1

-- Parse: Number Of Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Occ Account: Account number used for clearing give up. 0 when auction not flagged Attributable

nasdaq_phlxoptions_quoting_sqf_v9_0.occ_account = {}

-- Size: Occ Account
nasdaq_phlxoptions_quoting_sqf_v9_0.occ_account.size = 4

-- Parse: Occ Account
nasdaq_phlxoptions_quoting_sqf_v9_0.occ_account.parse = TvbRange.uint

-- Display: Occ Account
nasdaq_phlxoptions_quoting_sqf_v9_0.occ_account.display = function(value)
  return "Occ Account: "..value
end

-- Dissect: Occ Account
nasdaq_phlxoptions_quoting_sqf_v9_0.occ_account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.occ_account.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.occ_account.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.occ_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.occ_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: C=Call, P=Put

nasdaq_phlxoptions_quoting_sqf_v9_0.option_type = {}

-- Size: Option Type
nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.size = 1

-- Parse: Option Type
nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.labels = {
  ["C"] = "Option Type: Call (C)",
  ["P"] = "Option Type: Put (P)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Capacity: Capacity Indicator. Not displayed for NOM and NTX Options

nasdaq_phlxoptions_quoting_sqf_v9_0.order_capacity = {}

-- Size: Order Capacity
nasdaq_phlxoptions_quoting_sqf_v9_0.order_capacity.size = 1

-- Parse: Order Capacity
nasdaq_phlxoptions_quoting_sqf_v9_0.order_capacity.parse = TvbRange.string

-- Display: Order Capacity
nasdaq_phlxoptions_quoting_sqf_v9_0.order_capacity.display = function(value)
  if value == "C" then
    return "Order Capacity: Customer (C)"
  end
  if value == "F" then
    return "Order Capacity: Firm (F)"
  end
  if value == "M" then
    return "Order Capacity: Market Maker (M)"
  end
  if value == "O" then
    return "Order Capacity: Other Exchange Registered Market Maker (O)"
  end
  if value == "P" then
    return "Order Capacity: Professional Customer (P)"
  end
  if value == "B" then
    return "Order Capacity: Broker Dealer Customer (B)"
  end
  if value == "J" then
    return "Order Capacity: Joint Back Office (J)"
  end
  if value == " " then
    return "Order Capacity: Not Applicable (<whitespace>)"
  end

  return "Order Capacity: Unknown("..value..")"
end

-- Dissect: Order Capacity
nasdaq_phlxoptions_quoting_sqf_v9_0.order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.order_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.order_capacity.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.order_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: L=Limit, M=Market, N=Not Disclosed

nasdaq_phlxoptions_quoting_sqf_v9_0.order_type = {}

-- Size: Order Type
nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.size = 1

-- Parse: Order Type
nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.parse = TvbRange.string

-- Display: Order Type
nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.labels = {
  ["L"] = "Order Type: Limit (L)",
  ["M"] = "Order Type: Market (M)",
  ["N"] = "Order Type: Not Disclosed (N)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length = {}

-- Size: Packet Length
nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.size = 2

-- Parse: Packet Length
nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_phlxoptions_quoting_sqf_v9_0.password = {}

-- Size: Password
nasdaq_phlxoptions_quoting_sqf_v9_0.password.size = 10

-- Display: Password
nasdaq_phlxoptions_quoting_sqf_v9_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_phlxoptions_quoting_sqf_v9_0.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentage: Displayed size percentage 1 <= n <= MAX INT

nasdaq_phlxoptions_quoting_sqf_v9_0.percentage = {}

-- Size: Percentage
nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.size = 2

-- Parse: Percentage
nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.parse = TvbRange.uint

-- Display: Percentage
nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.display = function(value)
  return "Percentage: "..value
end

-- Dissect: Percentage
nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.percentage, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Permitted: Y=Permitted, N=Not Permitted

nasdaq_phlxoptions_quoting_sqf_v9_0.permitted = {}

-- Size: Permitted
nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.size = 1

-- Parse: Permitted
nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.parse = TvbRange.string

-- Display: Permitted
nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.labels = {
  ["Y"] = "Permitted: Permitted (Y)",
  ["N"] = "Permitted: Not Permitted (N)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.labels[value] or "Permitted: Unknown("..value..")"
end

-- Dissect: Permitted
nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.permitted, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price at which to sweep

nasdaq_phlxoptions_quoting_sqf_v9_0.price = {}

-- Size: Price
nasdaq_phlxoptions_quoting_sqf_v9_0.price.size = 4

-- Parse: Price
nasdaq_phlxoptions_quoting_sqf_v9_0.price.parse = TvbRange.int

-- Display: Price
nasdaq_phlxoptions_quoting_sqf_v9_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_phlxoptions_quoting_sqf_v9_0.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
nasdaq_phlxoptions_quoting_sqf_v9_0.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_quoting_sqf_v9_0.price.parse(range)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.price.translate(raw)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price 6: Execution Price (6.6 format)

nasdaq_phlxoptions_quoting_sqf_v9_0.price_6 = {}

-- Size: Price 6
nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.size = 8

-- Parse: Price 6
nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.parse = TvbRange.int64

-- Display: Price 6
nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.display = function(value)
  return "Price 6: "..value
end

-- Translate: Price 6
nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price 6
nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.parse(range)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.translate(raw)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.price_6, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Protection: L=Local Market, N=National Market

nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection = {}

-- Size: Price Protection
nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.size = 1

-- Parse: Price Protection
nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.parse = TvbRange.string

-- Display: Price Protection
nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.labels = {
  ["L"] = "Price Protection: Local (L)",
  ["N"] = "Price Protection: National (N)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.labels[value] or "Price Protection: Unknown("..value..")"
end

-- Dissect: Price Protection
nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.price_protection, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Purge Reason: S=System initiated, Q=Anti-Internalize

nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason = {}

-- Size: Purge Reason
nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.size = 1

-- Parse: Purge Reason
nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.parse = TvbRange.string

-- Display: Purge Reason
nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.labels = {
  ["U"] = "Purge Reason: User Requested Simple (U)",
  ["S"] = "Purge Reason: System Initiated (S)",
  ["K"] = "Purge Reason: Auto Killswitch (K)",
  ["M"] = "Purge Reason: Manual Killswitch (M)",
  ["P"] = "Purge Reason: Purge On Disconnect (P)",
  ["u"] = "Purge Reason: User Requested Complex (u)",
  ["s"] = "Purge Reason: System Initiated Complex (s)",
  ["Q"] = "Purge Reason: Anti Internalize (Q)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.labels[value] or "Purge Reason: Unknown("..value..")"
end

-- Dissect: Purge Reason
nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.purge_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Count: Number of quotes in the message (1 to 200)

nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count = {}

-- Size: Quote Count
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.size = 2

-- Parse: Quote Count
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.parse = TvbRange.uint

-- Display: Quote Count
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.display = function(value)
  return "Quote Count: "..value
end

-- Dissect: Quote Count
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Id: Firm defined quote identifier reported on clearing executions. Overrides the message
-- identifier on clearing executions. Binary data type.

nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id = {}

-- Size: Quote Id
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.size = 8

-- Parse: Quote Id
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.parse = TvbRange.uint64

-- Display: Quote Id
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.display = function(value)
  return "Quote Id: "..value
end

-- Dissect: Quote Id
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Status Code: See Status Code Appendix

nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code = {}

-- Size: Quote Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.size = 1

-- Parse: Quote Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.parse = TvbRange.string

-- Display: Quote Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.display = function(value)
  if value == " " then
    return "Quote Status Code: Valid Request (<whitespace>)"
  end
  if value == "A" then
    return "Quote Status Code: Invalid Badge (A)"
  end
  if value == "B" then
    return "Quote Status Code: Invalid Instrument Underlying (B)"
  end
  if value == "C" then
    return "Quote Status Code: Not Permitted (C)"
  end
  if value == "D" then
    return "Quote Status Code: Invalid Side (D)"
  end
  if value == "E" then
    return "Quote Status Code: Invalid Size (E)"
  end
  if value == "F" then
    return "Quote Status Code: Invalid Price (F)"
  end
  if value == "G" then
    return "Quote Status Code: Invalid Spread (G)"
  end
  if value == "H" then
    return "Quote Status Code: Invalid Indicator Attribute (H)"
  end
  if value == "I" then
    return "Quote Status Code: Reentry Required (I)"
  end
  if value == "J" then
    return "Quote Status Code: Opening Rotation In Progress (J)"
  end
  if value == "K" then
    return "Quote Status Code: Kill Switch Reentry Required (K)"
  end
  if value == "L" then
    return "Quote Status Code: Full Replenishment Required (L)"
  end
  if value == "M" then
    return "Quote Status Code: Active Counter Exceeded (M)"
  end
  if value == "N" then
    return "Quote Status Code: Too Late To Act (N)"
  end
  if value == "P" then
    return "Quote Status Code: Not In Free Trading (P)"
  end
  if value == "Q" then
    return "Quote Status Code: Invalid Auction Information (Q)"
  end
  if value == "R" then
    return "Quote Status Code: Market Closed (R)"
  end
  if value == "S" then
    return "Quote Status Code: Post Only Reprice (S)"
  end
  if value == "T" then
    return "Quote Status Code: Request Pending (T)"
  end
  if value == "Y" then
    return "Quote Status Code: Invalid Format Bad Block (Y)"
  end
  if value == "Z" then
    return "Quote Status Code: System Error (Z)"
  end

  return "Quote Status Code: Unknown("..value..")"
end

-- Dissect: Quote Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_status_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reentry Indicator: N=Normal, R=Re-entry

nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator = {}

-- Size: Reentry Indicator
nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.size = 1

-- Parse: Reentry Indicator
nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.parse = TvbRange.string

-- Display: Reentry Indicator
nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.labels = {
  ["N"] = "Reentry Indicator: Normal (N)",
  ["R"] = "Reentry Indicator: Reentry (R)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.labels[value] or "Reentry Indicator: Unknown("..value..")"
end

-- Dissect: Reentry Indicator
nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reentry_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reentry Scope: N=User requested (Simple Instruments), n=User requested (Complex Instruments),
-- K=Post-Killswitch (All Instruments)

nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope = {}

-- Size: Reentry Scope
nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.size = 1

-- Parse: Reentry Scope
nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.parse = TvbRange.string

-- Display: Reentry Scope
nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.labels = {
  ["N"] = "Reentry Scope: User Requested Simple (N)",
  ["n"] = "Reentry Scope: User Requested Complex (n)",
  ["K"] = "Reentry Scope: Post Killswitch (K)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.labels[value] or "Reentry Scope: Unknown("..value..")"
end

-- Dissect: Reentry Scope
nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reentry_scope, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replenishment Value: Number of contracts for replenishment or 0 for full replenishment. Full
-- replenishment is required after underlying purge

nasdaq_phlxoptions_quoting_sqf_v9_0.replenishment_value = {}

-- Size: Replenishment Value
nasdaq_phlxoptions_quoting_sqf_v9_0.replenishment_value.size = 4

-- Parse: Replenishment Value
nasdaq_phlxoptions_quoting_sqf_v9_0.replenishment_value.parse = TvbRange.uint

-- Display: Replenishment Value
nasdaq_phlxoptions_quoting_sqf_v9_0.replenishment_value.display = function(value)
  return "Replenishment Value: "..value
end

-- Dissect: Replenishment Value
nasdaq_phlxoptions_quoting_sqf_v9_0.replenishment_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.replenishment_value.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.replenishment_value.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.replenishment_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.replenishment_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Replenishment Value: Echo requested replenishment value

nasdaq_phlxoptions_quoting_sqf_v9_0.requested_replenishment_value = {}

-- Size: Requested Replenishment Value
nasdaq_phlxoptions_quoting_sqf_v9_0.requested_replenishment_value.size = 4

-- Parse: Requested Replenishment Value
nasdaq_phlxoptions_quoting_sqf_v9_0.requested_replenishment_value.parse = TvbRange.uint

-- Display: Requested Replenishment Value
nasdaq_phlxoptions_quoting_sqf_v9_0.requested_replenishment_value.display = function(value)
  return "Requested Replenishment Value: "..value
end

-- Dissect: Requested Replenishment Value
nasdaq_phlxoptions_quoting_sqf_v9_0.requested_replenishment_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.requested_replenishment_value.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.requested_replenishment_value.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.requested_replenishment_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.requested_replenishment_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_phlxoptions_quoting_sqf_v9_0.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_phlxoptions_quoting_sqf_v9_0.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_phlxoptions_quoting_sqf_v9_0.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_phlxoptions_quoting_sqf_v9_0.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_phlxoptions_quoting_sqf_v9_0.requested_session = {}

-- Size: Requested Session
nasdaq_phlxoptions_quoting_sqf_v9_0.requested_session.size = 10

-- Display: Requested Session
nasdaq_phlxoptions_quoting_sqf_v9_0.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_phlxoptions_quoting_sqf_v9_0.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved field with value zero

nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1 = {}

-- Size: Reserved 1
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1.size = 1

-- Parse: Reserved 1
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 16: Reserved for future use

nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16 = {}

-- Size: Reserved 16
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.size = 16

-- Parse: Reserved 16
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 32: Reserved for future enhancements

nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32 = {}

-- Size: Reserved 32
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.size = 32

-- Parse: Reserved 32
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.parse = TvbRange.bytes

-- Display: Reserved 32
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.display = function(value)
  return "Reserved 32: "..value
end

-- Dissect: Reserved 32
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_32, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved for future enhancements

nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4 = {}

-- Size: Reserved 4
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.size = 4

-- Parse: Reserved 4
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Unused

nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8 = {}

-- Size: Reserved 8
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.size = 8

-- Parse: Reserved 8
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 9: Reserved for future use

nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9 = {}

-- Size: Reserved 9
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9.size = 9

-- Parse: Reserved 9
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9.parse = TvbRange.bytes

-- Display: Reserved 9
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9.display = function(value)
  return "Reserved 9: "..value
end

-- Dissect: Reserved 9
nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.reserved_9, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds portion of the timestamp: whole seconds after midnight, US Eastern Time (0 to
-- 86399)

nasdaq_phlxoptions_quoting_sqf_v9_0.seconds = {}

-- Size: Seconds
nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size = 4

-- Parse: Seconds
nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.parse = TvbRange.uint

-- Display: Seconds
nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.display = function(value)
  return "Seconds: "..value
end

-- Dissect: Seconds
nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Industry assigned security symbol for the option contract

nasdaq_phlxoptions_quoting_sqf_v9_0.security_symbol = {}

-- Size: Security Symbol
nasdaq_phlxoptions_quoting_sqf_v9_0.security_symbol.size = 8

-- Display: Security Symbol
nasdaq_phlxoptions_quoting_sqf_v9_0.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_phlxoptions_quoting_sqf_v9_0.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sent Timestamp: UNIX epoch time in nanoseconds. Time the message is sent to the Exchange; passed
-- to CAT

nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp = {}

-- Size: Sent Timestamp
nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size = 8

-- Parse: Sent Timestamp
nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.parse = TvbRange.uint64

-- Dissect: Sent Timestamp
nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sent_timestamp
  if nasdaq_phlxoptions_quoting_sqf_v9_0.timestamp_format == 3 then field = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sent_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Relative sequence of the underlying purge processed by the matching engine.
-- Quotes/purges with higher sequence number occur after quotes/purges with lower sequence number

nasdaq_phlxoptions_quoting_sqf_v9_0.sequence = {}

-- Size: Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.size = 8

-- Parse: Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.parse = TvbRange.uint64

-- Display: Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Two character SQF Message Type (Type/Subtype) of the sequenced message

nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type.size = 2

-- Parse: Sequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type.labels = {
  ["SA"] = "Sequenced Message Type: Msar Accept Message (SA)",
  ["SR"] = "Sequenced Message Type: Msar Reject Message (SR)",
  ["SY"] = "Sequenced Message Type: Complex Msar Accept Message (SY)",
  ["SN"] = "Sequenced Message Type: Complex Msar Reject Message (SN)",
  ["AP"] = "Sequenced Message Type: Underlying Permission Notification Message (AP)",
  ["AJ"] = "Sequenced Message Type: Mm Parameter Definition Notification Message (AJ)",
  ["Af"] = "Sequenced Message Type: Rapid Fire Config Notification Message (Af)",
  ["AK"] = "Sequenced Message Type: Active Qp Self Replenishment Parameter Definition Notification Message (AK)",
  ["AS"] = "Sequenced Message Type: System Event Message (AS)",
  ["AD"] = "Sequenced Message Type: Simple Instrument Directory Message (AD)",
  ["AR"] = "Sequenced Message Type: Complex Instrument Directory Message (AR)",
  ["AH"] = "Sequenced Message Type: Simple Instrument Trading Action Message (AH)",
  ["AI"] = "Sequenced Message Type: Complex Instrument Trading Action Message (AI)",
  ["NE"] = "Sequenced Message Type: Simple Quote Execution Notification Message (NE)",
  ["NV"] = "Sequenced Message Type: Complex Quote Execution Notification Message (NV)",
  ["NW"] = "Sequenced Message Type: Complex Quote Leg Execution Notification Message (NW)",
  ["NS"] = "Sequenced Message Type: Simple Msar Notification Message (NS)",
  ["NL"] = "Sequenced Message Type: Complex Msar Leg Notification Message (NL)",
  ["NX"] = "Sequenced Message Type: Complex Msar Notification Message (NX)",
  ["AM"] = "Sequenced Message Type: Opening Rotation Quote Spread Multiplier Notification Message (AM)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Unsequenced Message Type: Two character SQF Message Type (Type/Subtype) of the unsequenced
-- message sent by the server

nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type = {}

-- Size: Server Unsequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type.size = 2

-- Parse: Server Unsequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type.parse = TvbRange.string

-- Display: Server Unsequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type.labels = {
  ["Ab"] = "Server Unsequenced Message Type: Notification Subscription Reply Message (Ab)",
  ["Ac"] = "Server Unsequenced Message Type: Add Complex Instrument Reply Message (Ac)",
  ["Ae"] = "Server Unsequenced Message Type: Mm Parameter Definition Reply Message (Ae)",
  ["Ag"] = "Server Unsequenced Message Type: Active Qp Self Replenishment Set Limit Reply Message (Ag)",
  ["AA"] = "Server Unsequenced Message Type: Rapid Fire Config Reply Message (AA)",
  ["QS"] = "Server Unsequenced Message Type: Quote Block Reply Message (QS)",
  ["Qs"] = "Server Unsequenced Message Type: Detailed Quote Block Reply Message (Qs)",
  ["Pr"] = "Server Unsequenced Message Type: Underlying Purge Reply Message (Pr)",
  ["RR"] = "Server Unsequenced Message Type: Market Reentry Reply Message (RR)",
  ["Rg"] = "Server Unsequenced Message Type: Active Qp Self Replenishment Request Reentry Reply Message (Rg)",
  ["NA"] = "Server Unsequenced Message Type: Auction Notification Message (NA)",
  ["ND"] = "Server Unsequenced Message Type: Instrument Purge Notification Message (ND)",
  ["NU"] = "Server Unsequenced Message Type: Underlying Purge Notification Message (NU)",
  ["NR"] = "Server Unsequenced Message Type: Market Reentry Notification Message (NR)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type.labels[value] or "Server Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Server Unsequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Set Contract Limit: Current Set Contract limit for triggering purge

nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit = {}

-- Size: Set Contract Limit
nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.size = 4

-- Parse: Set Contract Limit
nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.parse = TvbRange.uint

-- Display: Set Contract Limit
nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.display = function(value)
  return "Set Contract Limit: "..value
end

-- Dissect: Set Contract Limit
nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.set_contract_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Set Value: Absolute value of new contract limit for self-replenishment purge

nasdaq_phlxoptions_quoting_sqf_v9_0.set_value = {}

-- Size: Set Value
nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.size = 4

-- Parse: Set Value
nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.parse = TvbRange.uint

-- Display: Set Value
nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.display = function(value)
  return "Set Value: "..value
end

-- Dissect: Set Value
nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.set_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: B=Buy side sweep, S=Sell side sweep

nasdaq_phlxoptions_quoting_sqf_v9_0.side = {}

-- Size: Side
nasdaq_phlxoptions_quoting_sqf_v9_0.side.size = 1

-- Parse: Side
nasdaq_phlxoptions_quoting_sqf_v9_0.side.parse = TvbRange.string

-- Display: Side
nasdaq_phlxoptions_quoting_sqf_v9_0.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
  ["*"] = "Side: Not Disclosed (*)",
  ["T"] = "Side: Buy Short (T)",
  ["X"] = "Side: Buy Short Exempt (X)",
  ["Y"] = "Side: Sell Short (Y)",
  ["Z"] = "Side: Sell Short Exempt (Z)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.side.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.side.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status Code: See Status Code Appendix

nasdaq_phlxoptions_quoting_sqf_v9_0.status_code = {}

-- Size: Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size = 1

-- Parse: Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.parse = TvbRange.string

-- Display: Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.display = function(value)
  if value == " " then
    return "Status Code: Valid Request (<whitespace>)"
  end
  if value == "A" then
    return "Status Code: Invalid Badge (A)"
  end
  if value == "B" then
    return "Status Code: Invalid Instrument Underlying (B)"
  end
  if value == "C" then
    return "Status Code: Not Permitted (C)"
  end
  if value == "D" then
    return "Status Code: Invalid Side (D)"
  end
  if value == "E" then
    return "Status Code: Invalid Size (E)"
  end
  if value == "F" then
    return "Status Code: Invalid Price (F)"
  end
  if value == "G" then
    return "Status Code: Invalid Spread (G)"
  end
  if value == "H" then
    return "Status Code: Invalid Indicator Attribute (H)"
  end
  if value == "I" then
    return "Status Code: Reentry Required (I)"
  end
  if value == "J" then
    return "Status Code: Opening Rotation In Progress (J)"
  end
  if value == "K" then
    return "Status Code: Kill Switch Reentry Required (K)"
  end
  if value == "L" then
    return "Status Code: Full Replenishment Required (L)"
  end
  if value == "M" then
    return "Status Code: Active Counter Exceeded (M)"
  end
  if value == "N" then
    return "Status Code: Too Late To Act (N)"
  end
  if value == "P" then
    return "Status Code: Not In Free Trading (P)"
  end
  if value == "Q" then
    return "Status Code: Invalid Auction Information (Q)"
  end
  if value == "R" then
    return "Status Code: Market Closed (R)"
  end
  if value == "S" then
    return "Status Code: Post Only Reprice (S)"
  end
  if value == "T" then
    return "Status Code: Request Pending (T)"
  end
  if value == "Y" then
    return "Status Code: Invalid Format Bad Block (Y)"
  end
  if value == "Z" then
    return "Status Code: System Error (Z)"
  end

  return "Status Code: Unknown("..value..")"
end

-- Dissect: Status Code
nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.status_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Leg Short Sale: N=Not Applicable, H=Sell Short, E=Sell Short Exempt. If this is a quote for
-- a stock combo StockLegShortSale may be set to H or E. In all other cases value N should be used

nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale = {}

-- Size: Stock Leg Short Sale
nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.size = 1

-- Parse: Stock Leg Short Sale
nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.parse = TvbRange.string

-- Display: Stock Leg Short Sale
nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.labels = {
  ["N"] = "Stock Leg Short Sale: Not Applicable (N)",
  ["H"] = "Stock Leg Short Sale: Sell Short (H)",
  ["E"] = "Stock Leg Short Sale: Sell Short Exempt (E)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.labels[value] or "Stock Leg Short Sale: Unknown("..value..")"
end

-- Dissect: Stock Leg Short Sale
nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.stock_leg_short_sale, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Denotes the explicit strike price of the option.

nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price = {}

-- Size: Strike Price
nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.size = 4

-- Parse: Strike Price
nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.parse = TvbRange.int

-- Display: Strike Price
nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.parse(range)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.translate(raw)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Version: Sub-version of the SQF Quote Interface. Currently set to 0

nasdaq_phlxoptions_quoting_sqf_v9_0.sub_version = {}

-- Size: Sub Version
nasdaq_phlxoptions_quoting_sqf_v9_0.sub_version.size = 1

-- Parse: Sub Version
nasdaq_phlxoptions_quoting_sqf_v9_0.sub_version.parse = TvbRange.uint

-- Display: Sub Version
nasdaq_phlxoptions_quoting_sqf_v9_0.sub_version.display = function(value)
  return "Sub Version: "..value
end

-- Dissect: Sub Version
nasdaq_phlxoptions_quoting_sqf_v9_0.sub_version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.sub_version.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.sub_version.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.sub_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sub_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription: A list of notification types to be included in the current session, 0 or more types
-- padded with spaces on the right: U=Underlying Permission Notification, M=Opening Spread
-- Multiplier Notification, F=MM Parameter Definition Notification, f=ActiveQP/Self-Replenishment
-- Parameter Definition Notification, R=Rapid-Fire Configuration Notification (to be deprecated),
-- H=Simple Instrument Trading Action, h=Complex Instrument Trading Action, A=Auction Notification,
-- Z=Underlying and Instrument Purge Notifications (NU/ND), E=Market Reentry Notification, Q=Simple
-- Quote Execution Notification, q=Complex Quote Execution Notification, e=Complex Quote Leg
-- Execution Notification, O=Simple MSAR Notification, o=Complex MSAR Notification, L=Complex MSAR
-- Leg Notification, I=Order Exposure Notification (Auction Notification for Order Exposure only)

nasdaq_phlxoptions_quoting_sqf_v9_0.subscription = {}

-- Size: Subscription
nasdaq_phlxoptions_quoting_sqf_v9_0.subscription.size = 24

-- Display: Subscription
nasdaq_phlxoptions_quoting_sqf_v9_0.subscription.display = function(value)
  return "Subscription: "..value
end

-- Dissect: Subscription
nasdaq_phlxoptions_quoting_sqf_v9_0.subscription.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.subscription.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.subscription.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.subscription, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tradable: Y=Option is tradable, N=Option is not tradable

nasdaq_phlxoptions_quoting_sqf_v9_0.tradable = {}

-- Size: Tradable
nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.size = 1

-- Parse: Tradable
nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.parse = TvbRange.string

-- Display: Tradable
nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.labels = {
  ["Y"] = "Tradable: Tradable (Y)",
  ["N"] = "Tradable: Not Tradable (N)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.labels[value] or "Tradable: Unknown("..value..")"
end

-- Dissect: Tradable
nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.tradable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: H=Halt in effect, T=Trading Resumed

nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state = {}

-- Size: Trading State
nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.size = 1

-- Parse: Trading State
nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.parse = TvbRange.string

-- Display: Trading State
nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.labels = {
  ["H"] = "Trading State: Halt In Effect (H)",
  ["T"] = "Trading State: Trading Resumed (T)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Underlying Stock Symbol

nasdaq_phlxoptions_quoting_sqf_v9_0.underlying = {}

-- Size: Underlying
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.size = 13

-- Display: Underlying
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.display = function(value)
  return "Underlying: "..value
end

-- Dissect: Underlying
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Denotes the unique underlying stock symbol for the option symbol. Normally
-- matches the stock symbol.

nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Two character SQF Message Type (Type/Subtype) of the unsequenced
-- message sent by the client

nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type.size = 2

-- Parse: Unsequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type.labels = {
  ["AB"] = "Unsequenced Message Type: Notification Subscription Request Message (AB)",
  ["AC"] = "Unsequenced Message Type: Add Complex Instrument Request Message (AC)",
  ["AE"] = "Unsequenced Message Type: Mm Parameter Definition Request Message (AE)",
  ["AG"] = "Unsequenced Message Type: Active Qp Self Replenishment Set Limit Message (AG)",
  ["AF"] = "Unsequenced Message Type: Rapid Fire Config Request Message (AF)",
  ["QA"] = "Unsequenced Message Type: Simple Quote Block Short Form Message (QA)",
  ["Qa"] = "Unsequenced Message Type: Simple Quote Block Short Form Detailed Message (Qa)",
  ["QM"] = "Unsequenced Message Type: Simple Quote Block Long Form Message (QM)",
  ["Qm"] = "Unsequenced Message Type: Simple Quote Block Long Form Detailed Message (Qm)",
  ["QD"] = "Unsequenced Message Type: Complex Quote Block Message (QD)",
  ["Qd"] = "Unsequenced Message Type: Complex Quote Block Detailed Message (Qd)",
  ["Pu"] = "Unsequenced Message Type: Underlying Purge Request Message (Pu)",
  ["RU"] = "Unsequenced Message Type: Market Reentry Request Message (RU)",
  ["RG"] = "Unsequenced Message Type: Active Qp Self Replenishment Request Reentry Message (RG)",
  ["SB"] = "Unsequenced Message Type: Simple Msar Request Message (SB)",
  ["SX"] = "Unsequenced Message Type: Complex Msar Request Message (SX)",
}

nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type.display = function(value)
  return nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_phlxoptions_quoting_sqf_v9_0.username = {}

-- Size: Username
nasdaq_phlxoptions_quoting_sqf_v9_0.username.size = 6

-- Display: Username
nasdaq_phlxoptions_quoting_sqf_v9_0.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_phlxoptions_quoting_sqf_v9_0.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Valid Quote Count: The number of valid quotes in the submitted quote block. A valid quote is a
-- quote or purge (0 x 0 quote) that has a Quote Status Code of space

nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count = {}

-- Size: Valid Quote Count
nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.size = 2

-- Parse: Valid Quote Count
nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.parse = TvbRange.uint

-- Display: Valid Quote Count
nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.display = function(value)
  return "Valid Quote Count: "..value
end

-- Dissect: Valid Quote Count
nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.valid_quote_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vega: 1 <= n <= MAX_INT

nasdaq_phlxoptions_quoting_sqf_v9_0.vega = {}

-- Size: Vega
nasdaq_phlxoptions_quoting_sqf_v9_0.vega.size = 4

-- Parse: Vega
nasdaq_phlxoptions_quoting_sqf_v9_0.vega.parse = TvbRange.uint

-- Display: Vega
nasdaq_phlxoptions_quoting_sqf_v9_0.vega.display = function(value)
  return "Vega: "..value
end

-- Dissect: Vega
nasdaq_phlxoptions_quoting_sqf_v9_0.vega.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.vega.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.vega.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.vega.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.vega, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Version of the SQF Quote Interface. Currently set to 9

nasdaq_phlxoptions_quoting_sqf_v9_0.version = {}

-- Size: Version
nasdaq_phlxoptions_quoting_sqf_v9_0.version.size = 1

-- Parse: Version
nasdaq_phlxoptions_quoting_sqf_v9_0.version.parse = TvbRange.uint

-- Display: Version
nasdaq_phlxoptions_quoting_sqf_v9_0.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
nasdaq_phlxoptions_quoting_sqf_v9_0.version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.version.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.version.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Total execution volume that will trigger a rapid fire interval within the interval

nasdaq_phlxoptions_quoting_sqf_v9_0.volume = {}

-- Size: Volume
nasdaq_phlxoptions_quoting_sqf_v9_0.volume.size = 4

-- Parse: Volume
nasdaq_phlxoptions_quoting_sqf_v9_0.volume.parse = TvbRange.uint

-- Display: Volume
nasdaq_phlxoptions_quoting_sqf_v9_0.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nasdaq_phlxoptions_quoting_sqf_v9_0.volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_quoting_sqf_v9_0.volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_quoting_sqf_v9_0.volume.parse(range)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.volume, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq PhlxOptions Quoting Sqf 9.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session Packet: SoupBinTCP server signals end of session; client may now disconnect.
-- Carries no payload

nasdaq_phlxoptions_quoting_sqf_v9_0.end_of_session_packet = {}

-- Display: End Of Session Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.end_of_session_packet.display = function(packet, parent, length)
  return "End Of Session Packet"
end


-- Dissect: End Of Session Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.end_of_session_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.end_of_session_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat Packet: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_quoting_sqf_v9_0.server_heartbeat_packet = {}

-- Display: Server Heartbeat Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_heartbeat_packet.display = function(packet, parent, length)
  return "Server Heartbeat Packet"
end


-- Dissect: Server Heartbeat Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.server_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Market Reentry Notification Message: Informs that risk protection triggered by rapid fire/purge
-- has been reset for the specified scope. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_notification_message = {}

-- Size: Market Reentry Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.size

-- Display: Market Reentry Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Reentry Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Reentry Scope: Alphanumeric
  index, reentry_scope = nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_scope.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.size
  end

  return index
end

-- Dissect: Market Reentry Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.market_reentry_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Purge Notification Message: Informs the firm that all the quotes for instruments
-- associated with the given underlying have been purged (user request, Rapid Fire/ActiveQP risk
-- protection or Kill-Switch). Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_notification_message = {}

-- Size: Underlying Purge Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.size

-- Display: Underlying Purge Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Purge Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.dissect(buffer, index, packet, parent)

  -- Purge Reason: Alphanumeric
  index, purge_reason = nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sequence: Integer
  index, sequence = nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Purge Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying_purge_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Purge Notification Message: Informs the firm that its quotes for a given simple or
-- complex instrument have been purged. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_purge_notification_message = {}

-- Size: Instrument Purge Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_purge_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.size

-- Display: Instrument Purge Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_purge_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Purge Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_purge_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Purge Reason: Alphanumeric
  index, purge_reason = nasdaq_phlxoptions_quoting_sqf_v9_0.purge_reason.dissect(buffer, index, packet, parent)

  -- Sequence: Integer
  index, sequence = nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alpha
  if show.padding then
    index, reserved_16 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.size
  end

  return index
end

-- Dissect: Instrument Purge Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_purge_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.instrument_purge_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_purge_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_purge_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_purge_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Dac Legs: Auction Notification leg definitions, to be used in future to support
-- Delta-Adjusted at Close functionality on Flex

nasdaq_phlxoptions_quoting_sqf_v9_0.flex_dac_legs = {}

-- Size: Flex Dac Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.flex_dac_legs.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.size

-- Display: Flex Dac Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.flex_dac_legs.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Dac Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.flex_dac_legs.fields = function(buffer, offset, packet, parent, flex_dac_legs_index)
  local index = offset

  -- Implicit Flex Dac Legs Index
  if flex_dac_legs_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.flex_dac_legs_index, flex_dac_legs_index)
    tree.set_generated(iteration)
  end

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.size
  end

  return index
end

-- Dissect: Flex Dac Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.flex_dac_legs.dissect = function(buffer, offset, packet, parent, flex_dac_legs_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.flex_dac_legs, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.flex_dac_legs.fields(buffer, offset, packet, parent, flex_dac_legs_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.flex_dac_legs.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.flex_dac_legs.fields(buffer, offset, packet, parent, flex_dac_legs_index)
  end
end

-- ***********************************************************************
-- Auction Notification Message: Announces start, update or end of an Auction (Block, Exposure,
-- Flash, Facilitation, Solicitation, PIM) for simple, complex and stock combo instruments. An end
-- of auction notification has all fields after Auction ID zeroed and blanked out. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.auction_notification_message = {}

-- Calculate size of: Auction Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_notification_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.side.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.price.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.matched_volume.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.volume.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.order_capacity.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.firm_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.occ_account.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.cmta.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.auction_duration.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_size.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_flex_dac_legs.size

  -- Calculate field size from count
  local flex_dac_legs_count = buffer(offset + index - 1, 1):uint()
  index = index + flex_dac_legs_count * 8

  return index
end

-- Display: Auction Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_quoting_sqf_v9_0.order_type.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_phlxoptions_quoting_sqf_v9_0.price.dissect(buffer, index, packet, parent)

  -- Matched Volume: Integer
  index, matched_volume = nasdaq_phlxoptions_quoting_sqf_v9_0.matched_volume.dissect(buffer, index, packet, parent)

  -- Volume: Integer
  index, volume = nasdaq_phlxoptions_quoting_sqf_v9_0.volume.dissect(buffer, index, packet, parent)

  -- Exec Flag: Alpha
  index, exec_flag = nasdaq_phlxoptions_quoting_sqf_v9_0.exec_flag.dissect(buffer, index, packet, parent)

  -- Order Capacity: Alpha
  index, order_capacity = nasdaq_phlxoptions_quoting_sqf_v9_0.order_capacity.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_quoting_sqf_v9_0.firm_id.dissect(buffer, index, packet, parent)

  -- Occ Account: Integer
  index, occ_account = nasdaq_phlxoptions_quoting_sqf_v9_0.occ_account.dissect(buffer, index, packet, parent)

  -- Cmta: Integer
  index, cmta = nasdaq_phlxoptions_quoting_sqf_v9_0.cmta.dissect(buffer, index, packet, parent)

  -- Auction Event: Alpha
  index, auction_event = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_event.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Duration: Integer
  index, auction_duration = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_duration.dissect(buffer, index, packet, parent)

  -- Best Response Price: Price
  index, best_response_price = nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_price.dissect(buffer, index, packet, parent)

  -- Best Response Size: Integer
  index, best_response_size = nasdaq_phlxoptions_quoting_sqf_v9_0.best_response_size.dissect(buffer, index, packet, parent)

  -- Reserved 9: Integer
  if show.padding then
    index, reserved_9 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_9.size
  end

  -- Number Of Flex Dac Legs: Integer
  index, number_of_flex_dac_legs = nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_flex_dac_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Flex Dac Legs
  for flex_dac_legs_index = 1, number_of_flex_dac_legs do
    index, flex_dac_legs = nasdaq_phlxoptions_quoting_sqf_v9_0.flex_dac_legs.dissect(buffer, index, packet, parent, flex_dac_legs_index)
  end

  return index
end

-- Dissect: Auction Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.auction_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Active Qp Self Replenishment Request Reentry Reply Message: Acknowledgement for the ActiveQP
-- Request/Reentry Message. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_reply_message = {}

-- Size: Active Qp Self Replenishment Request Reentry Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_reply_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.requested_replenishment_value.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.active_counter_value.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.size

-- Display: Active Qp Self Replenishment Request Reentry Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Active Qp Self Replenishment Request Reentry Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Status Code: Alphanumeric
  index, status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect(buffer, index, packet, parent)

  -- Requested Replenishment Value: Integer
  index, requested_replenishment_value = nasdaq_phlxoptions_quoting_sqf_v9_0.requested_replenishment_value.dissect(buffer, index, packet, parent)

  -- Active Counter Value: Integer
  index, active_counter_value = nasdaq_phlxoptions_quoting_sqf_v9_0.active_counter_value.dissect(buffer, index, packet, parent)

  -- Set Contract Limit: Integer
  index, set_contract_limit = nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Active Qp Self Replenishment Request Reentry Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_qp_self_replenishment_request_reentry_reply_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Reentry Reply Message: Market Reentry Reply Message. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_reply_message = {}

-- Size: Market Reentry Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_reply_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.size

-- Display: Market Reentry Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Reentry Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Status Code: Alphanumeric
  index, status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_8.size
  end

  return index
end

-- Dissect: Market Reentry Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.market_reentry_reply_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Purge Reply Message: Underlying Purge Reply Message including SentTimestamp.
-- Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_reply_message = {}

-- Size: Underlying Purge Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_reply_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.size

-- Display: Underlying Purge Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Purge Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sent Timestamp: Integer
  index, sent_timestamp = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect(buffer, index, packet, parent)

  -- Status Code: Alphanumeric
  index, status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect(buffer, index, packet, parent)

  -- Sequence: Integer
  index, sequence = nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Purge Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying_purge_reply_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Detailed Quote Responses: 1-200 quote responses of a Detailed Quote Block Reply, one per quote of
-- the submitted block

nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_responses = {}

-- Size: Detailed Quote Responses
nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_responses.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.bid_sequence.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.ask_sequence.size

-- Display: Detailed Quote Responses
nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_responses.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Detailed Quote Responses
nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_responses.fields = function(buffer, offset, packet, parent, detailed_quote_responses_index)
  local index = offset

  -- Implicit Detailed Quote Responses Index
  if detailed_quote_responses_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.detailed_quote_responses_index, detailed_quote_responses_index)
    tree.set_generated(iteration)
  end

  -- Quote Status Code: Alphanumeric
  index, quote_status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.dissect(buffer, index, packet, parent)

  -- Sequence: Integer
  index, sequence = nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.dissect(buffer, index, packet, parent)

  -- Bid Sequence: Integer
  index, bid_sequence = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_sequence.dissect(buffer, index, packet, parent)

  -- Ask Sequence: Integer
  index, ask_sequence = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Detailed Quote Responses
nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_responses.dissect = function(buffer, offset, packet, parent, detailed_quote_responses_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.detailed_quote_responses, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_responses.fields(buffer, offset, packet, parent, detailed_quote_responses_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_responses.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_responses.fields(buffer, offset, packet, parent, detailed_quote_responses_index)
  end
end

-- ***********************************************************************
-- Detailed Quote Block Reply Message: Detailed Quote Reply Message including SentTimestamp.
-- Response to Qa, Qm and Qd; adds individual Bid/Ask sequence numbers. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_block_reply_message = {}

-- Calculate size of: Detailed Quote Block Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_block_reply_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.size

  -- Calculate field size from count
  local detailed_quote_responses_count = buffer(offset + index - 4, 2):uint()
  index = index + detailed_quote_responses_count * 25

  return index
end

-- Display: Detailed Quote Block Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_block_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Detailed Quote Block Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_block_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sent Timestamp: Integer
  index, sent_timestamp = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect(buffer, index, packet, parent)

  -- Block Status Code: Alphanumeric
  index, block_status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.dissect(buffer, index, packet, parent)

  -- Quote Count: Integer
  index, quote_count = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.dissect(buffer, index, packet, parent)

  -- Valid Quote Count: Integer
  index, valid_quote_count = nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.dissect(buffer, index, packet, parent)

  -- Repeating: Detailed Quote Responses
  for detailed_quote_responses_index = 1, quote_count do
    index, detailed_quote_responses = nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_responses.dissect(buffer, index, packet, parent, detailed_quote_responses_index)
  end

  return index
end

-- Dissect: Detailed Quote Block Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_block_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.detailed_quote_block_reply_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_block_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_block_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_block_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Responses: 1-200 quote responses of a Quote Block Reply, one per quote of the submitted
-- block

nasdaq_phlxoptions_quoting_sqf_v9_0.quote_responses = {}

-- Size: Quote Responses
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_responses.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.size

-- Display: Quote Responses
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_responses.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Responses
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_responses.fields = function(buffer, offset, packet, parent, quote_responses_index)
  local index = offset

  -- Implicit Quote Responses Index
  if quote_responses_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_responses_index, quote_responses_index)
    tree.set_generated(iteration)
  end

  -- Quote Status Code: Alphanumeric
  index, quote_status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_status_code.dissect(buffer, index, packet, parent)

  -- Sequence: Integer
  index, sequence = nasdaq_phlxoptions_quoting_sqf_v9_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Responses
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_responses.dissect = function(buffer, offset, packet, parent, quote_responses_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_responses, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_responses.fields(buffer, offset, packet, parent, quote_responses_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_responses.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.quote_responses.fields(buffer, offset, packet, parent, quote_responses_index)
  end
end

-- ***********************************************************************
-- Quote Block Reply Message: Quote Block Reply Message including SentTimestamp. Response to QA, QM
-- and QD. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.quote_block_reply_message = {}

-- Calculate size of: Quote Block Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_block_reply_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.size

  -- Calculate field size from count
  local quote_responses_count = buffer(offset + index - 4, 2):uint()
  index = index + quote_responses_count * 9

  return index
end

-- Display: Quote Block Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_block_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Block Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_block_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sent Timestamp: Integer
  index, sent_timestamp = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect(buffer, index, packet, parent)

  -- Block Status Code: Alphanumeric
  index, block_status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.block_status_code.dissect(buffer, index, packet, parent)

  -- Quote Count: Integer
  index, quote_count = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.dissect(buffer, index, packet, parent)

  -- Valid Quote Count: Integer
  index, valid_quote_count = nasdaq_phlxoptions_quoting_sqf_v9_0.valid_quote_count.dissect(buffer, index, packet, parent)

  -- Repeating: Quote Responses
  for quote_responses_index = 1, quote_count do
    index, quote_responses = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_responses.dissect(buffer, index, packet, parent, quote_responses_index)
  end

  return index
end

-- Dissect: Quote Block Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.quote_block_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.quote_block_reply_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_block_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_block_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.quote_block_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rapid Fire Config Reply Message: Rapid-Fire Config Reply Message. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_reply_message = {}

-- Size: Rapid Fire Config Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_reply_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size

-- Display: Rapid Fire Config Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rapid Fire Config Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Status Code: Alphanumeric
  index, status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rapid Fire Config Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.rapid_fire_config_reply_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Active Qp Self Replenishment Set Limit Reply Message: Acknowledgement message for Set Limit
-- Message. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_reply_message = {}

-- Size: Active Qp Self Replenishment Set Limit Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_reply_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size

-- Display: Active Qp Self Replenishment Set Limit Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Active Qp Self Replenishment Set Limit Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Set Value: Integer
  index, set_value = nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.dissect(buffer, index, packet, parent)

  -- Status Code: Alphanumeric
  index, status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Active Qp Self Replenishment Set Limit Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_qp_self_replenishment_set_limit_reply_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mm Parameter Definition Reply Message: Response to the MM Parameter Definition Request (AE)
-- indicating the validity of the request. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_reply_message = {}

-- Size: Mm Parameter Definition Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_reply_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size

-- Display: Mm Parameter Definition Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mm Parameter Definition Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Status Code: Alphanumeric
  index, status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mm Parameter Definition Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.mm_parameter_definition_reply_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Complex Instrument Reply Message: Response to the Add Complex Instrument Request (AC)
-- indicating the validity of the request. Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_reply_message = {}

-- Size: Add Complex Instrument Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_reply_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size

-- Display: Add Complex Instrument Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Complex Instrument Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Status Code: Alphanumeric
  index, status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Complex Instrument Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.add_complex_instrument_reply_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Notification Subscription Reply Message: Reply to a Notification Subscription Request.
-- Unsequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_reply_message = {}

-- Size: Notification Subscription Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_reply_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size

-- Display: Notification Subscription Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Notification Subscription Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Status Code: Alphanumeric
  index, status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Notification Subscription Reply Message
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.notification_subscription_reply_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Unsequenced Message: The unsequenced (server to client) message carried by the packet,
-- opaque bytes unless an application source dispatches it

nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message = {}

-- Dispatch: Server Unsequenced Message
nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message.dispatch = {
  ["Ab"] = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_reply_message.dissect,
  ["Ac"] = nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_reply_message.dissect,
  ["Ae"] = nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_reply_message.dissect,
  ["Ag"] = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_reply_message.dissect,
  ["AA"] = nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_reply_message.dissect,
  ["QS"] = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_block_reply_message.dissect,
  ["Qs"] = nasdaq_phlxoptions_quoting_sqf_v9_0.detailed_quote_block_reply_message.dissect,
  ["Pr"] = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_reply_message.dissect,
  ["RR"] = nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_reply_message.dissect,
  ["Rg"] = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_reply_message.dissect,
  ["NA"] = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_notification_message.dissect,
  ["ND"] = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_purge_notification_message.dissect,
  ["NU"] = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_notification_message.dissect,
  ["NR"] = nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_notification_message.dissect,
}

-- Dissect: Server Unsequenced Message
nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message.dissect = function(buffer, offset, packet, parent, server_unsequenced_message_type)
  local dissect = nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message.dispatch[server_unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Unsequenced Data Packet: The Unsequenced Data Packets sent by the server carry unsequenced
-- messages from the server to the client. They are delivered on a best-effort basis and do not
-- advance the sequence number

nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_data_packet = {}

-- Read runtime size of: Server Unsequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Server Unsequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Unsequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_server_unsequenced_data_packet)
  local index = offset

  -- Server Unsequenced Message Type: 2 Byte Ascii String Enum with 14 values
  index, server_unsequenced_message_type = nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Server Unsequenced Message: Runtime Type with 14 branches
  index = nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_message.dissect(buffer, index, packet, parent, server_unsequenced_message_type)

  return index
end

-- Dissect: Server Unsequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_server_unsequenced_data_packet)
  local size_of_server_unsequenced_data_packet = nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_server_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_server_unsequenced_data_packet)
    tree.set_len(parent, size_of_server_unsequenced_data_packet)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_server_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Opening Rotation Quote Spread Multiplier Notification Message: Quote Spread Multiplier Message:
-- sent once per underlying permitted on the port and whenever the effective multiplier changes
-- intraday. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.opening_rotation_quote_spread_multiplier_notification_message = {}

-- Size: Opening Rotation Quote Spread Multiplier Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.opening_rotation_quote_spread_multiplier_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.multiplier.size

-- Display: Opening Rotation Quote Spread Multiplier Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.opening_rotation_quote_spread_multiplier_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Opening Rotation Quote Spread Multiplier Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.opening_rotation_quote_spread_multiplier_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Multiplier: Integer
  index, multiplier = nasdaq_phlxoptions_quoting_sqf_v9_0.multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Opening Rotation Quote Spread Multiplier Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.opening_rotation_quote_spread_multiplier_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.opening_rotation_quote_spread_multiplier_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.opening_rotation_quote_spread_multiplier_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.opening_rotation_quote_spread_multiplier_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.opening_rotation_quote_spread_multiplier_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Msar Notification Message: Complex MSAR Execution Notification: the Complex MSAR Request
-- has been executed or cancelled. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_notification_message = {}

-- Size: Complex Msar Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.size

-- Display: Complex Msar Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Msar Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Notification Type: Alpha
  index, notification_type = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_phlxoptions_quoting_sqf_v9_0.price.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Contracts: Integer
  index, contracts = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Integer
  index, liquidity_indicator = nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.dissect(buffer, index, packet, parent)

  -- Price 6: Integer
  index, price_6 = nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Msar Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_msar_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Msar Leg Notification Message: Leg-level information on the execution/out of an MSAR for
-- a complex instrument. Precedes the corresponding Complex MSAR Notification. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_leg_notification_message = {}

-- Size: Complex Msar Leg Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_leg_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.size

-- Display: Complex Msar Leg Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_leg_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Msar Leg Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_leg_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Id: Integer
  index, leg_id = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.dissect(buffer, index, packet, parent)

  -- Leg Instrument Id: Integer
  index, leg_instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Notification Type: Alpha
  index, notification_type = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_phlxoptions_quoting_sqf_v9_0.price.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Leg Side: Alpha
  index, leg_side = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.dissect(buffer, index, packet, parent)

  -- Contracts: Integer
  index, contracts = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Integer
  index, liquidity_indicator = nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.dissect(buffer, index, packet, parent)

  -- Price 6: Integer
  index, price_6 = nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Msar Leg Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_leg_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_msar_leg_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_leg_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_leg_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_leg_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Msar Notification Message: Execution Notification Message: the MSAR Request for a given
-- simple instrument has been executed or cancelled. The Side field reflects the side being swept.
-- Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_notification_message = {}

-- Size: Simple Msar Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.size

-- Display: Simple Msar Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Msar Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Notification Type: Alpha
  index, notification_type = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_type.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_phlxoptions_quoting_sqf_v9_0.price.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Contracts: Integer
  index, contracts = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Integer
  index, liquidity_indicator = nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Msar Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_msar_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Quote Leg Execution Notification Message: Leg level execution of a quote in a complex
-- instrument. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_leg_execution_notification_message = {}

-- Size: Complex Quote Leg Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_leg_execution_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.size

-- Display: Complex Quote Leg Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_leg_execution_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Quote Leg Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_leg_execution_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Instrument Id: Integer
  index, leg_instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Id: Integer
  index, leg_id = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price 6: Integer
  index, price_6 = nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Contracts: Integer
  index, contracts = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Integer
  index, liquidity_indicator = nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Quote Leg Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_leg_execution_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quote_leg_execution_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_leg_execution_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_leg_execution_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_leg_execution_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Quote Execution Notification Message: Informs the participant that its quote for a given
-- complex instrument has been executed. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_execution_notification_message = {}

-- Size: Complex Quote Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_execution_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.size

-- Display: Complex Quote Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_execution_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Quote Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_execution_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price 6: Integer
  index, price_6 = nasdaq_phlxoptions_quoting_sqf_v9_0.price_6.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Contracts: Integer
  index, contracts = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Integer
  index, liquidity_indicator = nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Quote Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_execution_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quote_execution_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_execution_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_execution_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_execution_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Quote Execution Notification Message: Informs the firm that its quote for a given simple
-- instrument has been executed. Only sent if subscribed. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_execution_notification_message = {}

-- Size: Simple Quote Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_execution_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.size

-- Display: Simple Quote Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_execution_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Quote Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_execution_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_phlxoptions_quoting_sqf_v9_0.price.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Contracts: Integer
  index, contracts = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Integer
  index, liquidity_indicator = nasdaq_phlxoptions_quoting_sqf_v9_0.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_quoting_sqf_v9_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_quoting_sqf_v9_0.match_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Quote Execution Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_execution_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quote_execution_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_execution_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_execution_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_execution_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Instrument Trading Action Message: Relays changes in trading status for a complex
-- strategy. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_trading_action_message = {}

-- Size: Complex Instrument Trading Action Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_trading_action_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.size

-- Display: Complex Instrument Trading Action Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Instrument Trading Action Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Instrument Trading Action Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_instrument_trading_action_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Instrument Trading Action Message: Relays changes in trading status for a simple
-- instrument. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_trading_action_message = {}

-- Size: Simple Instrument Trading Action Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_trading_action_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.size

-- Display: Simple Instrument Trading Action Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Instrument Trading Action Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = nasdaq_phlxoptions_quoting_sqf_v9_0.trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Instrument Trading Action Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_instrument_trading_action_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Legs: Leg Definitions, Repeated Number Of Legs times

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_legs = {}

-- Size: Complex Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_legs.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.leg_ratio.size

-- Display: Complex Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_legs.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_legs.fields = function(buffer, offset, packet, parent, complex_legs_index)
  local index = offset

  -- Implicit Complex Legs Index
  if complex_legs_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_legs_index, complex_legs_index)
    tree.set_generated(iteration)
  end

  -- Leg Instrument Id: Integer
  index, leg_instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Side: Alpha
  index, leg_side = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Integer
  index, leg_ratio = nasdaq_phlxoptions_quoting_sqf_v9_0.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Legs
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_legs.dissect = function(buffer, offset, packet, parent, complex_legs_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_legs, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_legs.fields(buffer, offset, packet, parent, complex_legs_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_legs.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_legs.fields(buffer, offset, packet, parent, complex_legs_index)
  end
end

-- ***********************************************************************
-- Complex Instrument Directory Message: Sent when a new complex strategy is created for the first
-- time. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_directory_message = {}

-- Calculate size of: Complex Instrument Directory Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_directory_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.size

  -- Calculate field size from count
  local complex_legs_count = buffer(offset + index - 1, 1):uint()
  index = index + complex_legs_count * 9

  return index
end

-- Display: Complex Instrument Directory Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Instrument Directory Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: Integer
  if show.padding then
    index, reserved_1 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_1.size
  end

  -- Number Of Legs: Integer
  index, number_of_legs = nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Legs
  for complex_legs_index = 1, number_of_legs do
    index, complex_legs = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_legs.dissect(buffer, index, packet, parent, complex_legs_index)
  end

  return index
end

-- Dissect: Complex Instrument Directory Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_instrument_directory_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Instrument Directory Message: Disseminated at the start of each trading day for all
-- symbols trading on the system, and intra-day when attributes change. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_directory_message = {}

-- Size: Simple Instrument Directory Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_directory_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.security_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.expiration.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.size

-- Display: Simple Instrument Directory Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Instrument Directory Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Integer
  index, expiration = nasdaq_phlxoptions_quoting_sqf_v9_0.expiration.dissect(buffer, index, packet, parent)

  -- Strike Price: Price
  index, strike_price = nasdaq_phlxoptions_quoting_sqf_v9_0.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_quoting_sqf_v9_0.option_type.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Closing Type: Alpha
  index, closing_type = nasdaq_phlxoptions_quoting_sqf_v9_0.closing_type.dissect(buffer, index, packet, parent)

  -- Tradable: Alpha
  index, tradable = nasdaq_phlxoptions_quoting_sqf_v9_0.tradable.dissect(buffer, index, packet, parent)

  -- Mpv: Alpha
  index, mpv = nasdaq_phlxoptions_quoting_sqf_v9_0.mpv.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alpha
  if show.padding then
    index, reserved_16 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_16.size
  end

  return index
end

-- Dissect: Simple Instrument Directory Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_instrument_directory_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Signals a market or data feed handler event. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.system_event_message = {}

-- Size: System Event Message
nasdaq_phlxoptions_quoting_sqf_v9_0.system_event_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.version.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.sub_version.size

-- Display: System Event Message
nasdaq_phlxoptions_quoting_sqf_v9_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_phlxoptions_quoting_sqf_v9_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_phlxoptions_quoting_sqf_v9_0.event_code.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_phlxoptions_quoting_sqf_v9_0.version.dissect(buffer, index, packet, parent)

  -- Sub Version: Integer
  index, sub_version = nasdaq_phlxoptions_quoting_sqf_v9_0.sub_version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_phlxoptions_quoting_sqf_v9_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Active Qp Self Replenishment Parameter Definition Notification Message: Optionally delivered
-- contract limit on the badges configured for ActiveQP. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_parameter_definition_notification_message = {}

-- Size: Active Qp Self Replenishment Parameter Definition Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_parameter_definition_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.size

-- Display: Active Qp Self Replenishment Parameter Definition Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_parameter_definition_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Active Qp Self Replenishment Parameter Definition Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_parameter_definition_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.dissect(buffer, index, packet, parent)

  -- Set Contract Limit: Integer
  index, set_contract_limit = nasdaq_phlxoptions_quoting_sqf_v9_0.set_contract_limit.dissect(buffer, index, packet, parent)

  -- Reserved 32: Alpha
  if show.padding then
    index, reserved_32 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.size
  end

  return index
end

-- Dissect: Active Qp Self Replenishment Parameter Definition Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_parameter_definition_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_qp_self_replenishment_parameter_definition_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_parameter_definition_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_parameter_definition_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_parameter_definition_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rapid Fire Config Notification Message: Rapid Fire/Curtailment Config Notification, Phlx, NOM and
-- NTX only (replaced by MM Parameter Definition Notification for ISE, GEMX and MRX). Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_notification_message = {}

-- Size: Rapid Fire Config Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.interval.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.volume.size

-- Display: Rapid Fire Config Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rapid Fire Config Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.dissect(buffer, index, packet, parent)

  -- Percentage: Integer
  index, percentage = nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.dissect(buffer, index, packet, parent)

  -- Interval: Integer
  index, interval = nasdaq_phlxoptions_quoting_sqf_v9_0.interval.dissect(buffer, index, packet, parent)

  -- Volume: Integer
  index, volume = nasdaq_phlxoptions_quoting_sqf_v9_0.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rapid Fire Config Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.rapid_fire_config_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mm Parameter Definition Notification Message: Optionally delivered participant
-- per-underlying/instrument type configuration settings. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_notification_message = {}

-- Size: Mm Parameter Definition Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.interval.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.delta.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.vega.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.size

-- Display: Mm Parameter Definition Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mm Parameter Definition Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.dissect(buffer, index, packet, parent)

  -- Interval: Integer
  index, interval = nasdaq_phlxoptions_quoting_sqf_v9_0.interval.dissect(buffer, index, packet, parent)

  -- Percentage: Integer
  index, percentage = nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.dissect(buffer, index, packet, parent)

  -- Cum Qty: Integer
  index, cum_qty = nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Delta: Integer
  index, delta = nasdaq_phlxoptions_quoting_sqf_v9_0.delta.dissect(buffer, index, packet, parent)

  -- Vega: Integer
  index, vega = nasdaq_phlxoptions_quoting_sqf_v9_0.vega.dissect(buffer, index, packet, parent)

  -- Reserved 32: Alpha
  if show.padding then
    index, reserved_32 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.size
  end

  return index
end

-- Dissect: Mm Parameter Definition Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.mm_parameter_definition_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Permission Notification Message: Sent once per badge/underlying pair, typically right
-- after the instrument directory messages, and intra-day when permissions change. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_permission_notification_message = {}

-- Size: Underlying Permission Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_permission_notification_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.size

-- Display: Underlying Permission Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_permission_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Permission Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_permission_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_quoting_sqf_v9_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_quoting_sqf_v9_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.dissect(buffer, index, packet, parent)

  -- Permitted: Alpha
  index, permitted = nasdaq_phlxoptions_quoting_sqf_v9_0.permitted.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Permission Notification Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_permission_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying_permission_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_permission_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_permission_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_permission_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Msar Reject Message: The Complex MSAR Request is invalid and therefore rejected.
-- Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_reject_message = {}

-- Size: Complex Msar Reject Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_reject_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size

-- Display: Complex Msar Reject Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Msar Reject Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Status Code: Alphanumeric
  index, status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Msar Reject Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_msar_reject_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Msar Accept Message: The Complex MSAR Request was accepted by the matching engine.
-- Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_accept_message = {}

-- Size: Complex Msar Accept Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_accept_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.size

-- Display: Complex Msar Accept Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_accept_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Msar Accept Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_accept_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Msar Type: Alpha
  index, msar_type = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_phlxoptions_quoting_sqf_v9_0.price.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Contracts: Integer
  index, contracts = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect(buffer, index, packet, parent)

  -- Price Protection: Alpha
  index, price_protection = nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.dissect(buffer, index, packet, parent)

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.size
  end

  return index
end

-- Dissect: Complex Msar Accept Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_accept_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_msar_accept_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_accept_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_accept_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_accept_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Msar Reject Message: The MSAR Request is invalid and therefore rejected. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.msar_reject_message = {}

-- Size: Msar Reject Message
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_reject_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.size

-- Display: Msar Reject Message
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Msar Reject Message
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Status Code: Alphanumeric
  index, status_code = nasdaq_phlxoptions_quoting_sqf_v9_0.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Msar Reject Message
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.msar_reject_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.msar_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Msar Accept Message: The MSAR Request was accepted by the matching engine. Sequenced.

nasdaq_phlxoptions_quoting_sqf_v9_0.msar_accept_message = {}

-- Size: Msar Accept Message
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_accept_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size

-- Display: Msar Accept Message
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_accept_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Msar Accept Message
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_accept_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Msar Type: Alpha
  index, msar_type = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_phlxoptions_quoting_sqf_v9_0.price.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Contracts: Integer
  index, contracts = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Msar Accept Message
nasdaq_phlxoptions_quoting_sqf_v9_0.msar_accept_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.msar_accept_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_accept_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_accept_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.msar_accept_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message.dispatch = {
  ["SA"] = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_accept_message.dissect,
  ["SR"] = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_reject_message.dissect,
  ["SY"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_accept_message.dissect,
  ["SN"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_reject_message.dissect,
  ["AP"] = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_permission_notification_message.dissect,
  ["AJ"] = nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_notification_message.dissect,
  ["Af"] = nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_notification_message.dissect,
  ["AK"] = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_parameter_definition_notification_message.dissect,
  ["AS"] = nasdaq_phlxoptions_quoting_sqf_v9_0.system_event_message.dissect,
  ["AD"] = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_directory_message.dissect,
  ["AR"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_directory_message.dissect,
  ["AH"] = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_instrument_trading_action_message.dissect,
  ["AI"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_instrument_trading_action_message.dissect,
  ["NE"] = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_execution_notification_message.dissect,
  ["NV"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_execution_notification_message.dissect,
  ["NW"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_leg_execution_notification_message.dissect,
  ["NS"] = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_notification_message.dissect,
  ["NL"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_leg_notification_message.dissect,
  ["NX"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_notification_message.dissect,
  ["AM"] = nasdaq_phlxoptions_quoting_sqf_v9_0.opening_rotation_quote_spread_multiplier_notification_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.current)
      end
      local value = flow.sequence.next
      if value ~= nil then
        if memo == nil then
          memo = {}
          flow.sequence.frames[packet.number] = memo
        end
        memo[#memo + 1] = value
        flow.sequence.next = value + 1
        if show.sequences then
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_phlxoptions_quoting_sqf_v9_0.stream_frame ~= packet.number or nasdaq_phlxoptions_quoting_sqf_v9_0.stream_occurrence >= #memo then
          nasdaq_phlxoptions_quoting_sqf_v9_0.stream_frame = packet.number
          nasdaq_phlxoptions_quoting_sqf_v9_0.stream_occurrence = 0
        end
        nasdaq_phlxoptions_quoting_sqf_v9_0.stream_occurrence = nasdaq_phlxoptions_quoting_sqf_v9_0.stream_occurrence + 1
        local value = memo[nasdaq_phlxoptions_quoting_sqf_v9_0.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 2 Byte Ascii String Enum with 20 values
  index, sequenced_message_type = nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 20 branches
  index = nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_phlxoptions_quoting_sqf_v9_0.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_rejected_packet.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_phlxoptions_quoting_sqf_v9_0.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_phlxoptions_quoting_sqf_v9_0.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_accepted_packet.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_session.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_phlxoptions_quoting_sqf_v9_0.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_phlxoptions_quoting_sqf_v9_0.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_phlxoptions_quoting_sqf_v9_0.server_payload = {}

-- Dispatch: Server Payload
nasdaq_phlxoptions_quoting_sqf_v9_0.server_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_quoting_sqf_v9_0.debug_packet.dissect,
  ["A"] = nasdaq_phlxoptions_quoting_sqf_v9_0.login_accepted_packet.dissect,
  ["J"] = nasdaq_phlxoptions_quoting_sqf_v9_0.login_rejected_packet.dissect,
  ["S"] = nasdaq_phlxoptions_quoting_sqf_v9_0.sequenced_data_packet.dissect,
  ["U"] = nasdaq_phlxoptions_quoting_sqf_v9_0.server_unsequenced_data_packet.dissect,
  ["H"] = nasdaq_phlxoptions_quoting_sqf_v9_0.server_heartbeat_packet.dissect,
  ["Z"] = nasdaq_phlxoptions_quoting_sqf_v9_0.end_of_session_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_phlxoptions_quoting_sqf_v9_0.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_phlxoptions_quoting_sqf_v9_0.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.size

-- Display: Server Packet Header
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 7 values
  index, server_packet_type = nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_phlxoptions_quoting_sqf_v9_0.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 7 branches
  index = nasdaq_phlxoptions_quoting_sqf_v9_0.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_quoting_sqf_v9_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_quoting_sqf_v9_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: Sqf Packet sent by the server

nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_quoting_sqf_v9_0.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

-- ***********************************************************************
-- Logout Request Packet: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

nasdaq_phlxoptions_quoting_sqf_v9_0.logout_request_packet = {}

-- Display: Logout Request Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.logout_request_packet.display = function(packet, parent, length)
  return "Logout Request Packet"
end


-- Dissect: Logout Request Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.logout_request_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.logout_request_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat Packet: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_quoting_sqf_v9_0.client_heartbeat_packet = {}

-- Display: Client Heartbeat Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.client_heartbeat_packet.display = function(packet, parent, length)
  return "Client Heartbeat Packet"
end


-- Dissect: Client Heartbeat Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.client_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_quoting_sqf_v9_0.client_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Complex Msar Request Message: MSAR request for a complex instrument. Price cannot be negative;
-- the Debit/Credit indicator gives the sign.

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_request_message = {}

-- Size: Complex Msar Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_request_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.debit_credit.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.size

-- Display: Complex Msar Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Msar Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Msar Type: Alpha
  index, msar_type = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_phlxoptions_quoting_sqf_v9_0.price.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Debit Credit: Alphanumeric
  index, debit_credit = nasdaq_phlxoptions_quoting_sqf_v9_0.debit_credit.dissect(buffer, index, packet, parent)

  -- Contracts: Integer
  index, contracts = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect(buffer, index, packet, parent)

  -- Price Protection: Alpha
  index, price_protection = nasdaq_phlxoptions_quoting_sqf_v9_0.price_protection.dissect(buffer, index, packet, parent)

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.size
  end

  return index
end

-- Dissect: Complex Msar Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_msar_request_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Msar Request Message: SQF Market Sweep and Auction Response (MSAR) request for a simple
-- instrument. A size of zero cancels a prior auction response for the same instrument/price/side.

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_request_message = {}

-- Size: Simple Msar Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_request_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.side.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.size

-- Display: Simple Msar Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Msar Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Msar Type: Alpha
  index, msar_type = nasdaq_phlxoptions_quoting_sqf_v9_0.msar_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_quoting_sqf_v9_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_phlxoptions_quoting_sqf_v9_0.price.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_quoting_sqf_v9_0.side.dissect(buffer, index, packet, parent)

  -- Contracts: Integer
  index, contracts = nasdaq_phlxoptions_quoting_sqf_v9_0.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Msar Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_msar_request_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Active Qp Self Replenishment Request Reentry Message: ActiveQP/Self-Replenishment Request/Reentry
-- Message: partial replenishment (removes a number of contracts from the Active QP counter) or full
-- replenishment/reentry (value 0).

nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_message = {}

-- Size: Active Qp Self Replenishment Request Reentry Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.replenishment_value.size

-- Display: Active Qp Self Replenishment Request Reentry Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Active Qp Self Replenishment Request Reentry Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Replenishment Value: Integer
  index, replenishment_value = nasdaq_phlxoptions_quoting_sqf_v9_0.replenishment_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Active Qp Self Replenishment Request Reentry Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_qp_self_replenishment_request_reentry_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Reentry Request Message: Market Reentry Message: resets risk protection previously
-- triggered by a Rapid Fire/Curtailment event or a user Purge request.

nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_request_message = {}

-- Size: Market Reentry Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_request_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.size

-- Display: Market Reentry Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Reentry Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Reentry Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.market_reentry_request_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Purge Request Message: Underlying Purge Message including SentTimestamp: pulls all
-- quotes for all options contracts of the specified underlying and inhibits new quotes until
-- reentry.

nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_request_message = {}

-- Size: Underlying Purge Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_request_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.size

-- Display: Underlying Purge Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Purge Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sent Timestamp: Integer
  index, sent_timestamp = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Purge Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.underlying_purge_request_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Quotes: Quotes of a Complex Quote Block

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quotes = {}

-- Size: Complex Quotes
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quotes.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.size

-- Display: Complex Quotes
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quotes.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Quotes
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quotes.fields = function(buffer, offset, packet, parent, complex_quotes_index)
  local index = offset

  -- Implicit Complex Quotes Index
  if complex_quotes_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quotes_index, complex_quotes_index)
    tree.set_generated(iteration)
  end

  -- Quote Id: Integer
  index, quote_id = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Price: Price
  index, bid_price = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Integer
  index, bid_size = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.dissect(buffer, index, packet, parent)

  -- Ask Price: Price
  index, ask_price = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size: Integer
  index, ask_size = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.dissect(buffer, index, packet, parent)

  -- Reentry Indicator: Alpha
  index, reentry_indicator = nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.dissect(buffer, index, packet, parent)

  -- Stock Leg Short Sale: Alpha
  index, stock_leg_short_sale = nasdaq_phlxoptions_quoting_sqf_v9_0.stock_leg_short_sale.dissect(buffer, index, packet, parent)

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_4.size
  end

  return index
end

-- Dissect: Complex Quotes
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quotes.dissect = function(buffer, offset, packet, parent, complex_quotes_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quotes, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quotes.fields(buffer, offset, packet, parent, complex_quotes_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quotes.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quotes.fields(buffer, offset, packet, parent, complex_quotes_index)
  end
end

-- ***********************************************************************
-- Complex Quote Block Detailed Message: Complex Quote Block including SentTimestamp, results in a
-- Detailed Quote Block Reply (Qs).

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_detailed_message = {}

-- Calculate size of: Complex Quote Block Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_detailed_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.size

  -- Calculate field size from count
  local complex_quotes_count = buffer(offset + index - 2, 2):uint()
  index = index + complex_quotes_count * 34

  return index
end

-- Display: Complex Quote Block Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_detailed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Quote Block Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_detailed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sent Timestamp: Integer
  index, sent_timestamp = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect(buffer, index, packet, parent)

  -- Quote Count: Integer
  index, quote_count = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Quotes
  for complex_quotes_index = 1, quote_count do
    index, complex_quotes = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quotes.dissect(buffer, index, packet, parent, complex_quotes_index)
  end

  return index
end

-- Dissect: Complex Quote Block Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_detailed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quote_block_detailed_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_detailed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_detailed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_detailed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Quote Block Message: Complex Quote Block including SentTimestamp, results in a regular
-- Quote Block Reply (QS). Bid/Ask prices for complex instruments can be zero or negative.

nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_message = {}

-- Calculate size of: Complex Quote Block Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.size

  -- Calculate field size from count
  local complex_quotes_count = buffer(offset + index - 2, 2):uint()
  index = index + complex_quotes_count * 34

  return index
end

-- Display: Complex Quote Block Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Quote Block Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sent Timestamp: Integer
  index, sent_timestamp = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect(buffer, index, packet, parent)

  -- Quote Count: Integer
  index, quote_count = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Quotes
  for complex_quotes_index = 1, quote_count do
    index, complex_quotes = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quotes.dissect(buffer, index, packet, parent, complex_quotes_index)
  end

  return index
end

-- Dissect: Complex Quote Block Message
nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.complex_quote_block_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Quotes Long Form: Quotes of a Simple Quote Block (long form)

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes_long_form = {}

-- Size: Simple Quotes Long Form
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes_long_form.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.size

-- Display: Simple Quotes Long Form
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes_long_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Quotes Long Form
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes_long_form.fields = function(buffer, offset, packet, parent, simple_quotes_long_form_index)
  local index = offset

  -- Implicit Simple Quotes Long Form Index
  if simple_quotes_long_form_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quotes_long_form_index, simple_quotes_long_form_index)
    tree.set_generated(iteration)
  end

  -- Quote Id: Integer
  index, quote_id = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Price: Price
  index, bid_price = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Integer
  index, bid_size = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.dissect(buffer, index, packet, parent)

  -- Ask Price: Price
  index, ask_price = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size: Integer
  index, ask_size = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.dissect(buffer, index, packet, parent)

  -- Reentry Indicator: Alpha
  index, reentry_indicator = nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Quotes Long Form
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes_long_form.dissect = function(buffer, offset, packet, parent, simple_quotes_long_form_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quotes_long_form, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes_long_form.fields(buffer, offset, packet, parent, simple_quotes_long_form_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes_long_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes_long_form.fields(buffer, offset, packet, parent, simple_quotes_long_form_index)
  end
end

-- ***********************************************************************
-- Simple Quote Block Long Form Detailed Message: Simple Quote Block (long form) including
-- SentTimestamp, results in a Detailed Quote Block Reply (Qs).

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_detailed_message = {}

-- Calculate size of: Simple Quote Block Long Form Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_detailed_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.size

  -- Calculate field size from count
  local simple_quotes_long_form_count = buffer(offset + index - 2, 2):uint()
  index = index + simple_quotes_long_form_count * 29

  return index
end

-- Display: Simple Quote Block Long Form Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_detailed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Quote Block Long Form Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_detailed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sent Timestamp: Integer
  index, sent_timestamp = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect(buffer, index, packet, parent)

  -- Quote Count: Integer
  index, quote_count = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.dissect(buffer, index, packet, parent)

  -- Repeating: Simple Quotes Long Form
  for simple_quotes_long_form_index = 1, quote_count do
    index, simple_quotes_long_form = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes_long_form.dissect(buffer, index, packet, parent, simple_quotes_long_form_index)
  end

  return index
end

-- Dissect: Simple Quote Block Long Form Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_detailed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quote_block_long_form_detailed_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_detailed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_detailed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_detailed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Quote Block Long Form Message: Simple Quote Block (long form) including SentTimestamp,
-- results in a regular Quote Block Reply (QS). Adds a per quote QuoteID.

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_message = {}

-- Calculate size of: Simple Quote Block Long Form Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.size

  -- Calculate field size from count
  local simple_quotes_long_form_count = buffer(offset + index - 2, 2):uint()
  index = index + simple_quotes_long_form_count * 29

  return index
end

-- Display: Simple Quote Block Long Form Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Quote Block Long Form Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sent Timestamp: Integer
  index, sent_timestamp = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect(buffer, index, packet, parent)

  -- Quote Count: Integer
  index, quote_count = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.dissect(buffer, index, packet, parent)

  -- Repeating: Simple Quotes Long Form
  for simple_quotes_long_form_index = 1, quote_count do
    index, simple_quotes_long_form = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes_long_form.dissect(buffer, index, packet, parent, simple_quotes_long_form_index)
  end

  return index
end

-- Dissect: Simple Quote Block Long Form Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quote_block_long_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Quotes: Quotes of a Simple Quote Block (short form)

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes = {}

-- Size: Simple Quotes
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.size

-- Display: Simple Quotes
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Quotes
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes.fields = function(buffer, offset, packet, parent, simple_quotes_index)
  local index = offset

  -- Implicit Simple Quotes Index
  if simple_quotes_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quotes_index, simple_quotes_index)
    tree.set_generated(iteration)
  end

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Price: Price
  index, bid_price = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Integer
  index, bid_size = nasdaq_phlxoptions_quoting_sqf_v9_0.bid_size.dissect(buffer, index, packet, parent)

  -- Ask Price: Price
  index, ask_price = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size: Integer
  index, ask_size = nasdaq_phlxoptions_quoting_sqf_v9_0.ask_size.dissect(buffer, index, packet, parent)

  -- Reentry Indicator: Alpha
  index, reentry_indicator = nasdaq_phlxoptions_quoting_sqf_v9_0.reentry_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Quotes
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes.dissect = function(buffer, offset, packet, parent, simple_quotes_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quotes, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes.fields(buffer, offset, packet, parent, simple_quotes_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes.fields(buffer, offset, packet, parent, simple_quotes_index)
  end
end

-- ***********************************************************************
-- Simple Quote Block Short Form Detailed Message: Simple Quote Block (short form) including
-- SentTimestamp, results in a Detailed Quote Block Reply (Qs).

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_detailed_message = {}

-- Calculate size of: Simple Quote Block Short Form Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_detailed_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.size

  -- Calculate field size from count
  local simple_quotes_count = buffer(offset + index - 2, 2):uint()
  index = index + simple_quotes_count * 21

  return index
end

-- Display: Simple Quote Block Short Form Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_detailed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Quote Block Short Form Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_detailed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sent Timestamp: Integer
  index, sent_timestamp = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect(buffer, index, packet, parent)

  -- Quote Count: Integer
  index, quote_count = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.dissect(buffer, index, packet, parent)

  -- Repeating: Simple Quotes
  for simple_quotes_index = 1, quote_count do
    index, simple_quotes = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes.dissect(buffer, index, packet, parent, simple_quotes_index)
  end

  return index
end

-- Dissect: Simple Quote Block Short Form Detailed Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_detailed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quote_block_short_form_detailed_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_detailed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_detailed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_detailed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Quote Block Short Form Message: Simple Quote Block (short form) including SentTimestamp,
-- results in a regular Quote Block Reply (QS). Up to 200 quotes for simple instruments; the
-- MessageID identifies the whole block.

nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_message = {}

-- Calculate size of: Simple Quote Block Short Form Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.size

  -- Calculate field size from count
  local simple_quotes_count = buffer(offset + index - 2, 2):uint()
  index = index + simple_quotes_count * 21

  return index
end

-- Display: Simple Quote Block Short Form Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Quote Block Short Form Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Sent Timestamp: Integer
  index, sent_timestamp = nasdaq_phlxoptions_quoting_sqf_v9_0.sent_timestamp.dissect(buffer, index, packet, parent)

  -- Quote Count: Integer
  index, quote_count = nasdaq_phlxoptions_quoting_sqf_v9_0.quote_count.dissect(buffer, index, packet, parent)

  -- Repeating: Simple Quotes
  for simple_quotes_index = 1, quote_count do
    index, simple_quotes = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quotes.dissect(buffer, index, packet, parent, simple_quotes_index)
  end

  return index
end

-- Dissect: Simple Quote Block Short Form Message
nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.simple_quote_block_short_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rapid Fire Config Request Message: Rapid Fire/Curtailment Config Request. Supported on Phlx, NOM
-- and NTX; replaced by the MM Parameter Definition messages.

nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_request_message = {}

-- Size: Rapid Fire Config Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_request_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.interval.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.size

-- Display: Rapid Fire Config Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rapid Fire Config Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Percentage: Integer
  index, percentage = nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.dissect(buffer, index, packet, parent)

  -- Interval: Integer
  index, interval = nasdaq_phlxoptions_quoting_sqf_v9_0.interval.dissect(buffer, index, packet, parent)

  -- Cum Qty: Integer
  index, cum_qty = nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rapid Fire Config Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.rapid_fire_config_request_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Active Qp Self Replenishment Set Limit Message: ActiveQP/Self-Replenishment Set Limit Message:
-- sets the contract limit for self-replenishment purge.

nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_message = {}

-- Size: Active Qp Self Replenishment Set Limit Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.size

-- Display: Active Qp Self Replenishment Set Limit Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Active Qp Self Replenishment Set Limit Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Set Value: Integer
  index, set_value = nasdaq_phlxoptions_quoting_sqf_v9_0.set_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Active Qp Self Replenishment Set Limit Message
nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.active_qp_self_replenishment_set_limit_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mm Parameter Definition Request Message: Sets the Rapid Fire/Curtailment parameters (CumQty,
-- Percentage, Delta, Vega and Interval) per underlying and instrument type. Rejected if the badge
-- is configured for ActiveQP.

nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_request_message = {}

-- Size: Mm Parameter Definition Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_request_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.interval.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.delta.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.vega.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.size

-- Display: Mm Parameter Definition Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mm Parameter Definition Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = nasdaq_phlxoptions_quoting_sqf_v9_0.instrument_type.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying.dissect(buffer, index, packet, parent)

  -- Interval: Integer
  index, interval = nasdaq_phlxoptions_quoting_sqf_v9_0.interval.dissect(buffer, index, packet, parent)

  -- Percentage: Integer
  index, percentage = nasdaq_phlxoptions_quoting_sqf_v9_0.percentage.dissect(buffer, index, packet, parent)

  -- Cum Qty: Integer
  index, cum_qty = nasdaq_phlxoptions_quoting_sqf_v9_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Delta: Integer
  index, delta = nasdaq_phlxoptions_quoting_sqf_v9_0.delta.dissect(buffer, index, packet, parent)

  -- Vega: Integer
  index, vega = nasdaq_phlxoptions_quoting_sqf_v9_0.vega.dissect(buffer, index, packet, parent)

  -- Reserved 32: Alpha
  if show.padding then
    index, reserved_32 = nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.reserved_32.size
  end

  return index
end

-- Dissect: Mm Parameter Definition Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.mm_parameter_definition_request_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Complex Instrument Request Message: Defines a new complex instrument. A valid request results
-- in an Add Complex Instrument Reply with Status Code space and a Complex Instrument Directory
-- message.

nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_request_message = {}

-- Calculate size of: Add Complex Instrument Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_request_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.size

  index = index + nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.size

  -- Calculate field size from count
  local complex_legs_count = buffer(offset + index - 1, 1):uint()
  index = index + complex_legs_count * 9

  return index
end

-- Display: Add Complex Instrument Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Complex Instrument Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Integer
  index, number_of_legs = nasdaq_phlxoptions_quoting_sqf_v9_0.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Legs
  for complex_legs_index = 1, number_of_legs do
    index, complex_legs = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_legs.dissect(buffer, index, packet, parent, complex_legs_index)
  end

  return index
end

-- Dissect: Add Complex Instrument Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.add_complex_instrument_request_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Notification Subscription Request Message: Modifies the set of optional notification types
-- delivered on the current session.

nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_request_message = {}

-- Size: Notification Subscription Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_request_message.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.badge.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.subscription.size

-- Display: Notification Subscription Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Notification Subscription Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Badge: Alphanumeric
  index, badge = nasdaq_phlxoptions_quoting_sqf_v9_0.badge.dissect(buffer, index, packet, parent)

  -- Message Id: Integer
  index, message_id = nasdaq_phlxoptions_quoting_sqf_v9_0.message_id.dissect(buffer, index, packet, parent)

  -- Subscription: Alphanumeric
  index, subscription = nasdaq_phlxoptions_quoting_sqf_v9_0.subscription.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Notification Subscription Request Message
nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.notification_subscription_request_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message = {}

-- Dispatch: Unsequenced Message
nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message.dispatch = {
  ["AB"] = nasdaq_phlxoptions_quoting_sqf_v9_0.notification_subscription_request_message.dissect,
  ["AC"] = nasdaq_phlxoptions_quoting_sqf_v9_0.add_complex_instrument_request_message.dissect,
  ["AE"] = nasdaq_phlxoptions_quoting_sqf_v9_0.mm_parameter_definition_request_message.dissect,
  ["AG"] = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_set_limit_message.dissect,
  ["AF"] = nasdaq_phlxoptions_quoting_sqf_v9_0.rapid_fire_config_request_message.dissect,
  ["QA"] = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_message.dissect,
  ["Qa"] = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_short_form_detailed_message.dissect,
  ["QM"] = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_message.dissect,
  ["Qm"] = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_quote_block_long_form_detailed_message.dissect,
  ["QD"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_message.dissect,
  ["Qd"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_quote_block_detailed_message.dissect,
  ["Pu"] = nasdaq_phlxoptions_quoting_sqf_v9_0.underlying_purge_request_message.dissect,
  ["RU"] = nasdaq_phlxoptions_quoting_sqf_v9_0.market_reentry_request_message.dissect,
  ["RG"] = nasdaq_phlxoptions_quoting_sqf_v9_0.active_qp_self_replenishment_request_reentry_message.dissect,
  ["SB"] = nasdaq_phlxoptions_quoting_sqf_v9_0.simple_msar_request_message.dissect,
  ["SX"] = nasdaq_phlxoptions_quoting_sqf_v9_0.complex_msar_request_message.dissect,
}

-- Dissect: Unsequenced Message
nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 2 Byte Ascii String Enum with 16 values
  index, unsequenced_message_type = nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 16 branches
  index = nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_phlxoptions_quoting_sqf_v9_0.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_request_packet.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.username.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.password.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.requested_session.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.requested_sequence_number.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.heartbeat_timeout.size

-- Display: Login Request Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_phlxoptions_quoting_sqf_v9_0.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_phlxoptions_quoting_sqf_v9_0.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_phlxoptions_quoting_sqf_v9_0.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_phlxoptions_quoting_sqf_v9_0.requested_sequence_number.dissect(buffer, index, packet, parent)

  -- Heartbeat Timeout: 5 Byte Ascii String
  index, heartbeat_timeout = nasdaq_phlxoptions_quoting_sqf_v9_0.heartbeat_timeout.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_phlxoptions_quoting_sqf_v9_0.client_payload = {}

-- Dispatch: Client Payload
nasdaq_phlxoptions_quoting_sqf_v9_0.client_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_quoting_sqf_v9_0.debug_packet.dissect,
  ["L"] = nasdaq_phlxoptions_quoting_sqf_v9_0.login_request_packet.dissect,
  ["U"] = nasdaq_phlxoptions_quoting_sqf_v9_0.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_phlxoptions_quoting_sqf_v9_0.client_heartbeat_packet.dissect,
  ["O"] = nasdaq_phlxoptions_quoting_sqf_v9_0.logout_request_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_phlxoptions_quoting_sqf_v9_0.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_phlxoptions_quoting_sqf_v9_0.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header.size =
  nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.size + 
  nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.size

-- Display: Client Packet Header
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_quoting_sqf_v9_0.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_phlxoptions_quoting_sqf_v9_0.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_phlxoptions_quoting_sqf_v9_0.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_quoting_sqf_v9_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_quoting_sqf_v9_0.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_quoting_sqf_v9_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: Sqf Packet sent by the client

nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_quoting_sqf_v9_0.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_quoting_sqf_v9_0.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_phlxoptions_quoting_sqf_v9_0.init()
  nasdaq_phlxoptions_quoting_sqf_v9_0.accepted_sequence_number.current = nil
  nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.current = nil
  nasdaq_phlxoptions_quoting_sqf_v9_0.conversation.flows = {}
end

-- Connection roles for Nasdaq PhlxOptions Quoting Sqf 9.0: Client is the initiator, Server is the acceptor
-- Initiator endpoint of each conversation, recorded from its first frame
local initiators = {}

-- Conversations whose first frame proved to be the acceptor's: the heuristic swaps the sides
local swapped = {}

-- Endpoint key of an address and port
local function endpoint(address, port)
  return tostring(address)..":"..tostring(port)
end


-- Conversation key, the same in both directions
local function conversation(packet)
  local source = endpoint(packet.src, packet.src_port)
  local destination = endpoint(packet.dst, packet.dst_port)

  if source < destination then
    return source.." "..destination
  end

  return destination.." "..source
end


-- Connection role of the frame's sender
nasdaq_phlxoptions_quoting_sqf_v9_0.role = function(packet, buffer)
  if omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.acceptor_port

  if acceptor_port ~= 0 and packet.dst_port == acceptor_port then
    return "initiator"
  end

  if acceptor_port ~= 0 and packet.src_port == acceptor_port then
    return "acceptor"
  end

  local key = conversation(packet)
  local sender = endpoint(packet.src, packet.src_port)

  if initiators[key] == nil then
    initiators[key] = sender

    -- A first frame only the acceptor's messages match: the acceptor spoke first
    if buffer ~= nil and not nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet.fingerprint(buffer) and nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_phlxoptions_quoting_sqf_v9_0.prefs.swap_sides then
    sender_initiated = not sender_initiated
  end

  if swapped[key] then
    sender_initiated = not sender_initiated
  end

  if sender_initiated then
    return "initiator"
  end

  return "acceptor"
end


-- Swap the resolved sides of the frame's conversation
nasdaq_phlxoptions_quoting_sqf_v9_0.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq PhlxOptions Quoting Sqf 9.0
function omi_nasdaq_phlxoptions_quoting_sqf_v9_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_phlxoptions_quoting_sqf_v9_0.name

  local role = nasdaq_phlxoptions_quoting_sqf_v9_0.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0, buffer(), omi_nasdaq_phlxoptions_quoting_sqf_v9_0.description, "("..buffer:len().." Bytes)")
    return nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_phlxoptions_quoting_sqf_v9_0, buffer(), omi_nasdaq_phlxoptions_quoting_sqf_v9_0.description, "("..buffer:len().." Bytes)")
  return nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local client_packet_type = buffer(2, 1):string()

  -- Debug Packet
  if client_packet_type == "+" then
    return true
  end

  -- Login Request Packet
  if client_packet_type == "L" then
    return true
  end

  -- Unsequenced Data Packet
  if client_packet_type == "U" then
    return true
  end

  -- Client Heartbeat Packet
  if client_packet_type == "R" then
    return true
  end

  -- Logout Request Packet
  if client_packet_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local server_packet_type = buffer(2, 1):string()

  -- Debug Packet
  if server_packet_type == "+" then
    return true
  end

  -- Login Accepted Packet
  if server_packet_type == "A" then
    return true
  end

  -- Login Rejected Packet
  if server_packet_type == "J" then
    return true
  end

  -- Sequenced Data Packet
  if server_packet_type == "S" then
    return true
  end

  -- Server Unsequenced Data Packet
  if server_packet_type == "U" then
    return true
  end

  -- Server Heartbeat Packet
  if server_packet_type == "H" then
    return true
  end

  -- End Of Session Packet
  if server_packet_type == "Z" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq PhlxOptions Quoting Sqf 9.0 (Tcp)
local function omi_nasdaq_phlxoptions_quoting_sqf_v9_0_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_phlxoptions_quoting_sqf_v9_0.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_quoting_sqf_v9_0
  omi_nasdaq_phlxoptions_quoting_sqf_v9_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions Quoting Sqf 9.0 (Tcp)
local function omi_nasdaq_phlxoptions_quoting_sqf_v9_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_phlxoptions_quoting_sqf_v9_0.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_quoting_sqf_v9_0
  omi_nasdaq_phlxoptions_quoting_sqf_v9_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions Quoting Sqf 9.0 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_phlxoptions_quoting_sqf_v9_0_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_phlxoptions_quoting_sqf_v9_0.role(packet)
  local initiator = omi_nasdaq_phlxoptions_quoting_sqf_v9_0_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_phlxoptions_quoting_sqf_v9_0_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_phlxoptions_quoting_sqf_v9_0.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_phlxoptions_quoting_sqf_v9_0.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq PhlxOptions Quoting Sqf 9.0
omi_nasdaq_phlxoptions_quoting_sqf_v9_0:register_heuristic("tcp", omi_nasdaq_phlxoptions_quoting_sqf_v9_0_tcp_heuristic)

-- Register Nasdaq PhlxOptions Quoting Sqf 9.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_phlxoptions_quoting_sqf_v9_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 9.0
--   Date: Tuesday, September 22, 2026
--   Specification: Options_SQF.pdf
--   Specification: Options_ETH_SQF (2026-11-28).pdf
--   Specification: SoupBinTCP41.pdf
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
