-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Iex IexEquities Deep Snap 1.6 Protocol
local omi_iex_iexequities_deep_snap_v1_6 = Proto("Omi.Iex.IexEquities.Deep.Snap.v1.6", "Iex IexEquities Deep Snap 1.6")

-- Protocol table
local iex_iexequities_deep_snap_v1_6 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Iex IexEquities Deep Snap 1.6 Fields
omi_iex_iexequities_deep_snap_v1_6.fields.adjusted_poc_price = ProtoField.new("Adjusted Poc Price", "iex.iexequities.deep.snap.v1.6.adjustedpocprice", ftypes.DOUBLE, nil, nil, nil, "Corporate action adjusted previous official closing price")
omi_iex_iexequities_deep_snap_v1_6.fields.auction_book_clearing_price = ProtoField.new("Auction Book Clearing Price", "iex.iexequities.deep.snap.v1.6.auctionbookclearingprice", ftypes.DOUBLE, nil, nil, nil, "Clearing price using orders on the Auction Book")
omi_iex_iexequities_deep_snap_v1_6.fields.auction_type = ProtoField.new("Auction Type", "iex.iexequities.deep.snap.v1.6.auctiontype", ftypes.STRING, nil, nil, nil, "Auction type identifier")
omi_iex_iexequities_deep_snap_v1_6.fields.authentication_token = ProtoField.new("Authentication Token", "iex.iexequities.deep.snap.v1.6.authenticationtoken", ftypes.STRING, nil, nil, nil, "Token supplied by Iex Market Ops, left justified and space padded on the right")
omi_iex_iexequities_deep_snap_v1_6.fields.channel_id = ProtoField.new("Channel Id", "iex.iexequities.deep.snap.v1.6.channelid", ftypes.UINT32, nil, nil, nil, "Channel identifier from the Deep feed IexTp header")
omi_iex_iexequities_deep_snap_v1_6.fields.collar_reference_price = ProtoField.new("Collar Reference Price", "iex.iexequities.deep.snap.v1.6.collarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference priced used for the auction collar, if any")
omi_iex_iexequities_deep_snap_v1_6.fields.detail = ProtoField.new("Detail", "iex.iexequities.deep.snap.v1.6.detail", ftypes.STRING, nil, nil, nil, "Detail of the Reg. SHO short sale price test restriction status")
omi_iex_iexequities_deep_snap_v1_6.fields.etp = ProtoField.new("Etp", "iex.iexequities.deep.snap.v1.6.etp", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Symbol is an ETP")
omi_iex_iexequities_deep_snap_v1_6.fields.event_flags = ProtoField.new("Event Flags", "iex.iexequities.deep.snap.v1.6.eventflags", ftypes.UINT8, nil, nil, nil, "Identifies event processing by the System")
omi_iex_iexequities_deep_snap_v1_6.fields.extended_hours = ProtoField.new("Extended Hours", "iex.iexequities.deep.snap.v1.6.extendedhours", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Extended Hours Trade")
omi_iex_iexequities_deep_snap_v1_6.fields.extension_number = ProtoField.new("Extension Number", "iex.iexequities.deep.snap.v1.6.extensionnumber", ftypes.STRING, nil, nil, nil, "Number of extensions an auction received")
omi_iex_iexequities_deep_snap_v1_6.fields.first_message_sequence_number = ProtoField.new("First Message Sequence Number", "iex.iexequities.deep.snap.v1.6.firstmessagesequencenumber", ftypes.INT64, nil, nil, nil, "Sequence of the first message in the segment")
omi_iex_iexequities_deep_snap_v1_6.fields.iex_tp_message_block_length = ProtoField.new("Iex Tp Message Block Length", "iex.iexequities.deep.snap.v1.6.iextpmessageblocklength", ftypes.UINT16, nil, nil, nil, "Length in bytes of the IexTp message block that follows this field: the IexTp Message Length field and the message")
omi_iex_iexequities_deep_snap_v1_6.fields.iex_tp_message_length = ProtoField.new("Iex Tp Message Length", "iex.iexequities.deep.snap.v1.6.iextpmessagelength", ftypes.UINT16, nil, nil, nil, "Length of the wrapped Deep message in bytes not including this field")
omi_iex_iexequities_deep_snap_v1_6.fields.iex_tp_message_type = ProtoField.new("Iex Tp Message Type", "iex.iexequities.deep.snap.v1.6.iextpmessagetype", ftypes.STRING, nil, nil, nil, "Code identifying the wrapped Deep message type")
omi_iex_iexequities_deep_snap_v1_6.fields.iextp_header = ProtoField.new("Iextp Header", "iex.iexequities.deep.snap.v1.6.iextpheader", ftypes.STRING, nil, nil, nil, "IexTp header of the wrapped feed message")
omi_iex_iexequities_deep_snap_v1_6.fields.imbalance_shares = ProtoField.new("Imbalance Shares", "iex.iexequities.deep.snap.v1.6.imbalanceshares", ftypes.UINT32, nil, nil, nil, "Number of unpaired shares at the Reference Price using orders on the Auction Book")
omi_iex_iexequities_deep_snap_v1_6.fields.imbalance_side = ProtoField.new("Imbalance Side", "iex.iexequities.deep.snap.v1.6.imbalanceside", ftypes.STRING, nil, nil, nil, "Side of the unpaired shares at the Reference Price using orders on the Auction Book")
omi_iex_iexequities_deep_snap_v1_6.fields.indicative_clearing_price = ProtoField.new("Indicative Clearing Price", "iex.iexequities.deep.snap.v1.6.indicativeclearingprice", ftypes.DOUBLE, nil, nil, nil, "Clearing price using Eligible Auction Orders")
omi_iex_iexequities_deep_snap_v1_6.fields.intermarket_sweep = ProtoField.new("Intermarket Sweep", "iex.iexequities.deep.snap.v1.6.intermarketsweep", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Intermarket Sweep Order")
omi_iex_iexequities_deep_snap_v1_6.fields.lower_auction_collar = ProtoField.new("Lower Auction Collar", "iex.iexequities.deep.snap.v1.6.lowerauctioncollar", ftypes.DOUBLE, nil, nil, nil, "Lower threshold price of the auction collar, if any")
omi_iex_iexequities_deep_snap_v1_6.fields.luld_tier = ProtoField.new("Luld Tier", "iex.iexequities.deep.snap.v1.6.luldtier", ftypes.UINT8, nil, nil, nil, "Indicates which Limit Up-Limit Down price band calculation parameter is to be used")
omi_iex_iexequities_deep_snap_v1_6.fields.message_count = ProtoField.new("Message Count", "iex.iexequities.deep.snap.v1.6.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages in the payload")
omi_iex_iexequities_deep_snap_v1_6.fields.message_length = ProtoField.new("Message Length", "iex.iexequities.deep.snap.v1.6.messagelength", ftypes.UINT16, nil, nil, nil, "Length of message in bytes not including this field")
omi_iex_iexequities_deep_snap_v1_6.fields.message_protocol_id = ProtoField.new("Message Protocol Id", "iex.iexequities.deep.snap.v1.6.messageprotocolid", ftypes.UINT16, nil, nil, nil, "Unique identifier of the higher layer protocol")
omi_iex_iexequities_deep_snap_v1_6.fields.message_type = ProtoField.new("Message Type", "iex.iexequities.deep.snap.v1.6.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_iex_iexequities_deep_snap_v1_6.fields.minimum_sequence_number = ProtoField.new("Minimum Sequence Number", "iex.iexequities.deep.snap.v1.6.minimumsequencenumber", ftypes.INT64, nil, nil, nil, "Minimum sequence number useable by the client, zero returns the latest snapshot available")
omi_iex_iexequities_deep_snap_v1_6.fields.odd_lot = ProtoField.new("Odd Lot", "iex.iexequities.deep.snap.v1.6.oddlot", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_iex_iexequities_deep_snap_v1_6.fields.official_price = ProtoField.new("Official Price", "iex.iexequities.deep.snap.v1.6.officialprice", ftypes.DOUBLE, nil, nil, nil, "Official opening or closing price, as specified")
omi_iex_iexequities_deep_snap_v1_6.fields.operational_halt_status = ProtoField.new("Operational Halt Status", "iex.iexequities.deep.snap.v1.6.operationalhaltstatus", ftypes.STRING, nil, nil, nil, "Operational halt status identifier")
omi_iex_iexequities_deep_snap_v1_6.fields.paired_shares = ProtoField.new("Paired Shares", "iex.iexequities.deep.snap.v1.6.pairedshares", ftypes.UINT32, nil, nil, nil, "Number of shares paired at the Reference Price using orders on the Auction Book")
omi_iex_iexequities_deep_snap_v1_6.fields.payload_length = ProtoField.new("Payload Length", "iex.iexequities.deep.snap.v1.6.payloadlength", ftypes.UINT16, nil, nil, nil, "Byte length of the payload")
omi_iex_iexequities_deep_snap_v1_6.fields.price = ProtoField.new("Price", "iex.iexequities.deep.snap.v1.6.price", ftypes.DOUBLE, nil, nil, nil, "Price level to add/update in the IEX Order Book")
omi_iex_iexequities_deep_snap_v1_6.fields.price_type = ProtoField.new("Price Type", "iex.iexequities.deep.snap.v1.6.pricetype", ftypes.STRING, nil, nil, nil, "Price type identifier")
omi_iex_iexequities_deep_snap_v1_6.fields.reason = ProtoField.new("Reason", "iex.iexequities.deep.snap.v1.6.reason", ftypes.STRING, nil, nil, nil, "Reason for the trading status change")
omi_iex_iexequities_deep_snap_v1_6.fields.reference_price = ProtoField.new("Reference Price", "iex.iexequities.deep.snap.v1.6.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Clearing price at or within the Reference Price Range using orders on the Auction Book")
omi_iex_iexequities_deep_snap_v1_6.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "iex.iexequities.deep.snap.v1.6.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Reason the Snapshot Request was rejected")
omi_iex_iexequities_deep_snap_v1_6.fields.reserved = ProtoField.new("Reserved", "iex.iexequities.deep.snap.v1.6.reserved", ftypes.BYTES, nil, nil, nil, "Reserved byte")
omi_iex_iexequities_deep_snap_v1_6.fields.retail_liquidity_indicator = ProtoField.new("Retail Liquidity Indicator", "iex.iexequities.deep.snap.v1.6.retailliquidityindicator", ftypes.STRING, nil, nil, nil, "Retail Liquidity Indicator identifier")
omi_iex_iexequities_deep_snap_v1_6.fields.round_lot_size = ProtoField.new("Round Lot Size", "iex.iexequities.deep.snap.v1.6.roundlotsize", ftypes.UINT32, nil, nil, nil, "Number of shares that represent a round lot")
omi_iex_iexequities_deep_snap_v1_6.fields.sale_condition_flags = ProtoField.new("Sale Condition Flags", "iex.iexequities.deep.snap.v1.6.saleconditionflags", ftypes.STRING)
omi_iex_iexequities_deep_snap_v1_6.fields.scheduled_auction_time_utc = ProtoField.new("Scheduled Auction Time", "iex.iexequities.deep.snap.v1.6.scheduledauctiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Projected time of the auction match")
omi_iex_iexequities_deep_snap_v1_6.fields.scheduled_auction_time = ProtoField.new("Scheduled Auction Time", "iex.iexequities.deep.snap.v1.6.scheduledauctiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Projected time of the auction match")
omi_iex_iexequities_deep_snap_v1_6.fields.security_directory_flags = ProtoField.new("Security Directory Flags", "iex.iexequities.deep.snap.v1.6.securitydirectoryflags", ftypes.STRING)
omi_iex_iexequities_deep_snap_v1_6.fields.security_event = ProtoField.new("Security Event", "iex.iexequities.deep.snap.v1.6.securityevent", ftypes.STRING, nil, nil, nil, "Security event identifier")
omi_iex_iexequities_deep_snap_v1_6.fields.send_time_utc = ProtoField.new("Send Time", "iex.iexequities.deep.snap.v1.6.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Send time of segment")
omi_iex_iexequities_deep_snap_v1_6.fields.send_time = ProtoField.new("Send Time", "iex.iexequities.deep.snap.v1.6.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Send time of segment")
omi_iex_iexequities_deep_snap_v1_6.fields.session_id = ProtoField.new("Session Id", "iex.iexequities.deep.snap.v1.6.sessionid", ftypes.UINT32, nil, nil, nil, "Session identifier from the Deep feed IexTp header")
omi_iex_iexequities_deep_snap_v1_6.fields.short_sale_price_test_status = ProtoField.new("Short Sale Price Test Status", "iex.iexequities.deep.snap.v1.6.shortsalepriceteststatus", ftypes.UINT8, nil, nil, nil, "Reg. SHO short sale price test restriction status")
omi_iex_iexequities_deep_snap_v1_6.fields.single_price_cross_trade = ProtoField.new("Single Price Cross Trade", "iex.iexequities.deep.snap.v1.6.singlepricecrosstrade", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Trade resulting from a single-price cross")
omi_iex_iexequities_deep_snap_v1_6.fields.size = ProtoField.new("Size", "iex.iexequities.deep.snap.v1.6.size", ftypes.UINT32, nil, nil, nil, "Aggregate quoted size")
omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_length = ProtoField.new("Snapshot Length", "iex.iexequities.deep.snap.v1.6.snapshotlength", ftypes.INT64, nil, nil, nil, "Length in bytes of the complete Snapshot Response including the Snapshot Start message, all Snapshot Data messages, and the Snapshot End message")
omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_sequence_number = ProtoField.new("Snapshot Sequence Number", "iex.iexequities.deep.snap.v1.6.snapshotsequencenumber", ftypes.INT64, nil, nil, nil, "Sequence at which the snapshot was created")
omi_iex_iexequities_deep_snap_v1_6.fields.stream_offset = ProtoField.new("Stream Offset", "iex.iexequities.deep.snap.v1.6.streamoffset", ftypes.INT64, nil, nil, nil, "Byte offset of the data stream")
omi_iex_iexequities_deep_snap_v1_6.fields.symbol = ProtoField.new("Symbol", "iex.iexequities.deep.snap.v1.6.symbol", ftypes.STRING, nil, nil, nil, "Security identifier")
omi_iex_iexequities_deep_snap_v1_6.fields.system_event = ProtoField.new("System Event", "iex.iexequities.deep.snap.v1.6.systemevent", ftypes.STRING, nil, nil, nil, "System event identifier")
omi_iex_iexequities_deep_snap_v1_6.fields.test_security = ProtoField.new("Test Security", "iex.iexequities.deep.snap.v1.6.testsecurity", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Symbol is a test security")
omi_iex_iexequities_deep_snap_v1_6.fields.timestamp_utc = ProtoField.new("Timestamp", "iex.iexequities.deep.snap.v1.6.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time stamp of the system event")
omi_iex_iexequities_deep_snap_v1_6.fields.timestamp = ProtoField.new("Timestamp", "iex.iexequities.deep.snap.v1.6.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time stamp of the system event")
omi_iex_iexequities_deep_snap_v1_6.fields.trade_id = ProtoField.new("Trade Id", "iex.iexequities.deep.snap.v1.6.tradeid", ftypes.INT64, nil, nil, nil, "IEX Generated Identifier. Trade ID is also")
omi_iex_iexequities_deep_snap_v1_6.fields.trade_through_exempt = ProtoField.new("Trade Through Exempt", "iex.iexequities.deep.snap.v1.6.tradethroughexempt", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Trade is not subject to Rule 611")
omi_iex_iexequities_deep_snap_v1_6.fields.trading_status = ProtoField.new("Trading Status", "iex.iexequities.deep.snap.v1.6.tradingstatus", ftypes.STRING, nil, nil, nil, "Trading status identifier")
omi_iex_iexequities_deep_snap_v1_6.fields.unused_3 = ProtoField.new("Unused 3", "iex.iexequities.deep.snap.v1.6.unused3", ftypes.UINT8, nil, base.DEC, 0x07, "Unused")
omi_iex_iexequities_deep_snap_v1_6.fields.unused_5 = ProtoField.new("Unused 5", "iex.iexequities.deep.snap.v1.6.unused5", ftypes.UINT8, nil, base.DEC, 0x1F, "Unused")
omi_iex_iexequities_deep_snap_v1_6.fields.upper_auction_collar = ProtoField.new("Upper Auction Collar", "iex.iexequities.deep.snap.v1.6.upperauctioncollar", ftypes.DOUBLE, nil, nil, nil, "Upper threshold price of the auction collar, if any")
omi_iex_iexequities_deep_snap_v1_6.fields.version = ProtoField.new("Version", "iex.iexequities.deep.snap.v1.6.version", ftypes.UINT8, nil, nil, nil, "Version of transport specification")
omi_iex_iexequities_deep_snap_v1_6.fields.when_issued = ProtoField.new("When Issued", "iex.iexequities.deep.snap.v1.6.whenissued", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Symbol is a when issued security")

-- Iex IexEquities Deep Snap 1.6 Framing
omi_iex_iexequities_deep_snap_v1_6.fields.message = ProtoField.new("Message", "iex.iexequities.deep.snap.v1.6.message", ftypes.STRING, nil, nil, nil, "Snap message")
omi_iex_iexequities_deep_snap_v1_6.fields.message_header = ProtoField.new("Message Header", "iex.iexequities.deep.snap.v1.6.messageheader", ftypes.STRING, nil, nil, nil, "Snap message header")
omi_iex_iexequities_deep_snap_v1_6.fields.packet = ProtoField.new("Packet", "iex.iexequities.deep.snap.v1.6.packet", ftypes.STRING, nil, nil, nil, "Snap Tcp Packet")

-- Iex IexEquities Deep 1.6 Application Messages
omi_iex_iexequities_deep_snap_v1_6.fields.auction_information_message = ProtoField.new("Auction Information Message", "iex.iexequities.deep.snap.v1.6.auctioninformationmessage", ftypes.STRING, nil, nil, nil, "Broadcasts an Auction Information Message every one second between the Lock-in Time and the auction match for Opening and Closing Auctions, and during the Display Only Period for IPO, Halt, and Volatility Auctions.")
omi_iex_iexequities_deep_snap_v1_6.fields.error_response_message = ProtoField.new("Error Response Message", "iex.iexequities.deep.snap.v1.6.errorresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by the Deep Snap server to the client when a Snapshot Request is rejected")
omi_iex_iexequities_deep_snap_v1_6.fields.official_price_message = ProtoField.new("Official Price Message", "iex.iexequities.deep.snap.v1.6.officialpricemessage", ftypes.STRING, nil, nil, nil, "Official Price Messages are sent for each IEX-listed security to indicate the IEX Official Opening Price and IEX Official Closing Price.")
omi_iex_iexequities_deep_snap_v1_6.fields.operational_halt_status_message = ProtoField.new("Operational Halt Status Message", "iex.iexequities.deep.snap.v1.6.operationalhaltstatusmessage", ftypes.STRING, nil, nil, nil, "The Exchange may suspend trading of one or more securities on IEX for operational reasons and indicates such operational halt using the Operational Halt Status Message.")
omi_iex_iexequities_deep_snap_v1_6.fields.price_level_buy_update_message = ProtoField.new("Price Level Buy Update Message", "iex.iexequities.deep.snap.v1.6.pricelevelbuyupdatemessage", ftypes.STRING, nil, nil, nil, "Deep broadcasts a real-time Price Level Update Message each time a displayed price level on IEX is updated during the trading day")
omi_iex_iexequities_deep_snap_v1_6.fields.price_level_sell_update_message = ProtoField.new("Price Level Sell Update Message", "iex.iexequities.deep.snap.v1.6.pricelevelsellupdatemessage", ftypes.STRING, nil, nil, nil, "Deep broadcasts a real-time Price Level Update Message each time a displayed price level on IEX is updated during the trading day")
omi_iex_iexequities_deep_snap_v1_6.fields.retail_liquidity_indicator_message = ProtoField.new("Retail Liquidity Indicator Message", "iex.iexequities.deep.snap.v1.6.retailliquidityindicatormessage", ftypes.STRING, nil, nil, nil, "broadcasts a real-time Retail Liquidity Indicator Message each time there is an update to IEX's eligible retail liquidity interest during the trading day")
omi_iex_iexequities_deep_snap_v1_6.fields.security_directory_message = ProtoField.new("Security Directory Message", "iex.iexequities.deep.snap.v1.6.securitydirectorymessage", ftypes.STRING, nil, nil, nil, "The System Event Message is used to indicate events that apply to the market or the data feed.")
omi_iex_iexequities_deep_snap_v1_6.fields.security_event_message = ProtoField.new("Security Event Message", "iex.iexequities.deep.snap.v1.6.securityeventmessage", ftypes.STRING, nil, nil, nil, "The Security Event Message is used to indicate events that apply to a security")
omi_iex_iexequities_deep_snap_v1_6.fields.short_sale_price_test_status_message = ProtoField.new("Short Sale Price Test Status Message", "iex.iexequities.deep.snap.v1.6.shortsalepriceteststatusmessage", ftypes.STRING, nil, nil, nil, "The Short Sale Price Test Message is used to indicate when a short sale price test restriction is in effect for a security.")
omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_data_message = ProtoField.new("Snapshot Data Message", "iex.iexequities.deep.snap.v1.6.snapshotdatamessage", ftypes.STRING, nil, nil, nil, "Carries one complete Deep feed message wrapped with an IexTp header providing Deep feed sequencing and timing information")
omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_end_message = ProtoField.new("Snapshot End Message", "iex.iexequities.deep.snap.v1.6.snapshotendmessage", ftypes.STRING, nil, nil, nil, "Final message of a Snapshot Response, carries the sequence number at which the snapshot was created")
omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_request_message = ProtoField.new("Snapshot Request Message", "iex.iexequities.deep.snap.v1.6.snapshotrequestmessage", ftypes.STRING, nil, nil, nil, "The Snapshot Request message is sent from the client to the Deep Snap server to authenticate and request a Snapshot Response")
omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_start_message = ProtoField.new("Snapshot Start Message", "iex.iexequities.deep.snap.v1.6.snapshotstartmessage", ftypes.STRING, nil, nil, nil, "First message of a Snapshot Response sent from the Deep Snap server when a Snapshot Request is successful")
omi_iex_iexequities_deep_snap_v1_6.fields.system_event_message = ProtoField.new("System Event Message", "iex.iexequities.deep.snap.v1.6.systemeventmessage", ftypes.STRING, nil, nil, nil, "The System Event Message is used to indicate events that apply to the market or the data feed.")
omi_iex_iexequities_deep_snap_v1_6.fields.trade_break_message = ProtoField.new("Trade Break Message", "iex.iexequities.deep.snap.v1.6.tradebreakmessage", ftypes.STRING, nil, nil, nil, "Trade Break Messages are sent when an execution on IEX is broken on that same trading day")
omi_iex_iexequities_deep_snap_v1_6.fields.trade_report_message = ProtoField.new("Trade Report Message", "iex.iexequities.deep.snap.v1.6.tradereportmessage", ftypes.STRING, nil, nil, nil, "Trade Report Messages are sent when an order on the IEX Order Book is executed in whole or in part")
omi_iex_iexequities_deep_snap_v1_6.fields.trading_status_message = ProtoField.new("Trading Status Message", "iex.iexequities.deep.snap.v1.6.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status Message is used to indicate the current trading status of a security.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_iex_iexequities_deep_snap_v1_6.experts.undecoded = ProtoExpert.new("iex.iexequities.deep.snap.v1.6.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_iex_iexequities_deep_snap_v1_6.experts.trailing_bytes = ProtoExpert.new("iex.iexequities.deep.snap.v1.6.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_iex_iexequities_deep_snap_v1_6.experts.message_length_too_small = ProtoExpert.new("iex.iexequities.deep.snap.v1.6.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Iex IexEquities Deep Snap 1.6 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
iex_iexequities_deep_snap_v1_6.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Iex IexEquities Deep Snap 1.6 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false

-- Register Iex IexEquities Deep Snap 1.6 Show Options
omi_iex_iexequities_deep_snap_v1_6.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_iex_iexequities_deep_snap_v1_6.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_iex_iexequities_deep_snap_v1_6.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_iex_iexequities_deep_snap_v1_6.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_iex_iexequities_deep_snap_v1_6.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_iex_iexequities_deep_snap_v1_6.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_iex_iexequities_deep_snap_v1_6.prefs.show_application_messages then
    show.application_messages = omi_iex_iexequities_deep_snap_v1_6.prefs.show_application_messages
  end
  if show.headers ~= omi_iex_iexequities_deep_snap_v1_6.prefs.show_headers then
    show.headers = omi_iex_iexequities_deep_snap_v1_6.prefs.show_headers
  end
  if show.padding ~= omi_iex_iexequities_deep_snap_v1_6.prefs.show_padding then
    show.padding = omi_iex_iexequities_deep_snap_v1_6.prefs.show_padding
  end
  if show.structs ~= omi_iex_iexequities_deep_snap_v1_6.prefs.show_structs then
    show.structs = omi_iex_iexequities_deep_snap_v1_6.prefs.show_structs
  end
  if iex_iexequities_deep_snap_v1_6.timestamp_format ~= omi_iex_iexequities_deep_snap_v1_6.prefs.timestamp_format then
    iex_iexequities_deep_snap_v1_6.timestamp_format = omi_iex_iexequities_deep_snap_v1_6.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Iex IexEquities Deep Snap 1.6 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Adjusted Poc Price: Corporate action adjusted previous official closing price

iex_iexequities_deep_snap_v1_6.adjusted_poc_price = {}

-- Size: Adjusted Poc Price
iex_iexequities_deep_snap_v1_6.adjusted_poc_price.size = 8

-- Parse: Adjusted Poc Price
iex_iexequities_deep_snap_v1_6.adjusted_poc_price.parse = TvbRange.le_int64

-- Display: Adjusted Poc Price
iex_iexequities_deep_snap_v1_6.adjusted_poc_price.display = function(value)
  return "Adjusted Poc Price: "..value
end

-- Translate: Adjusted Poc Price
iex_iexequities_deep_snap_v1_6.adjusted_poc_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Adjusted Poc Price
iex_iexequities_deep_snap_v1_6.adjusted_poc_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.adjusted_poc_price.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deep_snap_v1_6.adjusted_poc_price.parse(range)
  local value = iex_iexequities_deep_snap_v1_6.adjusted_poc_price.translate(raw)
  local display = iex_iexequities_deep_snap_v1_6.adjusted_poc_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.adjusted_poc_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Book Clearing Price: Clearing price using orders on the Auction Book

iex_iexequities_deep_snap_v1_6.auction_book_clearing_price = {}

-- Size: Auction Book Clearing Price
iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.size = 8

-- Parse: Auction Book Clearing Price
iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.parse = TvbRange.le_int64

-- Display: Auction Book Clearing Price
iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.display = function(value)
  return "Auction Book Clearing Price: "..value
end

-- Translate: Auction Book Clearing Price
iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auction Book Clearing Price
iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.parse(range)
  local value = iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.translate(raw)
  local display = iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.auction_book_clearing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Auction type identifier

iex_iexequities_deep_snap_v1_6.auction_type = {}

-- Size: Auction Type
iex_iexequities_deep_snap_v1_6.auction_type.size = 1

-- Parse: Auction Type
iex_iexequities_deep_snap_v1_6.auction_type.parse = TvbRange.string

-- Display: Auction Type
iex_iexequities_deep_snap_v1_6.auction_type.labels = {
  ["O"] = "Auction Type: Opening Auction (O)",
  ["C"] = "Auction Type: Closing Auction (C)",
  ["I"] = "Auction Type: Ipo Auction (I)",
  ["H"] = "Auction Type: Halt Auction (H)",
  ["V"] = "Auction Type: Volatility Auction (V)",
}

iex_iexequities_deep_snap_v1_6.auction_type.display = function(value)
  return iex_iexequities_deep_snap_v1_6.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
iex_iexequities_deep_snap_v1_6.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.auction_type.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.auction_type.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Authentication Token: Token supplied by Iex Market Ops, left justified and space padded on the
-- right

iex_iexequities_deep_snap_v1_6.authentication_token = {}

-- Size: Authentication Token
iex_iexequities_deep_snap_v1_6.authentication_token.size = 40

-- Display: Authentication Token
iex_iexequities_deep_snap_v1_6.authentication_token.display = function(value)
  return "Authentication Token: "..value
end

-- Dissect: Authentication Token
iex_iexequities_deep_snap_v1_6.authentication_token.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.authentication_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = iex_iexequities_deep_snap_v1_6.authentication_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.authentication_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Id: Channel identifier from the Deep feed IexTp header

iex_iexequities_deep_snap_v1_6.channel_id = {}

-- Size: Channel Id
iex_iexequities_deep_snap_v1_6.channel_id.size = 4

-- Parse: Channel Id
iex_iexequities_deep_snap_v1_6.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
iex_iexequities_deep_snap_v1_6.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
iex_iexequities_deep_snap_v1_6.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.channel_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.channel_id.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Reference Price: Reference priced used for the auction collar, if any

iex_iexequities_deep_snap_v1_6.collar_reference_price = {}

-- Size: Collar Reference Price
iex_iexequities_deep_snap_v1_6.collar_reference_price.size = 8

-- Parse: Collar Reference Price
iex_iexequities_deep_snap_v1_6.collar_reference_price.parse = TvbRange.le_int64

-- Display: Collar Reference Price
iex_iexequities_deep_snap_v1_6.collar_reference_price.display = function(value)
  return "Collar Reference Price: "..value
end

-- Translate: Collar Reference Price
iex_iexequities_deep_snap_v1_6.collar_reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Collar Reference Price
iex_iexequities_deep_snap_v1_6.collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.collar_reference_price.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deep_snap_v1_6.collar_reference_price.parse(range)
  local value = iex_iexequities_deep_snap_v1_6.collar_reference_price.translate(raw)
  local display = iex_iexequities_deep_snap_v1_6.collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Detail: Detail of the Reg. SHO short sale price test restriction status

iex_iexequities_deep_snap_v1_6.detail = {}

-- Size: Detail
iex_iexequities_deep_snap_v1_6.detail.size = 1

-- Parse: Detail
iex_iexequities_deep_snap_v1_6.detail.parse = TvbRange.string

-- Display: Detail
iex_iexequities_deep_snap_v1_6.detail.display = function(value)
  if value == " " then
    return "Detail: No Price Test In Place (<whitespace>)"
  end
  if value == "A" then
    return "Detail: Short Sale Price Test Restriction In Effect Due To An Intraday Price Drop In The Security (A)"
  end
  if value == "C" then
    return "Detail: Short Sale Price Test Restriction Remains In Effect From Prior Day (C)"
  end
  if value == "D" then
    return "Detail: Short Sale Price Test Restriction Deactivated (D)"
  end
  if value == "N" then
    return "Detail: Not Available (N)"
  end

  return "Detail: Unknown("..value..")"
end

-- Dissect: Detail
iex_iexequities_deep_snap_v1_6.detail.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.detail.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.detail.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.detail.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.detail, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Flags: Identifies event processing by the System

iex_iexequities_deep_snap_v1_6.event_flags = {}

-- Size: Event Flags
iex_iexequities_deep_snap_v1_6.event_flags.size = 1

-- Parse: Event Flags
iex_iexequities_deep_snap_v1_6.event_flags.parse = TvbRange.uint

-- Display: Event Flags
iex_iexequities_deep_snap_v1_6.event_flags.labels = {
  [0] = "Event Flags: Order Book Is Processing An Event (0)",
  [1] = "Event Flags: Event Processing Complete (1)",
}

iex_iexequities_deep_snap_v1_6.event_flags.display = function(value)
  return iex_iexequities_deep_snap_v1_6.event_flags.labels[value] or "Event Flags: Unknown("..value..")"
end

-- Dissect: Event Flags
iex_iexequities_deep_snap_v1_6.event_flags.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.event_flags.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.event_flags.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.event_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.event_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Extension Number: Number of extensions an auction received

iex_iexequities_deep_snap_v1_6.extension_number = {}

-- Size: Extension Number
iex_iexequities_deep_snap_v1_6.extension_number.size = 1

-- Parse: Extension Number
iex_iexequities_deep_snap_v1_6.extension_number.parse = TvbRange.string

-- Display: Extension Number
iex_iexequities_deep_snap_v1_6.extension_number.display = function(value)
  return "Extension Number: "..value
end

-- Dissect: Extension Number
iex_iexequities_deep_snap_v1_6.extension_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.extension_number.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.extension_number.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.extension_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.extension_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Message Sequence Number: Sequence of the first message in the segment

iex_iexequities_deep_snap_v1_6.first_message_sequence_number = {}

-- Size: First Message Sequence Number
iex_iexequities_deep_snap_v1_6.first_message_sequence_number.size = 8

-- Parse: First Message Sequence Number
iex_iexequities_deep_snap_v1_6.first_message_sequence_number.parse = TvbRange.le_int64

-- Display: First Message Sequence Number
iex_iexequities_deep_snap_v1_6.first_message_sequence_number.display = function(value)
  return "First Message Sequence Number: "..value
end

-- Dissect: First Message Sequence Number
iex_iexequities_deep_snap_v1_6.first_message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.first_message_sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.first_message_sequence_number.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.first_message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.first_message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iex Tp Message Block Length: Length in bytes of the IexTp message block that follows this field:
-- the IexTp Message Length field and the message

iex_iexequities_deep_snap_v1_6.iex_tp_message_block_length = {}

-- Size: Iex Tp Message Block Length
iex_iexequities_deep_snap_v1_6.iex_tp_message_block_length.size = 2

-- Parse: Iex Tp Message Block Length
iex_iexequities_deep_snap_v1_6.iex_tp_message_block_length.parse = TvbRange.le_uint

-- Display: Iex Tp Message Block Length
iex_iexequities_deep_snap_v1_6.iex_tp_message_block_length.display = function(value)
  return "Iex Tp Message Block Length: "..value
end

-- Dissect: Iex Tp Message Block Length
iex_iexequities_deep_snap_v1_6.iex_tp_message_block_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.iex_tp_message_block_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.iex_tp_message_block_length.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.iex_tp_message_block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.iex_tp_message_block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iex Tp Message Length: Length of the wrapped Deep message in bytes not including this field

iex_iexequities_deep_snap_v1_6.iex_tp_message_length = {}

-- Size: Iex Tp Message Length
iex_iexequities_deep_snap_v1_6.iex_tp_message_length.size = 2

-- Parse: Iex Tp Message Length
iex_iexequities_deep_snap_v1_6.iex_tp_message_length.parse = TvbRange.le_uint

-- Display: Iex Tp Message Length
iex_iexequities_deep_snap_v1_6.iex_tp_message_length.display = function(value)
  return "Iex Tp Message Length: "..value
end

-- Dissect: Iex Tp Message Length
iex_iexequities_deep_snap_v1_6.iex_tp_message_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.iex_tp_message_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.iex_tp_message_length.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.iex_tp_message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.iex_tp_message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iex Tp Message Type: Code identifying the wrapped Deep message type

iex_iexequities_deep_snap_v1_6.iex_tp_message_type = {}

-- Size: Iex Tp Message Type
iex_iexequities_deep_snap_v1_6.iex_tp_message_type.size = 1

-- Parse: Iex Tp Message Type
iex_iexequities_deep_snap_v1_6.iex_tp_message_type.parse = TvbRange.string

-- Display: Iex Tp Message Type
iex_iexequities_deep_snap_v1_6.iex_tp_message_type.labels = {
  ["S"] = "Iex Tp Message Type: System Event Message (S)",
  ["D"] = "Iex Tp Message Type: Security Directory Message (D)",
  ["H"] = "Iex Tp Message Type: Trading Status Message (H)",
  ["I"] = "Iex Tp Message Type: Retail Liquidity Indicator Message (I)",
  ["O"] = "Iex Tp Message Type: Operational Halt Status Message (O)",
  ["P"] = "Iex Tp Message Type: Short Sale Price Test Status Message (P)",
  ["E"] = "Iex Tp Message Type: Security Event Message (E)",
  ["8"] = "Iex Tp Message Type: Price Level Buy Update Message (8)",
  ["5"] = "Iex Tp Message Type: Price Level Sell Update Message (5)",
  ["T"] = "Iex Tp Message Type: Trade Report Message (T)",
  ["X"] = "Iex Tp Message Type: Official Price Message (X)",
  ["B"] = "Iex Tp Message Type: Trade Break Message (B)",
  ["A"] = "Iex Tp Message Type: Auction Information Message (A)",
}

iex_iexequities_deep_snap_v1_6.iex_tp_message_type.display = function(value)
  return iex_iexequities_deep_snap_v1_6.iex_tp_message_type.labels[value] or "Iex Tp Message Type: Unknown("..value..")"
end

-- Dissect: Iex Tp Message Type
iex_iexequities_deep_snap_v1_6.iex_tp_message_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.iex_tp_message_type.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.iex_tp_message_type.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.iex_tp_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.iex_tp_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Shares: Number of unpaired shares at the Reference Price using orders on the Auction
-- Book

iex_iexequities_deep_snap_v1_6.imbalance_shares = {}

-- Size: Imbalance Shares
iex_iexequities_deep_snap_v1_6.imbalance_shares.size = 4

-- Parse: Imbalance Shares
iex_iexequities_deep_snap_v1_6.imbalance_shares.parse = TvbRange.le_uint

-- Display: Imbalance Shares
iex_iexequities_deep_snap_v1_6.imbalance_shares.display = function(value)
  return "Imbalance Shares: "..value
end

-- Dissect: Imbalance Shares
iex_iexequities_deep_snap_v1_6.imbalance_shares.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.imbalance_shares.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.imbalance_shares.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.imbalance_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.imbalance_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Side: Side of the unpaired shares at the Reference Price using orders on the Auction
-- Book

iex_iexequities_deep_snap_v1_6.imbalance_side = {}

-- Size: Imbalance Side
iex_iexequities_deep_snap_v1_6.imbalance_side.size = 1

-- Parse: Imbalance Side
iex_iexequities_deep_snap_v1_6.imbalance_side.parse = TvbRange.string

-- Display: Imbalance Side
iex_iexequities_deep_snap_v1_6.imbalance_side.labels = {
  ["B"] = "Imbalance Side: Buy (B)",
  ["S"] = "Imbalance Side: Sell (S)",
  ["N"] = "Imbalance Side: None (N)",
}

iex_iexequities_deep_snap_v1_6.imbalance_side.display = function(value)
  return iex_iexequities_deep_snap_v1_6.imbalance_side.labels[value] or "Imbalance Side: Unknown("..value..")"
end

-- Dissect: Imbalance Side
iex_iexequities_deep_snap_v1_6.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.imbalance_side.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.imbalance_side.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Clearing Price: Clearing price using Eligible Auction Orders

iex_iexequities_deep_snap_v1_6.indicative_clearing_price = {}

-- Size: Indicative Clearing Price
iex_iexequities_deep_snap_v1_6.indicative_clearing_price.size = 8

-- Parse: Indicative Clearing Price
iex_iexequities_deep_snap_v1_6.indicative_clearing_price.parse = TvbRange.le_int64

-- Display: Indicative Clearing Price
iex_iexequities_deep_snap_v1_6.indicative_clearing_price.display = function(value)
  return "Indicative Clearing Price: "..value
end

-- Translate: Indicative Clearing Price
iex_iexequities_deep_snap_v1_6.indicative_clearing_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Clearing Price
iex_iexequities_deep_snap_v1_6.indicative_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.indicative_clearing_price.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deep_snap_v1_6.indicative_clearing_price.parse(range)
  local value = iex_iexequities_deep_snap_v1_6.indicative_clearing_price.translate(raw)
  local display = iex_iexequities_deep_snap_v1_6.indicative_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.indicative_clearing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Auction Collar: Lower threshold price of the auction collar, if any

iex_iexequities_deep_snap_v1_6.lower_auction_collar = {}

-- Size: Lower Auction Collar
iex_iexequities_deep_snap_v1_6.lower_auction_collar.size = 8

-- Parse: Lower Auction Collar
iex_iexequities_deep_snap_v1_6.lower_auction_collar.parse = TvbRange.le_int64

-- Display: Lower Auction Collar
iex_iexequities_deep_snap_v1_6.lower_auction_collar.display = function(value)
  return "Lower Auction Collar: "..value
end

-- Translate: Lower Auction Collar
iex_iexequities_deep_snap_v1_6.lower_auction_collar.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Lower Auction Collar
iex_iexequities_deep_snap_v1_6.lower_auction_collar.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.lower_auction_collar.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deep_snap_v1_6.lower_auction_collar.parse(range)
  local value = iex_iexequities_deep_snap_v1_6.lower_auction_collar.translate(raw)
  local display = iex_iexequities_deep_snap_v1_6.lower_auction_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.lower_auction_collar, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Tier: Indicates which Limit Up-Limit Down price band calculation parameter is to be used

iex_iexequities_deep_snap_v1_6.luld_tier = {}

-- Size: Luld Tier
iex_iexequities_deep_snap_v1_6.luld_tier.size = 1

-- Parse: Luld Tier
iex_iexequities_deep_snap_v1_6.luld_tier.parse = TvbRange.uint

-- Display: Luld Tier
iex_iexequities_deep_snap_v1_6.luld_tier.labels = {
  [0] = "Luld Tier: Not Applicable (0)",
  [1] = "Luld Tier: Tier 1 Nms Stock (1)",
  [2] = "Luld Tier: Tier 2 Nms Stock (2)",
}

iex_iexequities_deep_snap_v1_6.luld_tier.display = function(value)
  return iex_iexequities_deep_snap_v1_6.luld_tier.labels[value] or "Luld Tier: Unknown("..value..")"
end

-- Dissect: Luld Tier
iex_iexequities_deep_snap_v1_6.luld_tier.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.luld_tier.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.luld_tier.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.luld_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.luld_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages in the payload

iex_iexequities_deep_snap_v1_6.message_count = {}

-- Size: Message Count
iex_iexequities_deep_snap_v1_6.message_count.size = 2

-- Parse: Message Count
iex_iexequities_deep_snap_v1_6.message_count.parse = TvbRange.le_uint

-- Display: Message Count
iex_iexequities_deep_snap_v1_6.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
iex_iexequities_deep_snap_v1_6.message_count.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.message_count.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.message_count.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of message in bytes not including this field

iex_iexequities_deep_snap_v1_6.message_length = {}

-- Size: Message Length
iex_iexequities_deep_snap_v1_6.message_length.size = 2

-- Parse: Message Length
iex_iexequities_deep_snap_v1_6.message_length.parse = TvbRange.le_uint

-- Display: Message Length
iex_iexequities_deep_snap_v1_6.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
iex_iexequities_deep_snap_v1_6.message_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.message_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.message_length.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Protocol Id: Unique identifier of the higher layer protocol

iex_iexequities_deep_snap_v1_6.message_protocol_id = {}

-- Size: Message Protocol Id
iex_iexequities_deep_snap_v1_6.message_protocol_id.size = 2

-- Parse: Message Protocol Id
iex_iexequities_deep_snap_v1_6.message_protocol_id.parse = TvbRange.le_uint

-- Display: Message Protocol Id
iex_iexequities_deep_snap_v1_6.message_protocol_id.display = function(value)
  return "Message Protocol Id: "..value
end

-- Dissect: Message Protocol Id
iex_iexequities_deep_snap_v1_6.message_protocol_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.message_protocol_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.message_protocol_id.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.message_protocol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.message_protocol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

iex_iexequities_deep_snap_v1_6.message_type = {}

-- Size: Message Type
iex_iexequities_deep_snap_v1_6.message_type.size = 1

-- Parse: Message Type
iex_iexequities_deep_snap_v1_6.message_type.parse = TvbRange.string

-- Display: Message Type
iex_iexequities_deep_snap_v1_6.message_type.labels = {
  ["r"] = "Message Type: Snapshot Request Message (r)",
  ["e"] = "Message Type: Error Response Message (e)",
  ["s"] = "Message Type: Snapshot Start Message (s)",
  ["d"] = "Message Type: Snapshot Data Message (d)",
  ["x"] = "Message Type: Snapshot End Message (x)",
}

iex_iexequities_deep_snap_v1_6.message_type.display = function(value)
  return iex_iexequities_deep_snap_v1_6.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
iex_iexequities_deep_snap_v1_6.message_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.message_type.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.message_type.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Sequence Number: Minimum sequence number useable by the client, zero returns the latest
-- snapshot available

iex_iexequities_deep_snap_v1_6.minimum_sequence_number = {}

-- Size: Minimum Sequence Number
iex_iexequities_deep_snap_v1_6.minimum_sequence_number.size = 8

-- Parse: Minimum Sequence Number
iex_iexequities_deep_snap_v1_6.minimum_sequence_number.parse = TvbRange.le_int64

-- Display: Minimum Sequence Number
iex_iexequities_deep_snap_v1_6.minimum_sequence_number.display = function(value)
  return "Minimum Sequence Number: "..value
end

-- Dissect: Minimum Sequence Number
iex_iexequities_deep_snap_v1_6.minimum_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.minimum_sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.minimum_sequence_number.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.minimum_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.minimum_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Official Price: Official opening or closing price, as specified

iex_iexequities_deep_snap_v1_6.official_price = {}

-- Size: Official Price
iex_iexequities_deep_snap_v1_6.official_price.size = 8

-- Parse: Official Price
iex_iexequities_deep_snap_v1_6.official_price.parse = TvbRange.le_int64

-- Display: Official Price
iex_iexequities_deep_snap_v1_6.official_price.display = function(value)
  return "Official Price: "..value
end

-- Translate: Official Price
iex_iexequities_deep_snap_v1_6.official_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Official Price
iex_iexequities_deep_snap_v1_6.official_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.official_price.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deep_snap_v1_6.official_price.parse(range)
  local value = iex_iexequities_deep_snap_v1_6.official_price.translate(raw)
  local display = iex_iexequities_deep_snap_v1_6.official_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.official_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Operational Halt Status: Operational halt status identifier

iex_iexequities_deep_snap_v1_6.operational_halt_status = {}

-- Size: Operational Halt Status
iex_iexequities_deep_snap_v1_6.operational_halt_status.size = 1

-- Parse: Operational Halt Status
iex_iexequities_deep_snap_v1_6.operational_halt_status.parse = TvbRange.string

-- Display: Operational Halt Status
iex_iexequities_deep_snap_v1_6.operational_halt_status.labels = {
  ["O"] = "Operational Halt Status: Iex Specific Operational Trading Halt (O)",
  ["N"] = "Operational Halt Status: Not Operationally Halted On Iex (N)",
}

iex_iexequities_deep_snap_v1_6.operational_halt_status.display = function(value)
  return iex_iexequities_deep_snap_v1_6.operational_halt_status.labels[value] or "Operational Halt Status: Unknown("..value..")"
end

-- Dissect: Operational Halt Status
iex_iexequities_deep_snap_v1_6.operational_halt_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.operational_halt_status.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.operational_halt_status.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.operational_halt_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.operational_halt_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Shares: Number of shares paired at the Reference Price using orders on the Auction Book

iex_iexequities_deep_snap_v1_6.paired_shares = {}

-- Size: Paired Shares
iex_iexequities_deep_snap_v1_6.paired_shares.size = 4

-- Parse: Paired Shares
iex_iexequities_deep_snap_v1_6.paired_shares.parse = TvbRange.le_uint

-- Display: Paired Shares
iex_iexequities_deep_snap_v1_6.paired_shares.display = function(value)
  return "Paired Shares: "..value
end

-- Dissect: Paired Shares
iex_iexequities_deep_snap_v1_6.paired_shares.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.paired_shares.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.paired_shares.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.paired_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.paired_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Payload Length: Byte length of the payload

iex_iexequities_deep_snap_v1_6.payload_length = {}

-- Size: Payload Length
iex_iexequities_deep_snap_v1_6.payload_length.size = 2

-- Parse: Payload Length
iex_iexequities_deep_snap_v1_6.payload_length.parse = TvbRange.le_uint

-- Display: Payload Length
iex_iexequities_deep_snap_v1_6.payload_length.display = function(value)
  return "Payload Length: "..value
end

-- Dissect: Payload Length
iex_iexequities_deep_snap_v1_6.payload_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.payload_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.payload_length.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.payload_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.payload_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price level to add/update in the IEX Order Book

iex_iexequities_deep_snap_v1_6.price = {}

-- Size: Price
iex_iexequities_deep_snap_v1_6.price.size = 8

-- Parse: Price
iex_iexequities_deep_snap_v1_6.price.parse = TvbRange.le_int64

-- Display: Price
iex_iexequities_deep_snap_v1_6.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
iex_iexequities_deep_snap_v1_6.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
iex_iexequities_deep_snap_v1_6.price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.price.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deep_snap_v1_6.price.parse(range)
  local value = iex_iexequities_deep_snap_v1_6.price.translate(raw)
  local display = iex_iexequities_deep_snap_v1_6.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Type: Price type identifier

iex_iexequities_deep_snap_v1_6.price_type = {}

-- Size: Price Type
iex_iexequities_deep_snap_v1_6.price_type.size = 1

-- Parse: Price Type
iex_iexequities_deep_snap_v1_6.price_type.parse = TvbRange.string

-- Display: Price Type
iex_iexequities_deep_snap_v1_6.price_type.labels = {
  ["Q"] = "Price Type: Iex Official Opening Price (Q)",
  ["M"] = "Price Type: Iex Official Closing Price (M)",
}

iex_iexequities_deep_snap_v1_6.price_type.display = function(value)
  return iex_iexequities_deep_snap_v1_6.price_type.labels[value] or "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
iex_iexequities_deep_snap_v1_6.price_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.price_type.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.price_type.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reason for the trading status change

iex_iexequities_deep_snap_v1_6.reason = {}

-- Size: Reason
iex_iexequities_deep_snap_v1_6.reason.size = 4

-- Display: Reason
iex_iexequities_deep_snap_v1_6.reason.display = function(value)
  return "Reason: "..value
end

-- Dissect: Reason
iex_iexequities_deep_snap_v1_6.reason.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = iex_iexequities_deep_snap_v1_6.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Clearing price at or within the Reference Price Range using orders on the
-- Auction Book

iex_iexequities_deep_snap_v1_6.reference_price = {}

-- Size: Reference Price
iex_iexequities_deep_snap_v1_6.reference_price.size = 8

-- Parse: Reference Price
iex_iexequities_deep_snap_v1_6.reference_price.parse = TvbRange.le_int64

-- Display: Reference Price
iex_iexequities_deep_snap_v1_6.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
iex_iexequities_deep_snap_v1_6.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
iex_iexequities_deep_snap_v1_6.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.reference_price.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deep_snap_v1_6.reference_price.parse(range)
  local value = iex_iexequities_deep_snap_v1_6.reference_price.translate(raw)
  local display = iex_iexequities_deep_snap_v1_6.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Reason the Snapshot Request was rejected

iex_iexequities_deep_snap_v1_6.reject_reason_code = {}

-- Size: Reject Reason Code
iex_iexequities_deep_snap_v1_6.reject_reason_code.size = 1

-- Parse: Reject Reason Code
iex_iexequities_deep_snap_v1_6.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
iex_iexequities_deep_snap_v1_6.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Authentication Failure (A)",
  ["C"] = "Reject Reason Code: Incorrect Channel Id (C)",
  ["E"] = "Reject Reason Code: Snapshot Request Already Active (E)",
  ["Q"] = "Reject Reason Code: Quota Exceeded (Q)",
  ["R"] = "Reject Reason Code: Snapshot Not Yet Available (R)",
  ["S"] = "Reject Reason Code: Incorrect Session Id (S)",
  ["U"] = "Reject Reason Code: Unknown Message (U)",
}

iex_iexequities_deep_snap_v1_6.reject_reason_code.display = function(value)
  return iex_iexequities_deep_snap_v1_6.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
iex_iexequities_deep_snap_v1_6.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.reject_reason_code.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.reject_reason_code.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Reserved byte

iex_iexequities_deep_snap_v1_6.reserved = {}

-- Size: Reserved
iex_iexequities_deep_snap_v1_6.reserved.size = 1

-- Parse: Reserved
iex_iexequities_deep_snap_v1_6.reserved.parse = TvbRange.bytes

-- Display: Reserved
iex_iexequities_deep_snap_v1_6.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
iex_iexequities_deep_snap_v1_6.reserved.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.reserved.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.reserved.parse(range):tohex(false, " ")
  local display = iex_iexequities_deep_snap_v1_6.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Liquidity Indicator: Retail Liquidity Indicator identifier

iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator = {}

-- Size: Retail Liquidity Indicator
iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator.size = 1

-- Parse: Retail Liquidity Indicator
iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator.parse = TvbRange.string

-- Display: Retail Liquidity Indicator
iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator.display = function(value)
  if value == " " then
    return "Retail Liquidity Indicator: Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Retail Liquidity Indicator: Buy Interest (A)"
  end
  if value == "B" then
    return "Retail Liquidity Indicator: Sell Interest (B)"
  end
  if value == "C" then
    return "Retail Liquidity Indicator: Buy And Sell Interest (C)"
  end

  return "Retail Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Retail Liquidity Indicator
iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.retail_liquidity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Number of shares that represent a round lot

iex_iexequities_deep_snap_v1_6.round_lot_size = {}

-- Size: Round Lot Size
iex_iexequities_deep_snap_v1_6.round_lot_size.size = 4

-- Parse: Round Lot Size
iex_iexequities_deep_snap_v1_6.round_lot_size.parse = TvbRange.le_uint

-- Display: Round Lot Size
iex_iexequities_deep_snap_v1_6.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
iex_iexequities_deep_snap_v1_6.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.round_lot_size.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.round_lot_size.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scheduled Auction Time: Projected time of the auction match

iex_iexequities_deep_snap_v1_6.scheduled_auction_time = {}

-- Size: Scheduled Auction Time
iex_iexequities_deep_snap_v1_6.scheduled_auction_time.size = 4

-- Parse: Scheduled Auction Time
iex_iexequities_deep_snap_v1_6.scheduled_auction_time.parse = TvbRange.le_uint

-- Dissect: Scheduled Auction Time
iex_iexequities_deep_snap_v1_6.scheduled_auction_time.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.scheduled_auction_time.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.scheduled_auction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexequities_deep_snap_v1_6.fields.scheduled_auction_time
  if iex_iexequities_deep_snap_v1_6.timestamp_format == 3 then field = omi_iex_iexequities_deep_snap_v1_6.fields.scheduled_auction_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Event: Security event identifier

iex_iexequities_deep_snap_v1_6.security_event = {}

-- Size: Security Event
iex_iexequities_deep_snap_v1_6.security_event.size = 1

-- Parse: Security Event
iex_iexequities_deep_snap_v1_6.security_event.parse = TvbRange.string

-- Display: Security Event
iex_iexequities_deep_snap_v1_6.security_event.labels = {
  ["O"] = "Security Event: Opening Process Complete (O)",
  ["C"] = "Security Event: Closing Process Complete (C)",
}

iex_iexequities_deep_snap_v1_6.security_event.display = function(value)
  return iex_iexequities_deep_snap_v1_6.security_event.labels[value] or "Security Event: Unknown("..value..")"
end

-- Dissect: Security Event
iex_iexequities_deep_snap_v1_6.security_event.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.security_event.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.security_event.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.security_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.security_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Time: Send time of segment

iex_iexequities_deep_snap_v1_6.send_time = {}

-- Size: Send Time
iex_iexequities_deep_snap_v1_6.send_time.size = 8

-- Parse: Send Time
iex_iexequities_deep_snap_v1_6.send_time.parse = TvbRange.le_int64

-- Dissect: Send Time
iex_iexequities_deep_snap_v1_6.send_time.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.send_time.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexequities_deep_snap_v1_6.fields.send_time
  if iex_iexequities_deep_snap_v1_6.timestamp_format == 3 then field = omi_iex_iexequities_deep_snap_v1_6.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Session identifier from the Deep feed IexTp header

iex_iexequities_deep_snap_v1_6.session_id = {}

-- Size: Session Id
iex_iexequities_deep_snap_v1_6.session_id.size = 4

-- Parse: Session Id
iex_iexequities_deep_snap_v1_6.session_id.parse = TvbRange.le_uint

-- Display: Session Id
iex_iexequities_deep_snap_v1_6.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
iex_iexequities_deep_snap_v1_6.session_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.session_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.session_id.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Price Test Status: Reg. SHO short sale price test restriction status

iex_iexequities_deep_snap_v1_6.short_sale_price_test_status = {}

-- Size: Short Sale Price Test Status
iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.size = 1

-- Parse: Short Sale Price Test Status
iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.parse = TvbRange.uint

-- Display: Short Sale Price Test Status
iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.labels = {
  [0] = "Short Sale Price Test Status: Not In Effect (0)",
  [1] = "Short Sale Price Test Status: In Effect (1)",
}

iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.display = function(value)
  return iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.labels[value] or "Short Sale Price Test Status: Unknown("..value..")"
end

-- Dissect: Short Sale Price Test Status
iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.short_sale_price_test_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Aggregate quoted size

iex_iexequities_deep_snap_v1_6.size = {}

-- Size: Size
iex_iexequities_deep_snap_v1_6.size.size = 4

-- Parse: Size
iex_iexequities_deep_snap_v1_6.size.parse = TvbRange.le_uint

-- Display: Size
iex_iexequities_deep_snap_v1_6.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
iex_iexequities_deep_snap_v1_6.size.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.size.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.size.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Length: Length in bytes of the complete Snapshot Response including the Snapshot Start
-- message, all Snapshot Data messages, and the Snapshot End message

iex_iexequities_deep_snap_v1_6.snapshot_length = {}

-- Size: Snapshot Length
iex_iexequities_deep_snap_v1_6.snapshot_length.size = 8

-- Parse: Snapshot Length
iex_iexequities_deep_snap_v1_6.snapshot_length.parse = TvbRange.le_int64

-- Display: Snapshot Length
iex_iexequities_deep_snap_v1_6.snapshot_length.display = function(value)
  return "Snapshot Length: "..value
end

-- Dissect: Snapshot Length
iex_iexequities_deep_snap_v1_6.snapshot_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.snapshot_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.snapshot_length.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.snapshot_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Sequence Number: Sequence at which the snapshot was created

iex_iexequities_deep_snap_v1_6.snapshot_sequence_number = {}

-- Size: Snapshot Sequence Number
iex_iexequities_deep_snap_v1_6.snapshot_sequence_number.size = 8

-- Parse: Snapshot Sequence Number
iex_iexequities_deep_snap_v1_6.snapshot_sequence_number.parse = TvbRange.le_int64

-- Display: Snapshot Sequence Number
iex_iexequities_deep_snap_v1_6.snapshot_sequence_number.display = function(value)
  return "Snapshot Sequence Number: "..value
end

-- Dissect: Snapshot Sequence Number
iex_iexequities_deep_snap_v1_6.snapshot_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.snapshot_sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.snapshot_sequence_number.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.snapshot_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stream Offset: Byte offset of the data stream

iex_iexequities_deep_snap_v1_6.stream_offset = {}

-- Size: Stream Offset
iex_iexequities_deep_snap_v1_6.stream_offset.size = 8

-- Parse: Stream Offset
iex_iexequities_deep_snap_v1_6.stream_offset.parse = TvbRange.le_int64

-- Display: Stream Offset
iex_iexequities_deep_snap_v1_6.stream_offset.display = function(value)
  return "Stream Offset: "..value
end

-- Dissect: Stream Offset
iex_iexequities_deep_snap_v1_6.stream_offset.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.stream_offset.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.stream_offset.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.stream_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.stream_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Security identifier

iex_iexequities_deep_snap_v1_6.symbol = {}

-- Size: Symbol
iex_iexequities_deep_snap_v1_6.symbol.size = 8

-- Display: Symbol
iex_iexequities_deep_snap_v1_6.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
iex_iexequities_deep_snap_v1_6.symbol.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = iex_iexequities_deep_snap_v1_6.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Event: System event identifier

iex_iexequities_deep_snap_v1_6.system_event = {}

-- Size: System Event
iex_iexequities_deep_snap_v1_6.system_event.size = 1

-- Parse: System Event
iex_iexequities_deep_snap_v1_6.system_event.parse = TvbRange.string

-- Display: System Event
iex_iexequities_deep_snap_v1_6.system_event.labels = {
  ["O"] = "System Event: Start Of Messages (O)",
  ["S"] = "System Event: Start Of System Hours (S)",
  ["R"] = "System Event: Start Of Regular Market Hours (R)",
  ["M"] = "System Event: End Of Regular Market Hours (M)",
  ["E"] = "System Event: End Of System Hours (E)",
  ["C"] = "System Event: End Of Messages (C)",
}

iex_iexequities_deep_snap_v1_6.system_event.display = function(value)
  return iex_iexequities_deep_snap_v1_6.system_event.labels[value] or "System Event: Unknown("..value..")"
end

-- Dissect: System Event
iex_iexequities_deep_snap_v1_6.system_event.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.system_event.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.system_event.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.system_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.system_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Time stamp of the system event

iex_iexequities_deep_snap_v1_6.timestamp = {}

-- Size: Timestamp
iex_iexequities_deep_snap_v1_6.timestamp.size = 8

-- Parse: Timestamp
iex_iexequities_deep_snap_v1_6.timestamp.parse = TvbRange.le_int64

-- Dissect: Timestamp
iex_iexequities_deep_snap_v1_6.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.timestamp.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexequities_deep_snap_v1_6.fields.timestamp
  if iex_iexequities_deep_snap_v1_6.timestamp_format == 3 then field = omi_iex_iexequities_deep_snap_v1_6.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: IEX Generated Identifier. Trade ID is also

iex_iexequities_deep_snap_v1_6.trade_id = {}

-- Size: Trade Id
iex_iexequities_deep_snap_v1_6.trade_id.size = 8

-- Parse: Trade Id
iex_iexequities_deep_snap_v1_6.trade_id.parse = TvbRange.le_int64

-- Display: Trade Id
iex_iexequities_deep_snap_v1_6.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
iex_iexequities_deep_snap_v1_6.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.trade_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.trade_id.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Trading status identifier

iex_iexequities_deep_snap_v1_6.trading_status = {}

-- Size: Trading Status
iex_iexequities_deep_snap_v1_6.trading_status.size = 1

-- Parse: Trading Status
iex_iexequities_deep_snap_v1_6.trading_status.parse = TvbRange.string

-- Display: Trading Status
iex_iexequities_deep_snap_v1_6.trading_status.labels = {
  ["H"] = "Trading Status: Trading Halted Across All Us Equity Markets (H)",
  ["O"] = "Trading Status: Trading Halt Released Into An Order Acceptance Period On Iex (O)",
  ["P"] = "Trading Status: Trading Paused And Order Acceptance Period On Iex (P)",
  ["T"] = "Trading Status: Trading On Iex (T)",
}

iex_iexequities_deep_snap_v1_6.trading_status.display = function(value)
  return iex_iexequities_deep_snap_v1_6.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
iex_iexequities_deep_snap_v1_6.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.trading_status.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.trading_status.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Auction Collar: Upper threshold price of the auction collar, if any

iex_iexequities_deep_snap_v1_6.upper_auction_collar = {}

-- Size: Upper Auction Collar
iex_iexequities_deep_snap_v1_6.upper_auction_collar.size = 8

-- Parse: Upper Auction Collar
iex_iexequities_deep_snap_v1_6.upper_auction_collar.parse = TvbRange.le_int64

-- Display: Upper Auction Collar
iex_iexequities_deep_snap_v1_6.upper_auction_collar.display = function(value)
  return "Upper Auction Collar: "..value
end

-- Translate: Upper Auction Collar
iex_iexequities_deep_snap_v1_6.upper_auction_collar.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Upper Auction Collar
iex_iexequities_deep_snap_v1_6.upper_auction_collar.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.upper_auction_collar.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deep_snap_v1_6.upper_auction_collar.parse(range)
  local value = iex_iexequities_deep_snap_v1_6.upper_auction_collar.translate(raw)
  local display = iex_iexequities_deep_snap_v1_6.upper_auction_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.upper_auction_collar, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Version of transport specification

iex_iexequities_deep_snap_v1_6.version = {}

-- Size: Version
iex_iexequities_deep_snap_v1_6.version.size = 1

-- Parse: Version
iex_iexequities_deep_snap_v1_6.version.parse = TvbRange.uint

-- Display: Version
iex_iexequities_deep_snap_v1_6.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
iex_iexequities_deep_snap_v1_6.version.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deep_snap_v1_6.version.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deep_snap_v1_6.version.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Iex IexEquities Deep Snap 1.6
-----------------------------------------------------------------------

-- ***********************************************************************
-- Snapshot End Message: Final message of a Snapshot Response, carries the sequence number at which
-- the snapshot was created

iex_iexequities_deep_snap_v1_6.snapshot_end_message = {}

-- Size: Snapshot End Message
iex_iexequities_deep_snap_v1_6.snapshot_end_message.size =
  iex_iexequities_deep_snap_v1_6.snapshot_sequence_number.size

-- Display: Snapshot End Message
iex_iexequities_deep_snap_v1_6.snapshot_end_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot End Message
iex_iexequities_deep_snap_v1_6.snapshot_end_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Sequence Number: Long
  index, snapshot_sequence_number = iex_iexequities_deep_snap_v1_6.snapshot_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot End Message
iex_iexequities_deep_snap_v1_6.snapshot_end_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_end_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.snapshot_end_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.snapshot_end_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.snapshot_end_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Information Message: Broadcasts an Auction Information Message every one second between
-- the Lock-in Time and the auction match for Opening and Closing Auctions, and during the Display
-- Only Period for IPO, Halt, and Volatility Auctions.

iex_iexequities_deep_snap_v1_6.auction_information_message = {}

-- Size: Auction Information Message
iex_iexequities_deep_snap_v1_6.auction_information_message.size =
  iex_iexequities_deep_snap_v1_6.auction_type.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size + 
  iex_iexequities_deep_snap_v1_6.paired_shares.size + 
  iex_iexequities_deep_snap_v1_6.reference_price.size + 
  iex_iexequities_deep_snap_v1_6.indicative_clearing_price.size + 
  iex_iexequities_deep_snap_v1_6.imbalance_shares.size + 
  iex_iexequities_deep_snap_v1_6.imbalance_side.size + 
  iex_iexequities_deep_snap_v1_6.extension_number.size + 
  iex_iexequities_deep_snap_v1_6.scheduled_auction_time.size + 
  iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.size + 
  iex_iexequities_deep_snap_v1_6.collar_reference_price.size + 
  iex_iexequities_deep_snap_v1_6.lower_auction_collar.size + 
  iex_iexequities_deep_snap_v1_6.upper_auction_collar.size

-- Display: Auction Information Message
iex_iexequities_deep_snap_v1_6.auction_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Information Message
iex_iexequities_deep_snap_v1_6.auction_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Auction Type: Byte
  index, auction_type = iex_iexequities_deep_snap_v1_6.auction_type.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Paired Shares: Integer
  index, paired_shares = iex_iexequities_deep_snap_v1_6.paired_shares.dissect(buffer, index, packet, parent)

  -- Reference Price: Price
  index, reference_price = iex_iexequities_deep_snap_v1_6.reference_price.dissect(buffer, index, packet, parent)

  -- Indicative Clearing Price: Price
  index, indicative_clearing_price = iex_iexequities_deep_snap_v1_6.indicative_clearing_price.dissect(buffer, index, packet, parent)

  -- Imbalance Shares: Integer
  index, imbalance_shares = iex_iexequities_deep_snap_v1_6.imbalance_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Side: Byte
  index, imbalance_side = iex_iexequities_deep_snap_v1_6.imbalance_side.dissect(buffer, index, packet, parent)

  -- Extension Number: Byte
  index, extension_number = iex_iexequities_deep_snap_v1_6.extension_number.dissect(buffer, index, packet, parent)

  -- Scheduled Auction Time: Event Time
  index, scheduled_auction_time = iex_iexequities_deep_snap_v1_6.scheduled_auction_time.dissect(buffer, index, packet, parent)

  -- Auction Book Clearing Price: Price
  index, auction_book_clearing_price = iex_iexequities_deep_snap_v1_6.auction_book_clearing_price.dissect(buffer, index, packet, parent)

  -- Collar Reference Price: Price
  index, collar_reference_price = iex_iexequities_deep_snap_v1_6.collar_reference_price.dissect(buffer, index, packet, parent)

  -- Lower Auction Collar: Price
  index, lower_auction_collar = iex_iexequities_deep_snap_v1_6.lower_auction_collar.dissect(buffer, index, packet, parent)

  -- Upper Auction Collar: Price
  index, upper_auction_collar = iex_iexequities_deep_snap_v1_6.upper_auction_collar.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Information Message
iex_iexequities_deep_snap_v1_6.auction_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.auction_information_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.auction_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.auction_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.auction_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sale Condition Flags

iex_iexequities_deep_snap_v1_6.sale_condition_flags = {}

-- Size: Sale Condition Flags
iex_iexequities_deep_snap_v1_6.sale_condition_flags.size = 1

-- Parse: Sale Condition Flags
iex_iexequities_deep_snap_v1_6.sale_condition_flags.parse = TvbRange.le_uint

-- Display: Sale Condition Flags
iex_iexequities_deep_snap_v1_6.sale_condition_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Single Price Cross Trade flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Single Price Cross Trade"
  end
  -- Is Trade Through Exempt flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Trade Through Exempt"
  end
  -- Is Odd Lot flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Odd Lot"
  end
  -- Is Extended Hours flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Extended Hours"
  end
  -- Is Intermarket Sweep flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Intermarket Sweep"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Sale Condition Flags
iex_iexequities_deep_snap_v1_6.sale_condition_flags.bits = function(range, value, packet, parent)

  -- Unused 3: 3 Bit
  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.unused_3, range, value)

  -- Single Price Cross Trade: 1 Bit
  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.single_price_cross_trade, range, value)

  -- Trade Through Exempt: 1 Bit
  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.trade_through_exempt, range, value)

  -- Odd Lot: 1 Bit
  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.odd_lot, range, value)

  -- Extended Hours: 1 Bit
  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.extended_hours, range, value)

  -- Intermarket Sweep: 1 Bit
  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.intermarket_sweep, range, value)
end

-- Dissect: Sale Condition Flags
iex_iexequities_deep_snap_v1_6.sale_condition_flags.dissect = function(buffer, offset, packet, parent)
  local size = iex_iexequities_deep_snap_v1_6.sale_condition_flags.size
  local range = buffer(offset, size)
  local value = iex_iexequities_deep_snap_v1_6.sale_condition_flags.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.sale_condition_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.sale_condition_flags, range, display)

  if show.structs then
    iex_iexequities_deep_snap_v1_6.sale_condition_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Break Message: Trade Break Messages are sent when an execution on IEX is broken on that
-- same trading day

iex_iexequities_deep_snap_v1_6.trade_break_message = {}

-- Size: Trade Break Message
iex_iexequities_deep_snap_v1_6.trade_break_message.size =
  iex_iexequities_deep_snap_v1_6.sale_condition_flags.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size + 
  iex_iexequities_deep_snap_v1_6.size.size + 
  iex_iexequities_deep_snap_v1_6.price.size + 
  iex_iexequities_deep_snap_v1_6.trade_id.size

-- Display: Trade Break Message
iex_iexequities_deep_snap_v1_6.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
iex_iexequities_deep_snap_v1_6.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Condition Flags: Struct of 6 fields
  index, sale_condition_flags = iex_iexequities_deep_snap_v1_6.sale_condition_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = iex_iexequities_deep_snap_v1_6.size.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = iex_iexequities_deep_snap_v1_6.price.dissect(buffer, index, packet, parent)

  -- Trade Id: Long
  index, trade_id = iex_iexequities_deep_snap_v1_6.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
iex_iexequities_deep_snap_v1_6.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.trade_break_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Official Price Message: Official Price Messages are sent for each IEX-listed security to indicate
-- the IEX Official Opening Price and IEX Official Closing Price.

iex_iexequities_deep_snap_v1_6.official_price_message = {}

-- Size: Official Price Message
iex_iexequities_deep_snap_v1_6.official_price_message.size =
  iex_iexequities_deep_snap_v1_6.price_type.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size + 
  iex_iexequities_deep_snap_v1_6.official_price.size

-- Display: Official Price Message
iex_iexequities_deep_snap_v1_6.official_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Official Price Message
iex_iexequities_deep_snap_v1_6.official_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Type: Byte
  index, price_type = iex_iexequities_deep_snap_v1_6.price_type.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Official Price: Price
  index, official_price = iex_iexequities_deep_snap_v1_6.official_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Official Price Message
iex_iexequities_deep_snap_v1_6.official_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.official_price_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.official_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.official_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.official_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Message: Trade Report Messages are sent when an order on the IEX Order Book is
-- executed in whole or in part

iex_iexequities_deep_snap_v1_6.trade_report_message = {}

-- Size: Trade Report Message
iex_iexequities_deep_snap_v1_6.trade_report_message.size =
  iex_iexequities_deep_snap_v1_6.sale_condition_flags.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size + 
  iex_iexequities_deep_snap_v1_6.size.size + 
  iex_iexequities_deep_snap_v1_6.price.size + 
  iex_iexequities_deep_snap_v1_6.trade_id.size

-- Display: Trade Report Message
iex_iexequities_deep_snap_v1_6.trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Message
iex_iexequities_deep_snap_v1_6.trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Condition Flags: Struct of 6 fields
  index, sale_condition_flags = iex_iexequities_deep_snap_v1_6.sale_condition_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = iex_iexequities_deep_snap_v1_6.size.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = iex_iexequities_deep_snap_v1_6.price.dissect(buffer, index, packet, parent)

  -- Trade Id: Long
  index, trade_id = iex_iexequities_deep_snap_v1_6.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Message
iex_iexequities_deep_snap_v1_6.trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.trade_report_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Level Sell Update Message: Deep broadcasts a real-time Price Level Update Message each time
-- a displayed price level on IEX is updated during the trading day

iex_iexequities_deep_snap_v1_6.price_level_sell_update_message = {}

-- Size: Price Level Sell Update Message
iex_iexequities_deep_snap_v1_6.price_level_sell_update_message.size =
  iex_iexequities_deep_snap_v1_6.event_flags.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size + 
  iex_iexequities_deep_snap_v1_6.size.size + 
  iex_iexequities_deep_snap_v1_6.price.size

-- Display: Price Level Sell Update Message
iex_iexequities_deep_snap_v1_6.price_level_sell_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Level Sell Update Message
iex_iexequities_deep_snap_v1_6.price_level_sell_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Event Flags: Byte (int)
  index, event_flags = iex_iexequities_deep_snap_v1_6.event_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = iex_iexequities_deep_snap_v1_6.size.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = iex_iexequities_deep_snap_v1_6.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Level Sell Update Message
iex_iexequities_deep_snap_v1_6.price_level_sell_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.price_level_sell_update_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.price_level_sell_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.price_level_sell_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.price_level_sell_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Level Buy Update Message: Deep broadcasts a real-time Price Level Update Message each time
-- a displayed price level on IEX is updated during the trading day

iex_iexequities_deep_snap_v1_6.price_level_buy_update_message = {}

-- Size: Price Level Buy Update Message
iex_iexequities_deep_snap_v1_6.price_level_buy_update_message.size =
  iex_iexequities_deep_snap_v1_6.event_flags.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size + 
  iex_iexequities_deep_snap_v1_6.size.size + 
  iex_iexequities_deep_snap_v1_6.price.size

-- Display: Price Level Buy Update Message
iex_iexequities_deep_snap_v1_6.price_level_buy_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Level Buy Update Message
iex_iexequities_deep_snap_v1_6.price_level_buy_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Event Flags: Byte (int)
  index, event_flags = iex_iexequities_deep_snap_v1_6.event_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = iex_iexequities_deep_snap_v1_6.size.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = iex_iexequities_deep_snap_v1_6.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Level Buy Update Message
iex_iexequities_deep_snap_v1_6.price_level_buy_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.price_level_buy_update_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.price_level_buy_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.price_level_buy_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.price_level_buy_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Event Message: The Security Event Message is used to indicate events that apply to a
-- security

iex_iexequities_deep_snap_v1_6.security_event_message = {}

-- Size: Security Event Message
iex_iexequities_deep_snap_v1_6.security_event_message.size =
  iex_iexequities_deep_snap_v1_6.security_event.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size

-- Display: Security Event Message
iex_iexequities_deep_snap_v1_6.security_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Event Message
iex_iexequities_deep_snap_v1_6.security_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Event: Byte
  index, security_event = iex_iexequities_deep_snap_v1_6.security_event.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Event Message
iex_iexequities_deep_snap_v1_6.security_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.security_event_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.security_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.security_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.security_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Sale Price Test Status Message: The Short Sale Price Test Message is used to indicate when
-- a short sale price test restriction is in effect for a security.

iex_iexequities_deep_snap_v1_6.short_sale_price_test_status_message = {}

-- Size: Short Sale Price Test Status Message
iex_iexequities_deep_snap_v1_6.short_sale_price_test_status_message.size =
  iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size + 
  iex_iexequities_deep_snap_v1_6.detail.size

-- Display: Short Sale Price Test Status Message
iex_iexequities_deep_snap_v1_6.short_sale_price_test_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Sale Price Test Status Message
iex_iexequities_deep_snap_v1_6.short_sale_price_test_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Short Sale Price Test Status: Byte (int)
  index, short_sale_price_test_status = iex_iexequities_deep_snap_v1_6.short_sale_price_test_status.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Detail: Byte
  index, detail = iex_iexequities_deep_snap_v1_6.detail.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Sale Price Test Status Message
iex_iexequities_deep_snap_v1_6.short_sale_price_test_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.short_sale_price_test_status_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.short_sale_price_test_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.short_sale_price_test_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.short_sale_price_test_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Operational Halt Status Message: The Exchange may suspend trading of one or more securities on
-- IEX for operational reasons and indicates such operational halt using the Operational Halt Status
-- Message.

iex_iexequities_deep_snap_v1_6.operational_halt_status_message = {}

-- Size: Operational Halt Status Message
iex_iexequities_deep_snap_v1_6.operational_halt_status_message.size =
  iex_iexequities_deep_snap_v1_6.operational_halt_status.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size

-- Display: Operational Halt Status Message
iex_iexequities_deep_snap_v1_6.operational_halt_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Operational Halt Status Message
iex_iexequities_deep_snap_v1_6.operational_halt_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Operational Halt Status: Byte
  index, operational_halt_status = iex_iexequities_deep_snap_v1_6.operational_halt_status.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Operational Halt Status Message
iex_iexequities_deep_snap_v1_6.operational_halt_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.operational_halt_status_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.operational_halt_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.operational_halt_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.operational_halt_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retail Liquidity Indicator Message: broadcasts a real-time Retail Liquidity Indicator Message
-- each time there is an update to IEX's eligible retail liquidity interest during the trading day

iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator_message = {}

-- Size: Retail Liquidity Indicator Message
iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator_message.size =
  iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size

-- Display: Retail Liquidity Indicator Message
iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retail Liquidity Indicator Message
iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Retail Liquidity Indicator: Byte
  index, retail_liquidity_indicator = iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retail Liquidity Indicator Message
iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.retail_liquidity_indicator_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status Message is used to indicate the current trading status
-- of a security.

iex_iexequities_deep_snap_v1_6.trading_status_message = {}

-- Size: Trading Status Message
iex_iexequities_deep_snap_v1_6.trading_status_message.size =
  iex_iexequities_deep_snap_v1_6.trading_status.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size + 
  iex_iexequities_deep_snap_v1_6.reason.size

-- Display: Trading Status Message
iex_iexequities_deep_snap_v1_6.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
iex_iexequities_deep_snap_v1_6.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Status: Byte
  index, trading_status = iex_iexequities_deep_snap_v1_6.trading_status.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Reason: String
  index, reason = iex_iexequities_deep_snap_v1_6.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
iex_iexequities_deep_snap_v1_6.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.trading_status_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Directory Flags

iex_iexequities_deep_snap_v1_6.security_directory_flags = {}

-- Size: Security Directory Flags
iex_iexequities_deep_snap_v1_6.security_directory_flags.size = 1

-- Parse: Security Directory Flags
iex_iexequities_deep_snap_v1_6.security_directory_flags.parse = TvbRange.le_uint

-- Display: Security Directory Flags
iex_iexequities_deep_snap_v1_6.security_directory_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Etp flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Etp"
  end
  -- Is When Issued flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "When Issued"
  end
  -- Is Test Security flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Test Security"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Directory Flags
iex_iexequities_deep_snap_v1_6.security_directory_flags.bits = function(range, value, packet, parent)

  -- Unused 5: 5 Bit
  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.unused_5, range, value)

  -- Etp: 1 Bit
  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.etp, range, value)

  -- When Issued: 1 Bit
  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.when_issued, range, value)

  -- Test Security: 1 Bit
  tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.test_security, range, value)
end

-- Dissect: Security Directory Flags
iex_iexequities_deep_snap_v1_6.security_directory_flags.dissect = function(buffer, offset, packet, parent)
  local size = iex_iexequities_deep_snap_v1_6.security_directory_flags.size
  local range = buffer(offset, size)
  local value = iex_iexequities_deep_snap_v1_6.security_directory_flags.parse(range)
  local display = iex_iexequities_deep_snap_v1_6.security_directory_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.security_directory_flags, range, display)

  if show.structs then
    iex_iexequities_deep_snap_v1_6.security_directory_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Security Directory Message: The System Event Message is used to indicate events that apply to the
-- market or the data feed.

iex_iexequities_deep_snap_v1_6.security_directory_message = {}

-- Size: Security Directory Message
iex_iexequities_deep_snap_v1_6.security_directory_message.size =
  iex_iexequities_deep_snap_v1_6.security_directory_flags.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size + 
  iex_iexequities_deep_snap_v1_6.symbol.size + 
  iex_iexequities_deep_snap_v1_6.round_lot_size.size + 
  iex_iexequities_deep_snap_v1_6.adjusted_poc_price.size + 
  iex_iexequities_deep_snap_v1_6.luld_tier.size

-- Display: Security Directory Message
iex_iexequities_deep_snap_v1_6.security_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Directory Message
iex_iexequities_deep_snap_v1_6.security_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Directory Flags: Struct of 4 fields
  index, security_directory_flags = iex_iexequities_deep_snap_v1_6.security_directory_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deep_snap_v1_6.symbol.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = iex_iexequities_deep_snap_v1_6.round_lot_size.dissect(buffer, index, packet, parent)

  -- Adjusted Poc Price: Price
  index, adjusted_poc_price = iex_iexequities_deep_snap_v1_6.adjusted_poc_price.dissect(buffer, index, packet, parent)

  -- Luld Tier: Byte (int)
  index, luld_tier = iex_iexequities_deep_snap_v1_6.luld_tier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Directory Message
iex_iexequities_deep_snap_v1_6.security_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.security_directory_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.security_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.security_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.security_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The System Event Message is used to indicate events that apply to the
-- market or the data feed.

iex_iexequities_deep_snap_v1_6.system_event_message = {}

-- Size: System Event Message
iex_iexequities_deep_snap_v1_6.system_event_message.size =
  iex_iexequities_deep_snap_v1_6.system_event.size + 
  iex_iexequities_deep_snap_v1_6.timestamp.size

-- Display: System Event Message
iex_iexequities_deep_snap_v1_6.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
iex_iexequities_deep_snap_v1_6.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- System Event: Byte
  index, system_event = iex_iexequities_deep_snap_v1_6.system_event.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deep_snap_v1_6.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
iex_iexequities_deep_snap_v1_6.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.system_event_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Iex Tp Message Data: One complete Iex Deep formatted message, may be any Deep message type, see
-- the Iex Transport specification

iex_iexequities_deep_snap_v1_6.iex_tp_message_data = {}

-- Dispatch: Iex Tp Message Data
iex_iexequities_deep_snap_v1_6.iex_tp_message_data.dispatch = {
  ["S"] = iex_iexequities_deep_snap_v1_6.system_event_message.dissect,
  ["D"] = iex_iexequities_deep_snap_v1_6.security_directory_message.dissect,
  ["H"] = iex_iexequities_deep_snap_v1_6.trading_status_message.dissect,
  ["I"] = iex_iexequities_deep_snap_v1_6.retail_liquidity_indicator_message.dissect,
  ["O"] = iex_iexequities_deep_snap_v1_6.operational_halt_status_message.dissect,
  ["P"] = iex_iexequities_deep_snap_v1_6.short_sale_price_test_status_message.dissect,
  ["E"] = iex_iexequities_deep_snap_v1_6.security_event_message.dissect,
  ["8"] = iex_iexequities_deep_snap_v1_6.price_level_buy_update_message.dissect,
  ["5"] = iex_iexequities_deep_snap_v1_6.price_level_sell_update_message.dissect,
  ["T"] = iex_iexequities_deep_snap_v1_6.trade_report_message.dissect,
  ["X"] = iex_iexequities_deep_snap_v1_6.official_price_message.dissect,
  ["B"] = iex_iexequities_deep_snap_v1_6.trade_break_message.dissect,
  ["A"] = iex_iexequities_deep_snap_v1_6.auction_information_message.dissect,
}

-- Dissect: Iex Tp Message Data
iex_iexequities_deep_snap_v1_6.iex_tp_message_data.dissect = function(buffer, offset, packet, parent, iex_tp_message_type)
  local dissect = iex_iexequities_deep_snap_v1_6.iex_tp_message_data.dispatch[iex_tp_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Iextp Header: IexTp header of the wrapped feed message

iex_iexequities_deep_snap_v1_6.iextp_header = {}

-- Size: Iextp Header
iex_iexequities_deep_snap_v1_6.iextp_header.size =
  iex_iexequities_deep_snap_v1_6.version.size + 
  iex_iexequities_deep_snap_v1_6.reserved.size + 
  iex_iexequities_deep_snap_v1_6.message_protocol_id.size + 
  iex_iexequities_deep_snap_v1_6.channel_id.size + 
  iex_iexequities_deep_snap_v1_6.session_id.size + 
  iex_iexequities_deep_snap_v1_6.payload_length.size + 
  iex_iexequities_deep_snap_v1_6.message_count.size + 
  iex_iexequities_deep_snap_v1_6.stream_offset.size + 
  iex_iexequities_deep_snap_v1_6.first_message_sequence_number.size + 
  iex_iexequities_deep_snap_v1_6.send_time.size

-- Display: Iextp Header
iex_iexequities_deep_snap_v1_6.iextp_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Iextp Header
iex_iexequities_deep_snap_v1_6.iextp_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: 1 Byte Unsigned Fixed Width Integer
  index, version = iex_iexequities_deep_snap_v1_6.version.dissect(buffer, index, packet, parent)

  -- Reserved: 1 Byte
  if show.padding then
    index, reserved = iex_iexequities_deep_snap_v1_6.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + iex_iexequities_deep_snap_v1_6.reserved.size
  end

  -- Message Protocol Id: 2 Byte Unsigned Fixed Width Integer
  index, message_protocol_id = iex_iexequities_deep_snap_v1_6.message_protocol_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Integer
  index, channel_id = iex_iexequities_deep_snap_v1_6.channel_id.dissect(buffer, index, packet, parent)

  -- Session Id: Integer
  index, session_id = iex_iexequities_deep_snap_v1_6.session_id.dissect(buffer, index, packet, parent)

  -- Payload Length: 2 Byte Unsigned Fixed Width Integer
  index, payload_length = iex_iexequities_deep_snap_v1_6.payload_length.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = iex_iexequities_deep_snap_v1_6.message_count.dissect(buffer, index, packet, parent)

  -- Stream Offset: 8 Byte Signed Fixed Width Integer
  index, stream_offset = iex_iexequities_deep_snap_v1_6.stream_offset.dissect(buffer, index, packet, parent)

  -- First Message Sequence Number: 8 Byte Signed Fixed Width Integer
  index, first_message_sequence_number = iex_iexequities_deep_snap_v1_6.first_message_sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: 8 Byte Signed Fixed Width Integer
  index, send_time = iex_iexequities_deep_snap_v1_6.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Iextp Header
iex_iexequities_deep_snap_v1_6.iextp_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.iextp_header, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.iextp_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.iextp_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.iextp_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Data Message: Carries one complete Deep feed message wrapped with an IexTp header
-- providing Deep feed sequencing and timing information

iex_iexequities_deep_snap_v1_6.snapshot_data_message = {}

-- Read runtime size of: Snapshot Data Message
iex_iexequities_deep_snap_v1_6.snapshot_data_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Iex Tp Message Block Length
  local iex_tp_message_block_length = buffer(offset + 40, 2):le_uint()

  return iex_tp_message_block_length + 42
end

-- Display: Snapshot Data Message
iex_iexequities_deep_snap_v1_6.snapshot_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Data Message
iex_iexequities_deep_snap_v1_6.snapshot_data_message.fields = function(buffer, offset, packet, parent, size_of_snapshot_data_message)
  local index = offset

  -- Iextp Header: Struct of 10 fields
  index, iextp_header = iex_iexequities_deep_snap_v1_6.iextp_header.dissect(buffer, index, packet, parent)

  -- Iex Tp Message Block Length: Integer
  index, iex_tp_message_block_length = iex_iexequities_deep_snap_v1_6.iex_tp_message_block_length.dissect(buffer, index, packet, parent)

  -- Iex Tp Message Length: Integer
  index, iex_tp_message_length = iex_iexequities_deep_snap_v1_6.iex_tp_message_length.dissect(buffer, index, packet, parent)

  -- Iex Tp Message Type: Byte
  index, iex_tp_message_type = iex_iexequities_deep_snap_v1_6.iex_tp_message_type.dissect(buffer, index, packet, parent)

  -- Iex Tp Message Data: Runtime Type with 13 branches
  index = iex_iexequities_deep_snap_v1_6.iex_tp_message_data.dissect(buffer, index, packet, parent, iex_tp_message_type)

  return index
end

-- Dissect: Snapshot Data Message
iex_iexequities_deep_snap_v1_6.snapshot_data_message.dissect = function(buffer, offset, packet, parent, size_of_snapshot_data_message)
  local size_of_snapshot_data_message = iex_iexequities_deep_snap_v1_6.snapshot_data_message.size(buffer, offset)
  local index = offset + size_of_snapshot_data_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_data_message, buffer(offset, 0))
    local current = iex_iexequities_deep_snap_v1_6.snapshot_data_message.fields(buffer, offset, packet, parent, size_of_snapshot_data_message)
    tree.set_len(parent, size_of_snapshot_data_message)
    local display = iex_iexequities_deep_snap_v1_6.snapshot_data_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    iex_iexequities_deep_snap_v1_6.snapshot_data_message.fields(buffer, offset, packet, parent, size_of_snapshot_data_message)

    return index
  end
end

-- ***********************************************************************
-- Snapshot Start Message: First message of a Snapshot Response sent from the Deep Snap server when
-- a Snapshot Request is successful

iex_iexequities_deep_snap_v1_6.snapshot_start_message = {}

-- Size: Snapshot Start Message
iex_iexequities_deep_snap_v1_6.snapshot_start_message.size =
  iex_iexequities_deep_snap_v1_6.snapshot_length.size

-- Display: Snapshot Start Message
iex_iexequities_deep_snap_v1_6.snapshot_start_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Start Message
iex_iexequities_deep_snap_v1_6.snapshot_start_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Length: Long
  index, snapshot_length = iex_iexequities_deep_snap_v1_6.snapshot_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Start Message
iex_iexequities_deep_snap_v1_6.snapshot_start_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_start_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.snapshot_start_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.snapshot_start_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.snapshot_start_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Error Response Message: Sent by the Deep Snap server to the client when a Snapshot Request is
-- rejected

iex_iexequities_deep_snap_v1_6.error_response_message = {}

-- Size: Error Response Message
iex_iexequities_deep_snap_v1_6.error_response_message.size =
  iex_iexequities_deep_snap_v1_6.reject_reason_code.size

-- Display: Error Response Message
iex_iexequities_deep_snap_v1_6.error_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Response Message
iex_iexequities_deep_snap_v1_6.error_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: Byte
  index, reject_reason_code = iex_iexequities_deep_snap_v1_6.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Response Message
iex_iexequities_deep_snap_v1_6.error_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.error_response_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.error_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.error_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.error_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Request Message: The Snapshot Request message is sent from the client to the Deep Snap
-- server to authenticate and request a Snapshot Response

iex_iexequities_deep_snap_v1_6.snapshot_request_message = {}

-- Size: Snapshot Request Message
iex_iexequities_deep_snap_v1_6.snapshot_request_message.size =
  iex_iexequities_deep_snap_v1_6.authentication_token.size + 
  iex_iexequities_deep_snap_v1_6.channel_id.size + 
  iex_iexequities_deep_snap_v1_6.session_id.size + 
  iex_iexequities_deep_snap_v1_6.minimum_sequence_number.size

-- Display: Snapshot Request Message
iex_iexequities_deep_snap_v1_6.snapshot_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Request Message
iex_iexequities_deep_snap_v1_6.snapshot_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Authentication Token: String
  index, authentication_token = iex_iexequities_deep_snap_v1_6.authentication_token.dissect(buffer, index, packet, parent)

  -- Channel Id: Integer
  index, channel_id = iex_iexequities_deep_snap_v1_6.channel_id.dissect(buffer, index, packet, parent)

  -- Session Id: Integer
  index, session_id = iex_iexequities_deep_snap_v1_6.session_id.dissect(buffer, index, packet, parent)

  -- Minimum Sequence Number: Long
  index, minimum_sequence_number = iex_iexequities_deep_snap_v1_6.minimum_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Request Message
iex_iexequities_deep_snap_v1_6.snapshot_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.snapshot_request_message, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.snapshot_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.snapshot_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.snapshot_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Data: Branch

iex_iexequities_deep_snap_v1_6.message_data = {}

-- Dispatch: Message Data
iex_iexequities_deep_snap_v1_6.message_data.dispatch = {
  ["r"] = iex_iexequities_deep_snap_v1_6.snapshot_request_message.dissect,
  ["e"] = iex_iexequities_deep_snap_v1_6.error_response_message.dissect,
  ["s"] = iex_iexequities_deep_snap_v1_6.snapshot_start_message.dissect,
  ["d"] = iex_iexequities_deep_snap_v1_6.snapshot_data_message.dissect,
  ["x"] = iex_iexequities_deep_snap_v1_6.snapshot_end_message.dissect,
}

-- Dissect: Message Data
iex_iexequities_deep_snap_v1_6.message_data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = iex_iexequities_deep_snap_v1_6.message_data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Snap message header

iex_iexequities_deep_snap_v1_6.message_header = {}

-- Size: Message Header
iex_iexequities_deep_snap_v1_6.message_header.size =
  iex_iexequities_deep_snap_v1_6.message_length.size + 
  iex_iexequities_deep_snap_v1_6.message_type.size

-- Display: Message Header
iex_iexequities_deep_snap_v1_6.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
iex_iexequities_deep_snap_v1_6.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = iex_iexequities_deep_snap_v1_6.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 5 values
  index, message_type = iex_iexequities_deep_snap_v1_6.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
iex_iexequities_deep_snap_v1_6.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.message_header, buffer(offset, 0))
    local index = iex_iexequities_deep_snap_v1_6.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deep_snap_v1_6.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deep_snap_v1_6.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Snap message

iex_iexequities_deep_snap_v1_6.message = {}

-- Display: Message
iex_iexequities_deep_snap_v1_6.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
iex_iexequities_deep_snap_v1_6.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = iex_iexequities_deep_snap_v1_6.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Message Data: Runtime Type with 5 branches
  index = iex_iexequities_deep_snap_v1_6.message_data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
iex_iexequities_deep_snap_v1_6.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(iex_iexequities_deep_snap_v1_6.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexequities_deep_snap_v1_6.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexequities_deep_snap_v1_6.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = iex_iexequities_deep_snap_v1_6.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(iex_iexequities_deep_snap_v1_6.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexequities_deep_snap_v1_6.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexequities_deep_snap_v1_6.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Message
local message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < iex_iexequities_deep_snap_v1_6.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: Snap Tcp Packet

iex_iexequities_deep_snap_v1_6.packet = {}

-- Verify required size of Tcp packet
iex_iexequities_deep_snap_v1_6.packet.requiredsize = function(buffer)
  return buffer:len() >= iex_iexequities_deep_snap_v1_6.message_header.size
end

-- Dissect Packet
iex_iexequities_deep_snap_v1_6.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_message = message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_message < 3 then
      parent:add_proto_expert_info(omi_iex_iexequities_deep_snap_v1_6.experts.message_length_too_small, "Message of "..size_of_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_message):tvb()
      index = iex_iexequities_deep_snap_v1_6.message.dissect(frame, index, packet, parent, size_of_message)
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
function omi_iex_iexequities_deep_snap_v1_6.init()
end

-- Dissector for Iex IexEquities Deep Snap 1.6
function omi_iex_iexequities_deep_snap_v1_6.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_iex_iexequities_deep_snap_v1_6.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_iex_iexequities_deep_snap_v1_6, buffer(), omi_iex_iexequities_deep_snap_v1_6.description, "("..buffer:len().." Bytes)")
  return iex_iexequities_deep_snap_v1_6.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Iex IexEquities Deep Snap 1.6 (Tcp)
local function omi_iex_iexequities_deep_snap_v1_6_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not iex_iexequities_deep_snap_v1_6.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_iex_iexequities_deep_snap_v1_6
  omi_iex_iexequities_deep_snap_v1_6.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Iex IexEquities Deep Snap 1.6
omi_iex_iexequities_deep_snap_v1_6:register_heuristic("tcp", omi_iex_iexequities_deep_snap_v1_6_tcp_heuristic)

-- Register Iex IexEquities Deep Snap 1.6 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_iex_iexequities_deep_snap_v1_6)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Investors Exchange
--   Version: 1.6
--   Date: Tuesday, June 2, 2026
--   Specification: IEX DEEP SNAP Specification v1.6.pdf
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
